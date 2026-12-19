<%@ page contentType="text/html;charset=UTF-8" %><%@ page import="com.example.telecom.PlanServlet.Plan" %><%@ include file="header.jspf" %>
<h1>Mobile plans</h1><p class="muted">Available sample prepaid plans.</p>
<section class="plan-grid">
<% for (Plan p : (java.util.List<Plan>)request.getAttribute("plans")) { %>
<article class="panel plan"><span class="badge"><%=p.validity()%> days</span><h2><%=p.name()%></h2><strong class="price">₹<%=p.price()%></strong><p><b><%=p.dataGb()%> GB</b> high-speed data</p><p><%=p.description()%></p></article>
<% } %>
</section>
<%@ include file="footer.jspf" %>
