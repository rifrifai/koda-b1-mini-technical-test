public class BankAccount {
    private long balance;

    public BankAccount(long balance) {
        if (balance < 0)
            throw new IllegalArgumentException("balance must be positive");
        this.balance = balance;
    }

    public long getBalance() {
        return balance;
    }

    public boolean withdraw(long amount) {
        if (amount > balance)
            return false;
        else if (amount <= 0)
            return false;
        else
            balance -= amount;
        return true;
    }

    public boolean deposit(long amount) {
        if (amount <= 0)
            return false;
        else
            balance += amount;
        return true;
    }

}
