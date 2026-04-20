# Spend Sherlock - Complete Project Deep Dive

> A full-stack personal finance tracking application with OTP-based phone authentication, expense categorization, visual analytics dashboards, and OCR-powered receipt scanning.

---

## Table of Contents

1. [Why This Project Exists](#1-why-this-project-exists)
2. [End-to-End Working Summary](#2-end-to-end-working-summary)
3. [System Architecture](#3-system-architecture)
4. [Tech Stack & Why Each Was Chosen](#4-tech-stack--why-each-was-chosen)
5. [Backend Deep Dive](#5-backend-deep-dive)
6. [Frontend Deep Dive](#6-frontend-deep-dive)
7. [OCR Analytics Module Deep Dive](#7-ocr-analytics-module-deep-dive)
8. [Database Design](#8-database-design)
9. [Authentication Flow (OTP + JWT)](#9-authentication-flow-otp--jwt)
10. [API Reference](#10-api-reference)
11. [Security Architecture](#11-security-architecture)
12. [Key Design Decisions & Trade-offs](#12-key-design-decisions--trade-offs)
13. [Interview Q&A - Potential Questions](#13-interview-qa---potential-questions)

---

## 1. Why This Project Exists

### The Problem
Most people in India use UPI apps (GPay, PhonePe, Paytm) for daily transactions but have no consolidated view of where their money goes. Bank statements are messy, UPI apps don't categorize well, and manual tracking in spreadsheets is tedious.

### The Solution
Spend Sherlock solves this by providing:
- **Phone-based signup** (no email/password friction - same number you use for UPI)
- **Manual expense logging** with categories and payment method tagging
- **OCR-powered receipt/screenshot import** - snap a GPay/PhonePe screenshot and auto-extract transaction details
- **Visual dashboards** - weekly bar charts, monthly category pie charts, recent expense lists
- **Cross-platform access** - single Flutter codebase runs on Android, iOS, Web, Desktop

### Why Build It?
1. **Real-world full-stack problem** - Authentication, CRUD, analytics, external APIs, image processing
2. **Modern architecture exposure** - JWT + OTP auth (not basic username/password), REST APIs, cross-platform frontend
3. **Multi-language system** - Java backend, Dart frontend, Python ML/OCR module shows polyglot capability
4. **Production-grade patterns** - Spring Security filter chains, role-based access, DTO pattern, global exception handling

---

## 2. End-to-End Working Summary

### User Journey (Happy Path)

```
┌──────────────────────────────────────────────────────────────────┐
│                        USER FLOW                                  │
│                                                                   │
│  1. Open App                                                      │
│     └─> AuthScreen (Enter phone number)                          │
│                                                                   │
│  2. Send OTP                                                      │
│     └─> App calls POST /api/auth/send-otp                       │
│     └─> Backend generates 6-digit OTP                            │
│     └─> Twilio SMS delivers OTP to user's phone                  │
│     └─> OTP stored in DB with phone as primary key               │
│                                                                   │
│  3. Verify OTP                                                    │
│     └─> User enters OTP on OTPScreen                             │
│     └─> App calls POST /api/auth/login (phone + OTP)             │
│     └─> Backend validates OTP against DB                         │
│     └─> PhoneNumberAuthenticationProvider authenticates           │
│     └─> JWT token generated (valid 7 days)                       │
│     └─> Token returned to app, stored for future requests        │
│                                                                   │
│  4. First-time: Register                                          │
│     └─> RegisterScreen (name, DOB, profile pic)                  │
│     └─> POST /api/auth/register with JWT in header               │
│     └─> User + UserDetails created in single transaction         │
│                                                                   │
│  5. Dashboard                                                     │
│     └─> DashboardScreen displays:                                │
│         ├─ Weekly expense bar chart (last 7 days)                │
│         ├─ Monthly category pie chart breakdown                  │
│         └─ Last 3 expenses list                                  │
│                                                                   │
│  6. Add Expense                                                   │
│     └─> FAB → AddExpenseDialog                                   │
│     └─> Enter: amount, category, description, payment method     │
│     └─> POST /api/expense with JWT                               │
│     └─> Dashboard refreshes                                      │
│                                                                   │
│  7. Upload Screenshot (OCR)                                       │
│     └─> FAB → Upload photo                                       │
│     └─> Python OCR module extracts: date, time, recipient        │
│     └─> Pre-fills expense form with extracted data               │
│                                                                   │
│  8. View/Filter Expenses                                          │
│     └─> ExpenseScreen with full expense list                     │
│     └─> Filter by category, date range, payment method           │
│     └─> Edit or delete any expense                               │
└──────────────────────────────────────────────────────────────────┘
```

### Request Lifecycle (Technical)

```
Flutter App                    Spring Boot Backend                MySQL DB
    │                                │                               │
    │  HTTP POST /api/expense        │                               │
    │  Authorization: Bearer <JWT>   │                               │
    │ ──────────────────────────────>│                               │
    │                                │                               │
    │                   JwtAuthenticationFilter                      │
    │                   ┌─ Extract token from header                 │
    │                   ├─ Validate token (JwtTokenProvider)         │
    │                   ├─ Load user details (CustomUserDetailsService)
    │                   └─ Set SecurityContext                       │
    │                                │                               │
    │                   @PreAuthorize("hasRole('USER')")            │
    │                   ExpenseController.createExpense()            │
    │                                │                               │
    │                   ExpenseServiceImpl                           │
    │                   ┌─ Map DTO → Entity (ModelMapper)           │
    │                   ├─ Validate inputs                          │
    │                   └─ Save via ExpenseRepository               │
    │                                │  JPA/Hibernate               │
    │                                │ ─────────────────────────────>│
    │                                │      INSERT INTO expense      │
    │                                │ <─────────────────────────────│
    │                                │                               │
    │  HTTP 201 { expense JSON }     │                               │
    │ <──────────────────────────────│                               │
```

---

## 3. System Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                         CLIENT LAYER                                 │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │              Flutter App (Dart)                               │    │
│  │  ┌──────────┐  ┌──────────┐  ┌────────────┐  ┌──────────┐  │    │
│  │  │ Auth     │  │Dashboard │  │ Expense    │  │ Profile  │  │    │
│  │  │ Screens  │  │ Screen   │  │ Screen     │  │ Screen   │  │    │
│  │  └──────────┘  └──────────┘  └────────────┘  └──────────┘  │    │
│  │  Widgets: Charts (fl_chart), Dialogs, Forms, Filters        │    │
│  └─────────────────────────────────────────────────────────────┘    │
│           │ HTTP REST (JSON) + Bearer JWT                            │
└───────────┼─────────────────────────────────────────────────────────┘
            │
┌───────────┼─────────────────────────────────────────────────────────┐
│           ▼            API LAYER (Spring Boot)                       │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  Security Filter Chain                                        │   │
│  │  JWT Filter → Auth Provider → SecurityContext                 │   │
│  └──────────────────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  Controllers (REST Endpoints)                                 │   │
│  │  Auth | Expense | Category | PaymentMethod | User | OTP       │   │
│  └──────────────────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  Service Layer (Business Logic)                               │   │
│  │  AuthService | ExpenseService | SmsService | CategoryService  │   │
│  └──────────────────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────────┐   │
│  │  Repository Layer (Spring Data JPA)                           │   │
│  │  UserRepo | ExpenseRepo | CategoryRepo | OtpRepo | ...        │   │
│  └──────────────────────────────────────────────────────────────┘   │
│           │ JDBC / Hibernate                                         │
└───────────┼─────────────────────────────────────────────────────────┘
            │
┌───────────┼───────────────┐    ┌──────────────────────────────────┐
│           ▼               │    │      EXTERNAL SERVICES            │
│  ┌──────────────────┐    │    │  ┌────────────────────────────┐  │
│  │  MySQL Database   │    │    │  │  Twilio SMS API             │  │
│  │  ───────────────  │    │    │  │  (OTP delivery)             │  │
│  │  users            │    │    │  └────────────────────────────┘  │
│  │  user_details     │    │    │  ┌────────────────────────────┐  │
│  │  expense          │    │    │  │  Python OCR Module          │  │
│  │  category         │    │    │  │  (Tesseract + OpenCV)       │  │
│  │  payment_methods  │    │    │  │  Screenshot → Text → Data   │  │
│  │  roles            │    │    │  └────────────────────────────┘  │
│  │  otp              │    │    └──────────────────────────────────┘
│  └──────────────────┘    │
│    DATA LAYER            │
└──────────────────────────┘
```

---

## 4. Tech Stack & Why Each Was Chosen

### Backend: Spring Boot 3.3.0 (Java 17)

| Technology | Purpose | Why This Over Alternatives |
|---|---|---|
| **Spring Boot 3.3** | Web framework & DI container | Industry standard for Java REST APIs. Auto-configuration reduces boilerplate. Spring Security integration is native. |
| **Spring Security** | Auth & authorization | Provides filter chain architecture, integrates directly with JWT. Custom `AuthenticationProvider` allowed phone-based auth without fighting the framework. |
| **Spring Data JPA** | ORM & data access | Repository pattern eliminates DAO boilerplate. `@Query` for custom queries. Hibernate handles schema generation (`ddl-auto=update`). |
| **MySQL** | Relational database | ACID transactions for financial data. Relational model fits the entity relationships (user → expenses → categories). Free tier availability. |
| **JJWT 0.11.5** | JWT handling | Lightweight, well-documented. HMAC-SHA signing. Built-in claim parsing and validation. |
| **Twilio SDK 8.8.0** | SMS delivery | Most reliable SMS API. Free tier for development. Simple REST-based integration. |
| **Lombok** | Code generation | Eliminates getters/setters/constructors boilerplate via `@Data`, `@NoArgsConstructor`. |
| **ModelMapper 3.2** | DTO ↔ Entity mapping | Convention-based mapping reduces manual conversion code. Custom property mappings for complex cases. |
| **Maven** | Build tool | Standard Java build tool. Well-integrated with Spring Boot plugin. |

**Why Spring Boot over alternatives?**
- **vs. Node.js/Express**: Java's type safety prevents runtime errors in financial calculations. Spring Security is more battle-tested than passport.js for complex auth flows.
- **vs. Django**: Spring's dependency injection and annotation-based config are cleaner for large codebases. JPA gives finer control over DB interactions than Django ORM.
- **vs. Go/Gin**: Spring's ecosystem (Security, Data JPA, Validation) is more mature for enterprise patterns. Twilio SDK is natively available.

### Frontend: Flutter (Dart)

| Technology | Purpose | Why This |
|---|---|---|
| **Flutter 3.x** | Cross-platform UI framework | Single codebase for Android, iOS, Web, Desktop. Material Design native. Hot reload speeds development. |
| **fl_chart 0.68** | Charts & graphs | Rich chart library (bar, pie, line). Customizable animations. Flutter-native (not a web wrapper). |
| **google_fonts** | Typography | Access to 1000+ fonts without bundling. Runtime font loading. |
| **flutter_otp_text_field** | OTP input UI | Purpose-built widget for OTP entry with auto-focus between fields. |
| **intl** | Date/number formatting | Locale-aware formatting for dates, currencies. Ordinal suffix support (1st, 2nd, 3rd). |
| **dropdown_button2** | Enhanced dropdowns | Searchable dropdowns for category selection. Better UX than default Flutter dropdown. |

**Why Flutter over alternatives?**
- **vs. React Native**: Flutter's rendering engine (Skia) gives pixel-perfect UI on all platforms. No bridge overhead. `fl_chart` is smoother than react-native-chart alternatives.
- **vs. Native (Kotlin + Swift)**: 80% code sharing. A solo developer can ship to 6 platforms. Dart's null safety catches errors at compile time.
- **vs. Web-only (React)**: Native app feel. Push notifications. Camera access for OCR screenshots. Offline capability.

### OCR Module: Python (Tesseract + OpenCV)

| Technology | Purpose | Why This |
|---|---|---|
| **pytesseract** | OCR engine | Google's Tesseract is the most accurate open-source OCR. Free (vs. AWS Textract or Google Vision API which cost per request). |
| **OpenCV (cv2)** | Image preprocessing | Noise reduction, contrast enhancement, thresholding before OCR improves accuracy on mobile screenshots. |
| **Pillow (PIL)** | Image loading/manipulation | Standard Python image library. Clean API for opening and converting image formats. |
| **NumPy** | Array operations | Required by OpenCV for image matrix operations. |
| **regex (re)** | Pattern extraction | Extract structured data (dates, times, names) from unstructured OCR text. |

**Why a separate Python module?**
- Tesseract's best bindings are in Python (pytesseract). Java's Tess4J is less maintained.
- Python's regex and string manipulation is more expressive for text parsing.
- Keeps ML/analytics concerns separated from the CRUD backend.
- Can be deployed as a microservice or serverless function independently.

---

## 5. Backend Deep Dive

### 5.1 Project Structure (Layered Architecture)

```
Controller Layer    →  Receives HTTP requests, validates input, returns responses
     ↓
Service Layer       →  Business logic, orchestration, transaction management
     ↓
Repository Layer    →  Data access via Spring Data JPA interfaces
     ↓
Model Layer         →  JPA entities mapped to database tables
```

### 5.2 Key Components

**FinanceTrackerApplication.java** - Entry point with `CommandLineRunner` for seed data:
- On first run (with args), creates default roles (`ROLE_ADMIN`, `ROLE_USER`) and payment methods (`CASH`, `UPI`, `CREDIT CARD`, `DEBIT CARD`).
- Conditional seeding: only executes when CLI argument is passed.

**SecurityConfig.java** - The security filter chain:
```
Request → CSRF disabled → URL matchers → JWT filter → Controller
         (stateless API)   (public/protected)  (token validation)
```
- All `GET /api/**` endpoints are public (read-only without auth)
- All `/api/auth/**` endpoints are public (login/register flow)
- Everything else requires authentication
- `SessionCreationPolicy.STATELESS` - no server-side sessions
- `PhoneNumberAuthenticationProvider` registered as the auth provider

**JwtTokenProvider.java** - Token lifecycle:
- **Generation**: Subject = phone number, HMAC-SHA signing with Base64-decoded secret, 7-day expiry
- **Validation**: Parses token, checks signature and expiry. Throws specific exceptions for each failure type.
- **Extraction**: Gets phone number (subject claim) from valid token.

**AuthServiceImpl.java** - Registration and login orchestration:
- **Register**: Checks phone uniqueness → Creates User with ROLE_USER → Creates UserDetails → Returns success/already_exists. Entire flow is `@Transactional`.
- **Login**: Creates `PhoneNumberAuthenticationToken` → AuthManager authenticates via OTP check → JWT generated → Token returned.

**SmsServiceImpl.java** - Twilio integration:
- `@PostConstruct` initializes Twilio SDK with account credentials
- Generates 6-digit OTP with `DecimalFormat("000000")` to preserve leading zeros
- Sends SMS via Twilio's `Message.creator()` API
- Stores OTP in DB with phone number as key (overwrites previous OTP)
- Validation: simple DB lookup by phone + exact OTP string match

### 5.3 Entity Relationships

```
Role (1) ──────< User (1) ──────── UserDetails (1)
                  │
                  │ (1:M)
                  ▼
               Expense >────── Category (1)
                  │               │
                  │               │ (self-referencing)
                  │               └─── parent_category_id
                  │
                  └────────> PaymentMethod (1)

Otp (standalone - phone as PK)
```

### 5.4 Exception Handling

Global `@ControllerAdvice` catches:
- `ResourceNotFoundException` → 404 with resource name, field, and value
- `MethodArgumentNotValidException` → 400 with field-level validation errors
- `AccessDeniedException` → 403 with "not authorized" message

### 5.5 Custom Validation

`@Phone` annotation with `PhoneValidator`:
- Custom constraint annotation for phone number format validation
- Applied on DTO fields receiving phone numbers

---

## 6. Frontend Deep Dive

### 6.1 Screen Flow

```
main.dart
  └─> AuthScreen (phone input)
        └─> OTPScreen (OTP verification)
              ├─> RegisterScreen (if new user)
              └─> DashboardScreen (if existing user)
                    ├─> ExpenseScreen (view all)
                    ├─> AddExpenseDialog (add new)
                    ├─> UserProfile
                    └─> AccountDrawerScreen
```

### 6.2 Dashboard Components

The dashboard is the main screen after login, divided into three sections:

1. **Weekly Bar Chart** (`ExpensesBarChart`)
   - 7 bars representing last 7 days
   - Uses `fl_chart` `BarChart` widget
   - Shows daily expense totals

2. **Monthly Pie Chart** (`ExpensesPieChart`)
   - Category-wise expense breakdown
   - Color-coded segments with legend
   - Displays percentage and amount per category

3. **Last 3 Expenses** (`LastThreeExpenses`)
   - Quick view of recent transactions
   - Shows category, date, amount, and icon
   - "View all" link to full expense list

### 6.3 Add Expense Dialog

A bottom sheet / dialog with:
- Amount input (numeric keyboard)
- Category dropdown (searchable, hierarchical)
- Payment method dropdown (CASH, UPI, CREDIT CARD, DEBIT CARD)
- Description text field
- Date/time selector with custom formatting (ordinal dates: "12th Feb 2024")
- Tag chips for quick categorization

### 6.4 Expandable FAB

Two-action floating button:
- **Photo icon** → Upload screenshot for OCR processing
- **Receipt icon** → Manual expense entry dialog

### 6.5 Authentication UI

- **AuthScreen**: Phone number input with Indian format validation (`/^[6-9]\d{9}$/`)
- **OTPScreen**: 4-field OTP input with auto-focus, resend timer
- **RegisterScreen**: Profile photo upload, name, DOB with date picker

---

## 7. OCR Analytics Module Deep Dive

### 7.1 Pipeline

```
Screenshot (JPEG/PNG)
       │
       ▼
  Image Loading (PIL)
       │
       ▼
  Preprocessing (OpenCV)
  - Grayscale conversion
  - Noise reduction
  - Contrast enhancement
       │
       ▼
  Text Extraction (Tesseract)
       │
       ▼
  Pattern Matching (Regex)
  ┌──────────────────────────────────┐
  │ Date:   \d{1,2} Month \d{4}     │  → "15 July 2024"
  │ Time:   \d{1,2}:\d{2} am|pm     │  → "3:30 pm"
  │ Name:   (?:Paid to|To:) (.*)    │  → "Rahul Sharma"
  └──────────────────────────────────┘
       │
       ▼
  Structured Output
  { date, time, recipient }
```

### 7.2 Supported Payment Apps

The regex patterns are designed to parse screenshots from:
- **Google Pay (GPay)** - "Paid to" format
- **PhonePe** - "To:" format
- **Paytm** - "Paid to" format

### 7.3 Extraction Logic

- **Date**: Matches `DD Month YYYY` where Month is 3+ character abbreviation (Jan-Dec)
- **Time**: Matches `H:MM am/pm` format (12-hour clock)
- **Recipient**: Captures text between "Paid to"/"To:" and terminator patterns (UPI ID, From, UPI Ref No, etc.)
- Multi-line recipient names are joined with spaces

---

## 8. Database Design

### 8.1 Entity-Relationship Diagram

```
┌──────────────┐     ┌──────────────────┐     ┌──────────────┐
│    roles     │     │     users         │     │ user_details │
├──────────────┤     ├──────────────────┤     ├──────────────┤
│ id (PK)      │◄────│ role_id (FK)      │     │ id (PK)      │
│ name (UQ)    │     │ id (PK)           │────►│ user_id (FK) │
└──────────────┘     │ phoneNo (UQ)      │     │ firstName    │
                     │ username          │     │ lastName     │
                     │ password          │     │ dateOfBirth  │
                     │ createdAt         │     │ profilePicUrl│
                     │ updatedAt         │     │ createdAt    │
                     └──────────────────┘     │ updatedAt    │
                            │                  └──────────────┘
                            │ (1:M)
                            ▼
┌──────────────┐     ┌──────────────────┐     ┌────────────────┐
│  category    │     │    expense        │     │payment_methods │
├──────────────┤     ├──────────────────┤     ├────────────────┤
│ id (PK)      │◄────│ category_id (FK)  │     │ id (PK)        │
│ name (UQ)    │     │ id (PK)           │────►│ name (UQ)      │
│ created_by   │     │ userId (FK)       │     │ createdAt      │
│ parent_id(FK)│     │ amount            │     │ updatedAt      │
│ createdAt    │     │ description       │     └────────────────┘
│ updatedAt    │     │ payment_method_id │
└──────────────┘     │ splitCount (def 1)│     ┌──────────────┐
      │              │ isRecurring       │     │     otp      │
      │ (self-ref)   │ expenseTimestamp  │     ├──────────────┤
      └──────►       │ createdAt         │     │ phoneNo (PK) │
                     │ updatedAt         │     │ otpNumber    │
                     └──────────────────┘     │ otpTask      │
                                               │ generatedAt  │
                                               └──────────────┘
```

### 8.2 Key Design Choices

- **Phone as unique identifier**: No email required - reduces signup friction for Indian UPI users
- **Hierarchical categories**: `parent_category_id` self-reference enables Food → Lunch, Food → Dinner subcategories
- **Split tracking**: `splitCount` field supports split-bill scenarios (divide amount among N people)
- **Recurring flag**: `isRecurring` marks subscriptions/recurring payments for analytics
- **Flexible timestamp**: `expenseTimestamp` as String allows manual date entry (not tied to creation time)
- **OTP table**: Phone number as PK means each phone has exactly one active OTP (new OTP overwrites old)
- **Audit columns**: `createdAt` (`@CreationTimestamp`) and `updatedAt` (`@UpdateTimestamp`) on every entity

---

## 9. Authentication Flow (OTP + JWT)

### 9.1 Why OTP Instead of Username/Password?

1. **UPI ecosystem alignment**: Indian users identify with phone numbers, not emails
2. **No password management**: Users don't need to remember/reset passwords
3. **Implicit phone verification**: OTP proves phone ownership
4. **Security**: OTP is time-bound, single-use, and tied to the device receiving the SMS

### 9.2 Complete Auth Sequence

```
┌──────────┐          ┌──────────────┐         ┌────────┐      ┌────────┐
│  Flutter  │          │ Spring Boot   │         │ Twilio │      │ MySQL  │
└────┬─────┘          └──────┬───────┘         └───┬────┘      └───┬────┘
     │                       │                     │               │
     │ POST /api/auth/send-otp                     │               │
     │ { phone: "9876543210" }                     │               │
     │──────────────────────►│                     │               │
     │                       │                     │               │
     │                       │ Generate OTP (6-digit)              │
     │                       │─────────────────────────────────────►
     │                       │    INSERT/UPDATE otp table          │
     │                       │◄────────────────────────────────────│
     │                       │                     │               │
     │                       │ SMS: "Your OTP is 483201"           │
     │                       │────────────────────►│               │
     │                       │                     │──►User's Phone│
     │  { status: DELIVERED }│                     │               │
     │◄──────────────────────│                     │               │
     │                       │                     │               │
     │ POST /api/auth/login  │                     │               │
     │ { phone, otp: 483201 }│                     │               │
     │──────────────────────►│                     │               │
     │                       │                     │               │
     │              PhoneNumberAuthenticationToken                  │
     │              ┌────────────────────────────┐                 │
     │              │ 1. Look up OTP by phone    │────────────────►│
     │              │ 2. Compare OTP values      │◄────────────────│
     │              │ 3. Load user by phone       │────────────────►│
     │              │ 4. Build Authentication obj │◄────────────────│
     │              └────────────────────────────┘                 │
     │                       │                     │               │
     │                 JwtTokenProvider                             │
     │              ┌────────────────────────────┐                 │
     │              │ Subject: "9876543210"       │                │
     │              │ IssuedAt: now               │                │
     │              │ Expiry: now + 7 days        │                │
     │              │ Sign: HMAC-SHA(secret)      │                │
     │              └────────────────────────────┘                 │
     │                       │                     │               │
     │ { token: "eyJhbG..." }│                     │               │
     │◄──────────────────────│                     │               │
     │                       │                     │               │
     │ GET /api/expense/user/1                     │               │
     │ Authorization: Bearer eyJhbG...             │               │
     │──────────────────────►│                     │               │
     │              ┌────────────────────────────┐                 │
     │              │ JwtAuthenticationFilter     │                │
     │              │ 1. Extract Bearer token     │                │
     │              │ 2. Validate signature+expiry│                │
     │              │ 3. Extract phone from claims│                │
     │              │ 4. Load user, set context   │                │
     │              └────────────────────────────┘                 │
     │                       │                     │               │
     │  { expenses: [...] }  │                     │               │
     │◄──────────────────────│                     │               │
```

### 9.3 JWT Token Structure

```
Header:  { "alg": "HS256", "typ": "JWT" }
Payload: { "sub": "9876543210", "iat": 1720000000, "exp": 1720604800 }
Signature: HMAC-SHA256(base64(header) + "." + base64(payload), secret)
```

---

## 10. API Reference

### Authentication

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/auth/send-otp` | Public | Send OTP to phone number |
| POST | `/api/auth/login` | Public | Login with phone + OTP, returns JWT |
| POST | `/api/auth/register` | Public | Register new user with profile details |

### Expenses

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/expense` | USER | Create new expense |
| GET | `/api/expense/{id}` | USER | Get expense by ID |
| GET | `/api/expense/user/{userId}` | Public | Get all user expenses |
| PUT | `/api/expense/{id}` | USER | Update expense |
| DELETE | `/api/expense/{id}` | USER | Delete expense |

### Categories

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/category` | USER | Create category (supports parent-child) |
| GET | `/api/category/{id}` | USER | Get category |
| PUT | `/api/category/{id}` | USER | Update category |
| DELETE | `/api/category/{id}` | USER | Delete category |

### Payment Methods

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/payment-methods` | USER | Create payment method |
| GET | `/api/payment-methods` | USER | List all payment methods |
| GET | `/api/payment-methods/{id}` | USER | Get payment method |
| PUT | `/api/payment-methods/{id}` | USER | Update payment method |
| DELETE | `/api/payment-methods/{id}` | USER | Delete payment method |

### Users

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/user` | Public | Create user |
| GET | `/api/user/{id}` | Public | Get user by ID |
| GET | `/api/user/phone/{phone}` | Public | Get user by phone |
| GET | `/api/user` | Public | List all users |
| PUT | `/api/user/{id}` | Authenticated | Update user |
| DELETE | `/api/user/{id}` | Authenticated | Delete user |

---

## 11. Security Architecture

### 11.1 Spring Security Filter Chain

```
Incoming Request
       │
       ▼
  CSRF Filter (DISABLED - stateless API)
       │
       ▼
  URL Authorization
  ├─ GET /api/** → PERMIT ALL
  ├─ /api/auth/** → PERMIT ALL
  └─ Everything else → AUTHENTICATED
       │
       ▼
  JwtAuthenticationFilter (before UsernamePasswordAuthenticationFilter)
  ├─ Extract "Bearer xxx" from Authorization header
  ├─ JwtTokenProvider.validateToken(token)
  │   ├─ MalformedJwtException → "Invalid JWT token"
  │   ├─ ExpiredJwtException → "Expired JWT token"
  │   ├─ UnsupportedJwtException → "Unsupported JWT token"
  │   └─ Valid → continue
  ├─ JwtTokenProvider.getUsername(token) → phone number
  ├─ CustomUserDetailsService.loadUserByUsername(phone)
  └─ Set UsernamePasswordAuthenticationToken in SecurityContextHolder
       │
       ▼
  Method-Level Security
  @PreAuthorize("hasRole('USER')") on controller methods
       │
       ▼
  Controller handles request
```

### 11.2 Custom Auth Provider

`PhoneNumberAuthenticationProvider` implements `AuthenticationProvider`:
- Accepts `PhoneNumberAuthenticationToken` (custom token type)
- Validates OTP from database
- Loads user details via `CustomUserDetailsService`
- Returns authenticated token with granted authorities

### 11.3 Security Decisions

| Decision | Rationale |
|---|---|
| CSRF disabled | Stateless JWT API - no cookies/sessions to protect |
| GET endpoints public | Read operations don't modify data; simplifies mobile development |
| 7-day token expiry | Balance between UX (not logging in daily) and security |
| Phone number as subject | Unique identifier that maps to user's primary identity |
| HMAC-SHA signing | Symmetric key - simpler than RSA for single-service architecture |

---

## 12. Key Design Decisions & Trade-offs

### 12.1 Architectural Decisions

| Decision | Why | Trade-off |
|---|---|---|
| **Monolithic backend** | Single Spring Boot app is simpler to develop, deploy, debug | Would need to split into microservices at scale (auth service, expense service, etc.) |
| **OTP stored in DB** | Simple, persistent, survives server restarts | Redis/cache would be faster for OTP lookups. No OTP expiry mechanism currently. |
| **Phone-only auth** | Matches Indian UPI ecosystem. Zero password management. | Can't recover account if phone number changes. No 2FA (OTP is the only factor). |
| **Flutter for frontend** | One codebase, 6 platforms. Rich widget library. | Larger app size than native. Smaller hiring pool than React Native. |
| **Python OCR as separate module** | Best OCR libraries are in Python. Keeps concerns separated. | Extra service to deploy. Need HTTP bridge or queue between Java backend and Python. |
| **JPA ddl-auto=update** | Auto schema migration during development | Dangerous in production - should use Flyway/Liquibase for versioned migrations |
| **DTO pattern everywhere** | Decouples API contract from database schema. Security (don't expose entity internals). | More classes to maintain. ModelMapper adds runtime overhead. |
| **Hierarchical categories** | Users can create Food → Breakfast, Travel → Cab, etc. | Self-referencing FK adds complexity to queries and UI rendering. |

### 12.2 What Could Be Improved

| Area | Current State | Improvement |
|---|---|---|
| OTP expiry | No TTL on OTPs | Add timestamp check (5-min window) |
| Rate limiting | None | Add rate limits on OTP sending to prevent abuse |
| Caching | None | Redis cache for frequently accessed categories, payment methods |
| State management | Direct widget state | BLoC/Riverpod/Provider for scalable state management |
| Error handling (frontend) | Basic | Comprehensive error UI, retry logic, offline support |
| Testing | Minimal | Unit tests for services, integration tests for API, widget tests |
| CI/CD | None | GitHub Actions for build, test, deploy pipeline |
| Database migrations | ddl-auto=update | Flyway/Liquibase for versioned, reversible migrations |
| API documentation | None | Swagger/OpenAPI spec generation |
| Logging | Basic Spring logging | Structured logging with ELK stack |

---

## 13. Interview Q&A - Potential Questions

### Architecture & Design

**Q: Why did you choose a monolithic architecture instead of microservices?**
> The application has a small bounded context (auth, expenses, categories) that shares the same database. Microservices would add network latency, deployment complexity, and data consistency challenges without any scaling benefit at this stage. Monolith-first is the right approach - extract services only when there's a clear need (e.g., OCR module could become a separate service if processing load grows).

**Q: How does the authentication flow work? Walk me through it.**
> Phone-first OTP flow: (1) User enters phone number, (2) Backend generates 6-digit OTP via `DecimalFormat("000000")` and sends it through Twilio SMS API, (3) OTP is stored in MySQL with phone number as PK, (4) User enters OTP, app sends phone+OTP to `/api/auth/login`, (5) Custom `PhoneNumberAuthenticationProvider` validates OTP against DB, (6) On success, `JwtTokenProvider` generates a JWT with phone as subject, HMAC-SHA signed, 7-day expiry, (7) All subsequent requests carry this JWT in the `Authorization: Bearer` header, (8) `JwtAuthenticationFilter` intercepts every request, validates the token, and sets the `SecurityContext`.

**Q: Why OTP-based auth instead of email/password?**
> Three reasons: (1) Target users are Indian UPI users who identify with phone numbers, not emails - reduces friction. (2) No password management overhead - no forgot password flows, no password hashing/salting, no credential stuffing risk. (3) Phone verification is implicit - OTP proves phone ownership. The trade-off is dependence on Twilio (cost) and inability to recover accounts if phone number changes.

**Q: How would you handle OTP expiry?**
> Currently the OTP table has `generatedAt` timestamp but no expiry check. I'd add a validation: `if (ChronoUnit.MINUTES.between(otp.getGeneratedAt(), LocalDateTime.now()) > 5) throw new OtpExpiredException()`. For production, I'd move OTPs to Redis with a 5-minute TTL, which auto-deletes expired OTPs and is faster than MySQL for this access pattern.

**Q: Explain the DTO pattern and why you used it.**
> DTOs (Data Transfer Objects) decouple the API contract from the database schema. For example, `ExpenseDto` doesn't expose the JPA `User` entity's internal ID or role - it only includes `userId` as a Long. This provides: (1) Security - internal entity fields aren't leaked, (2) Flexibility - API shape can evolve independently of the DB schema, (3) Validation - DTOs carry `@NotBlank`, `@NotNull` annotations specific to the API contract. ModelMapper handles the DTO↔Entity conversion to avoid manual mapping code.

**Q: How does the Spring Security filter chain work in your application?**
> Request flow: (1) CSRF filter is disabled (stateless JWT API), (2) URL authorization check - GET endpoints and auth endpoints are public, everything else needs authentication, (3) `JwtAuthenticationFilter` runs before `UsernamePasswordAuthenticationFilter` - it extracts the Bearer token, validates it via `JwtTokenProvider`, loads user details, and sets the `SecurityContext`, (4) Method-level `@PreAuthorize("hasRole('USER')")` annotations enforce role-based access on individual controller methods. The entry point handler returns 401 for unauthenticated requests.

### Database & Data

**Q: Walk me through your database design.**
> 7 tables: `users` (phone-based identity), `user_details` (profile info, 1:1 with users), `roles` (RBAC), `expense` (core transaction data), `category` (hierarchical with self-referencing FK for subcategories), `payment_methods` (CASH/UPI/CREDIT/DEBIT), `otp` (phone as PK, single active OTP per number). Key relationships: User owns many Expenses, each Expense belongs to one Category and one PaymentMethod. Categories support parent-child hierarchies via `parent_category_id`.

**Q: Why MySQL and not a NoSQL database like MongoDB?**
> Financial data is inherently relational - expenses belong to users, categories, and payment methods with strict foreign key relationships. ACID transactions are critical (registration creates User + UserDetails atomically). SQL's JOIN operations power analytics queries (expenses grouped by category, filtered by date range). MongoDB would require denormalization and lose referential integrity guarantees.

**Q: How would you handle split expenses?**
> The `splitCount` field in the Expense entity stores how many people split the bill. The effective per-person amount is `amount / splitCount`. Currently it's a simple integer. For a production version, I'd add a `Split` entity that tracks individual participants, their share percentages, and settlement status (paid/unpaid).

### Frontend

**Q: Why Flutter instead of React Native?**
> Three main reasons: (1) Flutter renders via its own Skia engine, giving pixel-perfect UI on all platforms without relying on native components - this matters for the chart visualizations. (2) Hot reload is faster than React Native's. (3) Dart's null safety catches errors at compile time. The trade-off is a smaller community than React Native and larger APK size (~20MB vs ~7MB for a hello world).

**Q: How do the charts work?**
> I use the `fl_chart` library. The bar chart (`ExpensesBarChart`) receives a list of 7 daily totals and renders them as vertical bars with the days of the week as labels. The pie chart (`ExpensesPieChart`) receives a Map<String, double> of category→amount and renders proportional segments with color coding and a legend. Both are Flutter-native widgets (not web views), so they animate smoothly and integrate with the widget tree.

**Q: How would you implement state management at scale?**
> Currently using `StatefulWidget` with local state, which works for a small app. At scale, I'd adopt BLoC (Business Logic Component) pattern: (1) Each screen has a BLoC that manages its state, (2) Events flow in (UserClickedAdd), states flow out (ExpenseLoadedState), (3) Repository layer abstracts HTTP calls, (4) Streams provide reactive UI updates. Alternatively, Riverpod for its compile-time safety and simpler API.

### OCR Module

**Q: How does the OCR pipeline work?**
> Four stages: (1) Image loading via Pillow, (2) Preprocessing with OpenCV (grayscale, noise reduction, contrast enhancement), (3) Text extraction via Tesseract OCR engine, (4) Pattern matching with regex to extract structured data. The regex patterns handle three formats: date (`DD Month YYYY`), time (`H:MM am/pm`), and recipient name (text between "Paid to"/"To:" and terminator patterns like "UPI ID:" or "From:").

**Q: What's the accuracy of the OCR? How would you improve it?**
> Tesseract gives ~85-90% accuracy on clean mobile screenshots. Failures happen with poor image quality, non-standard fonts, or overlapping UI elements. Improvements: (1) Add image preprocessing - adaptive thresholding, deskewing, (2) Train a custom Tesseract model on UPI app screenshot fonts, (3) Use Google Vision API or AWS Textract for production accuracy (~98%), (4) Add amount extraction using regex for currency patterns (₹ symbol, comma-separated numbers), (5) Confidence scoring to flag low-confidence extractions for manual review.

### Scalability & Production

**Q: What would you change for production deployment?**
> (1) Replace `ddl-auto=update` with Flyway migrations, (2) Add Redis for OTP storage with TTL, (3) Implement rate limiting on OTP endpoints (Bucket4j or Spring Cloud Gateway), (4) Add Swagger/OpenAPI documentation, (5) Structured logging with correlation IDs, (6) CI/CD pipeline with GitHub Actions, (7) Docker containerization + Kubernetes for scaling, (8) API versioning (v1/v2), (9) Database connection pooling (HikariCP tuning), (10) HTTPS enforcement, (11) Input sanitization for SQL injection prevention (already handled by JPA parameterized queries).

**Q: How would you handle 10,000 concurrent users?**
> (1) Horizontal scaling - multiple Spring Boot instances behind a load balancer (JWT is stateless, so any instance can handle any request), (2) Read replicas for MySQL to handle GET-heavy traffic, (3) Redis caching for categories and payment methods (rarely change), (4) Connection pooling (HikariCP with appropriate pool size), (5) Database query optimization with proper indexes on `userId`, `category_id`, `phoneNo`, (6) CDN for Flutter web assets, (7) If OCR becomes a bottleneck, run it as an async job queue (SQS/RabbitMQ) separate from the sync API.

**Q: How do you ensure data consistency in the registration flow?**
> The `register()` method in `AuthServiceImpl` is annotated with `@Transactional`. This means the User creation and UserDetails creation happen in a single database transaction. If UserDetails creation fails (e.g., validation error), the User creation is rolled back. Without this, we'd have orphan User records without profile data.

### Security

**Q: What security vulnerabilities have you considered?**
> (1) **SQL Injection**: Mitigated by JPA parameterized queries - never concatenating user input into SQL. (2) **JWT token theft**: Mitigated by 7-day expiry and HMAC signing. Would add token blacklisting for logout. (3) **OTP brute force**: Currently vulnerable - should add rate limiting (max 3 attempts) and exponential backoff. (4) **Phone enumeration**: The register endpoint reveals if a phone exists. Would return a generic response regardless. (5) **CSRF**: Disabled intentionally for stateless API (tokens in headers, not cookies). (6) **Mass assignment**: DTO pattern prevents binding arbitrary fields to entities.

**Q: How would you implement logout?**
> JWT is stateless, so there's no server-side session to invalidate. Options: (1) **Token blacklist**: Store invalidated JWTs in Redis with TTL matching remaining expiry. Check blacklist in `JwtAuthenticationFilter`. (2) **Short-lived tokens + refresh tokens**: Issue 15-min access tokens and 7-day refresh tokens. Logout revokes the refresh token. (3) **Token versioning**: Add a version number to User entity; increment on logout. JWT validation checks if token version matches user's current version.

---

## Summary

Spend Sherlock is a full-stack personal finance tracker that demonstrates:

- **Backend engineering**: Spring Boot with custom phone-based authentication, JWT security, layered architecture, JPA/Hibernate ORM, Twilio integration
- **Frontend engineering**: Cross-platform Flutter app with chart visualizations, responsive UI, and Material Design
- **ML/Computer Vision**: Python OCR pipeline for automated receipt scanning using Tesseract and OpenCV
- **System design**: RESTful API design, role-based access control, transactional data management, DTO patterns
- **Domain modeling**: Financial data modeling with hierarchical categories, split tracking, and multi-payment-method support

The project solves a real problem (expense tracking for UPI users) using a polyglot tech stack (Java, Dart, Python) with production-grade patterns while maintaining simplicity appropriate for its current scale.
