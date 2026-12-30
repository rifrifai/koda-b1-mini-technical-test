package Question4;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class OrderLine {
    private long productId;
    private int quantity;
    Map<Integer, Integer> initalStock;

    public OrderLine(Map<Integer, Integer> initalStock) {
        this.initalStock = initalStock;
    }

    public boolean processOrder(List<OrderLine> items) {
        return true;
    }

    public int getStock(int productId) {
        return quantity;
    }
}
