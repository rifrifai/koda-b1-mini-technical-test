package Question2;

public class ContractEmployee extends Employee {
    private String name;
    private long workingHours;
    private long hourlyRate;

    public ContractEmployee(String name, long workingHours, long hourlyRate) {
        if (workingHours < 0)
            throw new IllegalArgumentException("Working hours can not be negative.");
        if (hourlyRate < 0)
            throw new IllegalArgumentException("Hourly rate can not be negative.");

        this.name = name;
        this.workingHours = workingHours;
        this.hourlyRate = hourlyRate;
    }

    public String getName() {
        return name;
    }

    @Override
    public long calculateSalary() {
        return workingHours * hourlyRate;
    }

}
