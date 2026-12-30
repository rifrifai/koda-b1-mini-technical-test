package Question2;

public class PermanentEmployee extends Employee {
    private String name;
    private long basicSalary;
    private long allowance;

    public PermanentEmployee(String name, long basicSalary, long allowance) {
        if (basicSalary <= 0)
            throw new IllegalArgumentException("Basic salary must be greater than 0.");
        if (allowance <= 0)
            throw new IllegalArgumentException("Allowance must be greater than 0.");

        this.name = name;
        this.basicSalary = basicSalary;
        this.allowance = allowance;
    }

    @Override
    public long calculateSalary() {
        return basicSalary + allowance;
    }

}
