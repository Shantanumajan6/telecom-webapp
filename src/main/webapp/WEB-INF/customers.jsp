<%@ page contentType="text/html;charset=UTF-8" %><%@ page import="com.example.telecom.Customer" %><%@ include file="header.jspf" %>
<h1>Customers</h1><p class="muted">Create customer records and view existing subscribers.</p>
<section class="panel"><h2>Add customer</h2>
<form method="post" action="${pageContext.request.contextPath}/customers" class="form-grid">
<label>First name *<input name="firstName" required maxlength="80"></label>
<label>Last name *<input name="lastName" required maxlength="80"></label>
<label>Phone *<input name="phone" required maxlength="20" placeholder="9876543210"></label>
<label>Email<input type="email" name="email" maxlength="120"></label>
<label>City<input name="city" maxlength="80"></label>
<div class="form-action"><button type="submit">Create customer</button></div>
</form></section>
<section class="panel"><h2>Customer directory <span class="count">${customers.size()}</span></h2>
<div class="table-wrap"><table><thead><tr><th>ID</th><th>Name</th><th>Phone</th><th>Email</th><th>City</th><th>Status</th><th>Action</th></tr></thead><tbody>
<% for (Customer c : (java.util.List<Customer>)request.getAttribute("customers")) { %>
<tr><td><%=c.id()%></td><td><strong><%=esc(c.firstName()+" "+c.lastName())%></strong></td><td><%=esc(c.phone())%></td><td><%=esc(c.email())%></td><td><%=esc(c.city())%></td><td><span class="badge"><%=esc(c.status())%></span></td><td><form method="post" action="${pageContext.request.contextPath}/customers" onsubmit="return confirm('Delete this customer?')"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<%=c.id()%>"><button class="danger" type="submit">Delete</button></form></td></tr>
<% } %>
<% if (((java.util.List<?>)request.getAttribute("customers")).isEmpty()) { %><tr><td colspan="7">No customers found.</td></tr><% } %>
</tbody></table></div></section>
<%! private String esc(String s) { if(s==null)return ""; return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#x27;"); } %>
<%@ include file="footer.jspf" %>
