<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.HashMap" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
<h1>Checkout</h1>
<%
    @SuppressWarnings("unchecked")
    ArrayList<HashMap<String, Object>> cart = (ArrayList<HashMap<String, Object>>) session.getAttribute("cart");
    double totalAmount = 0.0;

    if (cart == null || cart.isEmpty()) {
%>
<p>Your cart is empty. Nothing to checkout.</p>
<a href="index.jsp" class="button">Continue Shopping</a>
<%
} else {
    for (HashMap<String, Object> item : cart) {
        double price = (Double) item.get("price");
        int quantity = (Integer) item.get("quantity");
        totalAmount += price * quantity;
    }
%>
<table>
    <tr>
        <th>Description</th>
        <th>Quantity</th>
        <th>Price</th>
        <th>Amount</th>
    </tr>
    <%
        for (HashMap<String, Object> item : cart) {
            double price = (Double) item.get("price");
            int quantity = (Integer) item.get("quantity");
            double amount = price * quantity;
    %>
    <tr>
        <td><%= item.get("description") %></td>
        <td><%= quantity %></td>
        <td>$<%= String.format("%.2f", price) %></td>
        <td>$<%= String.format("%.2f", amount) %></td>
    </tr>
    <%
        }
    %>
    <tr>
        <td colspan="3"><strong>Total</strong></td>
        <td><strong>$<%= String.format("%.2f", totalAmount) %></strong></td>
    </tr>
</table>
<p>Thank you for your order! Click the button below to complete your purchase.</p>
<form action="CartServlet" method="get">
    <input type="hidden" name="action" value="clear">
    <input type="submit" value="Complete Order" class="button">
</form>
<a href="index.jsp" class="button">Cancel and Continue Shopping</a>
<%
        // Xóa giỏ hàng sau khi hoàn tất (nếu người dùng nhấp Complete Order)
        if ("clear".equals(request.getParameter("action"))) {
            session.removeAttribute("cart");
        }
    }
%>
</body>
</html>