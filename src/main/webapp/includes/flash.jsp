<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String flashType = (String) session.getAttribute("flashType");
    String flashMessage = (String) session.getAttribute("flashMessage");
    if (flashMessage != null) {
        session.removeAttribute("flashType");
        session.removeAttribute("flashMessage");
        String alertClass = "success".equals(flashType) ? "alert-success" : "alert-error";
        String icon = "success".equals(flashType) ? "fa-check-circle" : "fa-exclamation-circle";
%>
<div class="alert <%= alertClass %> alert-flash" style="transition: opacity 0.4s, transform 0.4s;">
    <i class="fas <%= icon %>"></i>
    <span><%= flashMessage %></span>
</div>
<% } %>
