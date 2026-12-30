package Question2;

import java.util.List;

public class PayrollService {
    public long calculateTotalSalary(List<Employee> employees) {
        long total = 0;
        for (var employe : employees) {
            var salary = employe.calculateSalary();
            total += salary;
        }
        return total;
    }
}
