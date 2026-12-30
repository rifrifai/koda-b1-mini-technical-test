import java.util.List;

import Question2.ContractEmployee;
import Question2.Employee;
import Question2.PayrollService;
import Question2.PermanentEmployee;

public class App {
    public static void main(String[] args) throws Exception {
        System.out.println("Hello, World!");

        // ==== Question 1 ====
        BankAccount account = new BankAccount(100000);
        account.deposit(50000);
        account.withdraw(30000);
        System.out.println(account.getBalance());

        BankAccount account2 = new BankAccount(100000);
        System.out.println(account2.withdraw(150000));
        System.out.println(account2.deposit(-50000));
        System.out.println(account2.getBalance());

        // ===== Question 2 ======
        List<Employee> employees = List.of(
                new PermanentEmployee("Andi", -5000000, 500000),
                new ContractEmployee("Budi", 120, 25000));
        PayrollService service = new PayrollService();
        System.out.println(service.calculateTotalSalary(employees));

        // ===== Question 3 =====
        // Product keyboard = new Product(1, "Keyboard", 300000);
        // Product mouse = new Product(2, "Mouse", 150000);
        // ShoppingCart cart = new ShoppingCart();
        // cart.addItem(keyboard, 2);
        // cart.addItem(mouse, 1);
        // cart.addItem(keyboard, 1);
        // System.out.println(cart.getTotalPrice());
        // cart.removeItem(1);
        // System.out.println(cart.getTotalPrice());

        // ===== Question 4 =====

    }
}
