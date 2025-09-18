<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
    <title>The Index page</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
<h2>CD List</h2>
<table>
    <tr>
        <th>Description</th>
        <th>Price</th>
        <th>Action</th>
    </tr>
    <%
        ArrayList<String[]> cdList = new ArrayList<>();
        cdList.add(new String[]{"86 (the band) - True Life Songs and Pictures", "$14.95"});
        cdList.add(new String[]{"Paddlefoot - The first CD", "$12.95"});
        cdList.add(new String[]{"Paddlefoot - The second CD", "$14.95"});
        cdList.add(new String[]{"Joe Rut - Genuine Wood Grained Finish", "$14.95"});
        for(String[] cd : cdList) {
    %>
    <tr>
        <td><%= cd[0] %></td>
        <td><%= cd[1] %></td>
        <td><a href="CartServlet?action=add&item=<%= cd[0] %>&price=<%= cd[1] %>" class="cart-button">Add To Cart</a></td>
    </tr>
    <% } %>
</table>
</body>
</html>