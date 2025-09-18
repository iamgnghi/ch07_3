package com.example.ch07;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        @SuppressWarnings("unchecked")
        ArrayList<HashMap<String, Object>> cart = (ArrayList<HashMap<String, Object>>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");
        if ("add".equals(action)) {
            String item = request.getParameter("item");
            String priceStr = request.getParameter("price").replace("$", "");
            if (item != null && priceStr != null) {
                double price = Double.parseDouble(priceStr);
                boolean found = false;
                for (HashMap<String, Object> cartItem : cart) {
                    if (item.equals(cartItem.get("description"))) {
                        int qty = (Integer) cartItem.get("quantity");
                        cartItem.put("quantity", qty + 1);
                        found = true;
                        break;
                    }
                }
                if (!found) {
                    HashMap<String, Object> newItem = new HashMap<>();
                    newItem.put("description", item);
                    newItem.put("price", price);
                    newItem.put("quantity", 1);
                    cart.add(newItem);
                }
            }
        } else if ("update".equals(action)) {
            int index = Integer.parseInt(request.getParameter("index"));
            int newQty = Integer.parseInt(request.getParameter("quantity"));
            if (newQty > 0) {
                cart.get(index).put("quantity", newQty);
            } else {
                cart.remove(index);
            }
        } else if ("remove".equals(action)) {
            int index = Integer.parseInt(request.getParameter("index"));
            cart.remove(index);
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
