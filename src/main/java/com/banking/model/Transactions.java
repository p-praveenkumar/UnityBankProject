package com.banking.model;

import java.sql.Timestamp;

public class Transactions {
    private String type;
    private double amount;
    private int accNum;
    private Timestamp date;

    public Transactions(String type, double amount, int accNum, Timestamp date) {
        this.type = type;
        this.amount = amount;
        this.accNum = accNum;
        this.date = date;
    }

    public String getType() { return type; }
    public double getAmount() { return amount; }
    public int getAccNum() { return accNum; }
    public Timestamp getDate() { return date; }
}
