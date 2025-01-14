package com.project.financeTracker;

import com.project.financeTracker.model.PaymentMethod;
import com.project.financeTracker.model.Role;
import com.project.financeTracker.repository.PaymentMethodRepository;
import com.project.financeTracker.repository.RoleRepository;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

@SpringBootApplication
public class FinanceTrackerApplication implements CommandLineRunner {

	@Autowired
	private RoleRepository roleRepository;

	@Autowired
	private PaymentMethodRepository paymentMethodRepository;

	public static void main(String[] args) {
		SpringApplication.run(FinanceTrackerApplication.class, args);

	}


	@Override
	public void run(String... args) throws Exception {
		String addRole = args.length == 0 ? null :  args[0];
		if(addRole != null && !addRole.isEmpty()) {
			// ADD ADMIN ROLE
			Role adminRole = new Role();
			adminRole.setName("ROLE_ADMIN");
			roleRepository.save(adminRole);

			/// ADD USER ROLE
			Role userRole = new Role();
			userRole.setName("ROLE_USER");
			roleRepository.save(userRole);

			// ADD CASH
			PaymentMethod cashPayment = new PaymentMethod();
			cashPayment.setName("CASH");
			paymentMethodRepository.save(cashPayment);

			// ADD UPI
			PaymentMethod upiPayment = new PaymentMethod();
			upiPayment.setName("UPI");
			paymentMethodRepository.save(upiPayment);

			// ADD CREDIT CARD
			PaymentMethod creditCardPayment = new PaymentMethod();
			creditCardPayment.setName("CREDIT CARD");
			paymentMethodRepository.save(creditCardPayment);

			// ADD DEBIT CARD
			PaymentMethod debitCardPayment = new PaymentMethod();
			debitCardPayment.setName("DEBIT CARD");
			paymentMethodRepository.save(debitCardPayment);


		}

	}
}
