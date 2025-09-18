<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.HashMap" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
<h1>Your cart</h1>
<%
    @SuppressWarnings("unchecked")
    ArrayList<HashMap<String, Object>> cart = (ArrayList<HashMap<String, Object>>) session.getAttribute("cart");
    if (cart == null) {
        cart = new ArrayList<>();
        session.setAttribute("cart", cart);
    }
%>
<table>
    <tr>
        <th>Quantity</th>
        <th>Description</th>
        <th>Price</th>
        <th>Amount</th>
        <th></th>
    </tr>
    <%
        if (cart.isEmpty()) {
    %>
    <tr>
        <td colspan="5">Your cart is empty.</td>
    </tr>
    <%
    } else {
        for (int i = 0; i < cart.size(); i++) {
            HashMap<String, Object> item = cart.get(i);
            double price = (Double) item.get("price");
            int quantity = (Integer) item.get("quantity");
            double amount = price * quantity;
    %>
    <tr>
        <td>
            <form action="CartServlet" method="get">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="index" value="<%= i %>">
                <input type="text" name="quantity" value="<%= quantity %>" size="3">
                <input type="submit" value="Update">
            </form>
        </td>
        <td><%= item.get("description") %></td>
        <td>$<%= String.format("%.2f", price) %></td>
        <td>$<%= String.format("%.2f", amount) %></td>
        <td><a href="CartServlet?action=remove&index=<%= i %>" class="remove-button">Remove Item</a></td>
    </tr>
    <%
            }
        }
    %>
</table>
<p>To change the quantity, enter the new quantity and click on the Update button.</p>
<a href="index.jsp" class="button">Continue Shopping</a>
<a href="checkout.jsp" class="button">Checkout</a>
</body>
</html>