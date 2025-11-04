package com.banking.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;

import dbConnection.DBconnection;

public class DbLogic {
public	static Connection conn;
public static PreparedStatement ps;
public static ResultSet rSet;

	
	public static int crateAccount(String name,String email, String pass,long phone) throws ClassNotFoundException, SQLException {
conn =DBconnection.giveConnection();
		String iqry="insert into bankaccount(name,email,password,phone,balance) values (?,?,?,?,?)";
		 ps=conn.prepareStatement(iqry,PreparedStatement.RETURN_GENERATED_KEYS);
		 ps.setString(1, name);
		 ps.setString(2, email);
		 ps.setString(3, pass);
		 ps.setLong(4, phone);
		 ps.setDouble(5, 0.0);
		
		int rs= ps.executeUpdate();
		if(rs>0) {
rSet =ps.getGeneratedKeys();
if(rSet.next()) {
	return rSet.getInt(1);
}
}

	return -1;
		
	}
	
	
	public static AccountUser login(String email,String pass) throws SQLException, ClassNotFoundException {
		
		String sqry="select * from bankaccount where email=? and password=?";
		conn=DBconnection.giveConnection();
		ps=conn.prepareStatement(sqry);
	ps.setString(1, email);
	ps.setString(2, pass);
	
	 rSet= ps.executeQuery();
	if(rSet.next()) {
		int id=rSet.getInt(1);
		String name=rSet.getString(2);
		String mail=rSet.getString(3);
		long phone=rSet.getLong(4);
		String password=rSet.getString(5);
	double bal=rSet.getDouble(6);
	AccountUser user=new AccountUser();
	
	user.setName(name);
	user.setEmail(mail);
	user.setPassword(password);
	user.setPhone(phone);
	user.setId(id);
	System.out.println(user.getName());
	return  user;
	}
	else {
		System.out.println("No Matching Data Found for : "+email);
	}
	return null;
	}
	

	public static AccountUser viewAccount(int accId) throws SQLException, ClassNotFoundException {
		String sqry="select * from bankaccount where id=?";
		conn=DBconnection.giveConnection();
		ps= conn.prepareStatement(sqry);
		ps.setInt(1, accId);
		rSet=ps.executeQuery();
		if(rSet.next()) {
   AccountUser user=new AccountUser();
   user.setId(rSet.getInt("id"));
   user.setEmail(rSet.getString("email"));
   user.setName(rSet.getString("name"));
   user.setPassword(rSet.getString("password"));
   user.setPhone(rSet.getLong("phone"));
   user.setBalance(rSet.getDouble("balance"));
		return user;
		}
	return null;
	}

	public static boolean deposit(double damnt,int accId) throws SQLException, ClassNotFoundException {
	 conn=DBconnection.giveConnection();
		if(damnt>0) {
			String uqry="update bankaccount set balance=balance+? where id=?";

		ps=conn.prepareStatement(uqry);
		ps.setDouble(1, damnt);
		ps.setInt(2, accId);
		int rs=ps.executeUpdate();
		if(rs>0) {
			accountStatement(conn, "Credited",damnt, accId);
			
return true;
		}
		}
		return false;
	}

	public static boolean withdraw(double wamnt, String pass, int accId) throws SQLException, ClassNotFoundException {
	    conn = DBconnection.giveConnection(); // Ensure connection
	    String sqry = "select password, balance from bankaccount where id=?";
	    ps = conn.prepareStatement(sqry);
	    ps.setInt(1, accId);
	    rSet = ps.executeQuery();
	    
	    if (rSet.next()) {
	        String dbPass = rSet.getString("password");
	        double currentBalance = rSet.getDouble("balance");

	        // PIN / Password validation
	        if (pass.equals(dbPass)) {
	            // Amount validation
	            if (wamnt > 0 && wamnt <= currentBalance) {
	                String uqry = "update bankaccount set balance=balance-? where id=?";
	                ps = conn.prepareStatement(uqry);
	                ps.setDouble(1, wamnt);
	                ps.setInt(2, accId);
	                int rs = ps.executeUpdate();

	                if (rs > 0) {
	                    accountStatement(conn, "Withdraw", wamnt, accId); // Transaction record
	                   
	                    return true;
	                }
	            } else {
	                System.err.println("Insufficient balance or invalid amount.");
	            }
	        } else {
	            System.err.println("Invalid PIN / password.");
	        }
	    } else {
	        System.err.println("Account not found.");
	    }
	    return false;
	}


	
	
