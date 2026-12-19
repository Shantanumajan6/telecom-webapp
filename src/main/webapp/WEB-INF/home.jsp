<%@ page contentType="text/html;charset=UTF-8" %><%@ include file="header.jspf" %>
<h1>Telecom Operations Dashboard</h1><p class="muted">Sample subscriber and plan management portal</p>
<div class="cards">
<div class="card"><span>Customers</span><strong>${customersCount}</strong><a href="customers">Manage customers →</a></div>
<div class="card"><span>Plans</span><strong>${plansCount}</strong><a href="plans">View plans →</a></div>
<div class="card"><span>Subscriptions</span><strong>${subscriptionsCount}</strong><small>Seeded sample data</small></div>
</div>
<section class="panel"><h2>Welcome</h2><p>Use this application to view the seeded telecom data and add or remove customer records. Customer data is stored in MySQL.</p></section>
<%@ include file="footer.jspf" %>
