# TelecomOps sample web application

A small telecom subscriber portal built with **Java 21**, **Maven**, **Jakarta Servlet 6.1**, **JSP 4.0**, **Tomcat 11**, and **MySQL 8**.

## Features
- Dashboard with customer, plan and subscription counts.
- Customer directory: view, create and delete customer records.
- Mobile plan catalogue.
- Seed data for customers, plans and subscriptions.
- MySQL schema also includes `usage_records` for future usage/billing exercises.

## Requirements
- JDK 21
- Maven 3.9+
- Apache Tomcat 11.x
- MySQL 8.x

## 1. Create database and sample data
Run the SQL script as a MySQL administrator:

```bash
mysql -u root -p < database/schema.sql
```

The application defaults to:
- Database: `telecom_db`
- Username: `telecom_user`
- Password: `telecom_pass`

Create the application user (or use your own credentials and update environment variables):

```sql
CREATE USER IF NOT EXISTS 'telecom_user'@'localhost' IDENTIFIED BY 'telecom_pass';
GRANT SELECT, INSERT, UPDATE, DELETE ON telecom_db.* TO 'telecom_user'@'localhost';
FLUSH PRIVILEGES;
```

If Tomcat connects to MySQL from another host, create/grant the DB user for the Tomcat host rather than `localhost`.

## 2. Configure database connection (optional)
The app reads these environment variables:
- `DB_URL` (default `jdbc:mysql://localhost:3306/telecom_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC`)
- `DB_USER` (default `telecom_user`)
- `DB_PASSWORD` (default `telecom_pass`)

Set them in the Tomcat service environment before starting Tomcat. For a quick local test, the defaults work with the SQL user above.

## 3. Build WAR
From the project root:

```bash
mvn clean package
```

Output: `target/telecom.war`

## 4. Deploy to Tomcat 11
Copy the WAR into Tomcat's `webapps` directory:

```bash
cp target/telecom.war "$CATALINA_HOME/webapps/"
```

Start/restart Tomcat:

```bash
"$CATALINA_HOME/bin/startup.sh"
```

On Windows, copy `target\telecom.war` to `%CATALINA_HOME%\webapps\` and run `bin\startup.bat`.

Open:

`http://localhost:8080/telecom/`

## 5. Try it
1. Open **Customers**.
2. Add a subscriber using first name, last name and phone (required).
3. The new record appears in the customer directory and is persisted in MySQL.
4. Use **Delete** to remove a customer.
5. Open **Plans** to see the seeded plans.

## Notes
- This is a teaching/demo application, not production-hardened.
- Use a unique phone number for each customer.
- Database exceptions are logged by the servlet container; check Tomcat logs if the page reports an error.
- For production, add authentication/authorization, CSRF protection, validation, connection pooling, logging, migrations and secure secret management.
- No `web.xml` is required; servlet annotations are used.