	public static double getCurrentBalance(int acc_id) throws SQLException {
		String qry="Select balance from bankaccount where id =?";
	ps=conn.prepareStatement(qry);
	ps.setInt(1, acc_id);
	rSet=ps.executeQuery();
	if(rSet.next()) {
		return rSet.getDouble("balance");
	}
	return -1;
	}
	
	public static boolean transfer(int senderId, double amount, int receiverId, String pass) throws ClassNotFoundException {
        Connection conn = null;
        try {
            conn = DBconnection.giveConnection();
            conn.setAutoCommit(false);

            // 1. Check sender
            String s1 = "SELECT password, balance FROM bankaccount WHERE id=?";
            PreparedStatement ps1 = conn.prepareStatement(s1);
            ps1.setInt(1, senderId);
            ResultSet rs1 = ps1.executeQuery();
            if (!rs1.next()) {
                rs1.close();
                ps1.close();
                conn.close();
                return false;
            }
            String dbPass = rs1.getString("password");
            double currentBalance = rs1.getDouble("balance");
            rs1.close();
            ps1.close();

            if (!dbPass.equals(pass)) {
                conn.rollback();
                conn.setAutoCommit(true);
                conn.close();
                return false;
            }
            if (amount > currentBalance) {
                conn.rollback();
                conn.setAutoCommit(true);
                conn.close();
                return false;
            }

            // 2. Make sure receiver exists
            String checkReceiver = "SELECT id FROM bankaccount WHERE id=?";
            PreparedStatement psCheck = conn.prepareStatement(checkReceiver);
            psCheck.setInt(1, receiverId);
            ResultSet rsCheck = psCheck.executeQuery();
            if (!rsCheck.next()) {
                rsCheck.close();
                psCheck.close();
                conn.rollback();
                conn.setAutoCommit(true);
                conn.close();
                return false;
            }
            rsCheck.close();
            psCheck.close();

            // 3. Update sender
            String dec = "UPDATE bankaccount SET balance = balance - ? WHERE id = ?";
            PreparedStatement psDec = conn.prepareStatement(dec);
            psDec.setDouble(1, amount);
            psDec.setInt(2, senderId);
            int u1 = psDec.executeUpdate();

            // 4. Update receiver
            String inc = "UPDATE bankaccount SET balance = balance + ? WHERE id = ?";
            PreparedStatement psInc = conn.prepareStatement(inc);
            psInc.setDouble(1, amount);
            psInc.setInt(2, receiverId);
            int u2 = psInc.executeUpdate();

            if (u1 > 0 && u2 > 0) {
                accountStatement(conn, "Transfer Sent", amount, senderId);
                accountStatement(conn, "Transfer Received", amount, receiverId);
                conn.commit();
                conn.setAutoCommit(true);
                psDec.close();
                psInc.close();
                conn.close();
                return true;
            } else {
                conn.rollback();
                conn.setAutoCommit(true);
                psDec.close();
                psInc.close();
                conn.close();
                return false;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            try { if (conn != null) conn.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            try { if (conn != null) { conn.setAutoCommit(true); conn.close(); } } catch (Exception ex) {}
            return false;
        }
    }

    // This version of accountStatement uses the same connection (if available)
    private static void accountStatement(Connection conn, String type, double amnt, int id) throws SQLException {
        String qry = "INSERT INTO transaction (type, amount, accNum, date) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(qry);
        ps.setString(1, type);
        ps.setDouble(2, amnt);
        ps.setInt(3, id);
        ps.setTimestamp(4, new Timestamp(System.currentTimeMillis()));
        ps.executeUpdate();
        ps.close();
    }
	
	public static ArrayList getTransactions(int accId) throws SQLException, ClassNotFoundException {
        conn = DBconnection.giveConnection();
        String qry = "SELECT * FROM transaction WHERE accNum=? order by date desc";
        ps = conn.prepareStatement(qry);
        ps.setInt(1, accId);
        rSet = ps.executeQuery();

        ArrayList list = new ArrayList();
        while (rSet.next()) {
            String type = rSet.getString("type");
            double amount = rSet.getDouble("amount");
            int accNum = rSet.getInt("accNum");
            java.sql.Timestamp date = rSet.getTimestamp("date");

            Transactions t = new Transactions(type, amount, accNum, date);
            list.add(t);
        }
        return list;
    }


}




//public static boolean transfer(int senderId , double tamnt,int reciverId, String pass) throws ClassNotFoundException  {
//try {
//	conn=DBconnection.giveConnection();
//	conn.setAutoCommit(false);
//	 
//String sqry1="select password, balance from bankaccount where id=?";
//ps=conn.prepareStatement(sqry1);
//ps.setInt(1, senderId);
//rSet=ps.executeQuery();
//if(rSet.next()) {
//	String dbPass=rSet.getString("password");
//	double currentBalance=rSet.getDouble("balance");
//	
//	if(tamnt<=currentBalance && dbPass.equals(pass)) {
//String uqry1="update bankaccount set balance=balance-? where id=?";
//ps=conn.prepareStatement(uqry1);
//ps.setDouble(1,tamnt);
//ps.setInt(2, senderId);
//int rs1=ps.executeUpdate();
//
//String uqry2="update bankaccount set balance=balance+? where id=?";
//ps=conn.prepareStatement(uqry2);
//ps.setDouble(1, tamnt);
//ps.setInt(2, reciverId);
//int rs2=ps.executeUpdate();
//double R_balance = getCurrentBalance(reciverId);
//
////accountStatement(  tamnt,"Credited from Ac_id", loginId);
////System.out.println(tamnt+" Credited to "+id+" acId");
//if(rs1!=0 && rs2!=0)
//{	
//	accountStatement("Transfer Sent", tamnt, senderId );
//	
//
//	accountStatement("Transfer Received", tamnt, reciverId);
//	
//	conn.commit();
//	return true;
//}else {
//	conn.rollback();
//return false;
//}
//}else {
//	System.out.println("Insufficient Balance to Transfer");
//	conn.rollback();
//	return false;
//}
//
//}else {
//	System.out.println("Your Accpunt Not Found");
//return false;
//}
//
//}catch (SQLException e) {
//	e.printStackTrace();
//	
//}
//try {
//conn.rollback();
//} catch (SQLException e1) {
//// TODO Auto-generated catch block
//e1.printStackTrace();
//}
//finally {
//try {
//	conn.setAutoCommit(true);
//} catch (SQLException e1) {
//	// TODO Auto-generated catch block
//	e1.printStackTrace();
//}
//
//}
//return false;
//}



//public static void accountStatement(String type,double amnt,int id) throws SQLException, ClassNotFoundException {
//	String qry="insert into transaction (type,amount,accNum,date)values(?,?,?,?)";
//	conn=DBconnection.giveConnection();
//	ps=conn.prepareStatement(qry);
//	ps.setString(1, type);
//	ps.setDouble(2, amnt);
//	ps.setInt(3, id);
//	ps.setTimestamp(4, Timestamp.valueOf(LocalDateTime.now()));
//	int rs =ps.executeUpdate();
//}
