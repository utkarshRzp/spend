import re

import pytesseract
from PIL import Image
import os
import numpy as np
import cv2




def extract_transaction_datetime(ocr_text):
    # Define regex pattern to match time
    time_pattern = r'\d{1,2}:\d{2} (am|pm)'
    # Define regex pattern to match date in the format '15 July 2024'
    date_pattern = r'\d{1,2} (Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)[a-zA-Z]* \d{4}'

    # Search for time in the OCR text
    time_match = re.search(time_pattern, ocr_text, re.IGNORECASE)

    # Search for date in the OCR text
    date_match = re.search(date_pattern, ocr_text, re.IGNORECASE)

    transaction_time = time_match.group(0) if time_match else "Transaction Time not found."
    transaction_date = date_match.group(0) if date_match else "Transaction Date not found."

    return transaction_date, transaction_time


def getInfo(text):
    directory = r'C:\Users\jim\Downloads\Gpay Screenshots'
    for filename in os.listdir(directory):
        # Check if the file is a .jpeg file
        if filename.endswith('.jpeg') or filename.endswith('.jpg'):
            # Print the filename or perform further actions
            filedir = directory + '\\' + filename;
            ocr_text = extract_text_content(directory + '\\' + filename)
            # print(ocr_text)
            transaction_date, transaction_time = extract_transaction_datetime(ocr_text)
            recipient_name = extract_recipient(ocr_text)

            print("Transaction Date : ", transaction_date)
            print("Transaction Time : ", transaction_time)
            print("Recipient Name : ", recipient_name)


def extract_text_content(image_path):
    # image_path = 'C:/Users/jim/Downloads/WhatsApp Image 2024-07-15 at 20.24.14.jpeg'
    # image_path = 'C:/Users/jim/Downloads/PhonePeScreenshot.jpeg'
    # image_path = 'C:/Users/jim/Downloads/PaytmScreenshot.jpeg'
    # Open the image files
    image = Image.open(image_path)

    # Use Tesseract to do OCR on the image
    text = pytesseract.image_to_string(image)
    return text

def extract_recipient(ocr_text):
    # Define regex pattern to match the recipient following "Paid to"
    # Define regex pattern to match the recipient following "Paid to" or "To:"
    recipient_pattern = r'(?:Paid to|To:)\s*(.*?)(?:\s+UPI ID:|\s+From:|\s+UPI Ref No:|\s+Transfer Details|\s*$|(?:Debited from)|(?:Powered by))'


    # Search for recipient in the OCR text
    recipient_match = re.search(recipient_pattern, ocr_text, re.IGNORECASE | re.DOTALL)

    if recipient_match:
        recipient = recipient_match.group(1).replace("\n", " ").strip()
        return recipient
    else:
        return "Recipient not found."



def main():
    # ocr_text = extract_text_content()
    # print(ocr_text)
    # transaction_date, transaction_time = extract_transaction_datetime(ocr_text)
    # recipient_name = extract_recipient(ocr_text)
    # print("Transaction Date : ", transaction_date)
    # print("Transaction Time : ", transaction_time)
    # print("Recipient Name : ", recipient_name)
    text = ""
    getInfo(text)



if __name__ == "__main__":
    main()
