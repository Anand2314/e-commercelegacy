# FlexiShop — Project Documentation

## Overview

FlexiShop is a Java-based e-commerce web application built with Spring MVC, Hibernate ORM, Apache ActiveMQ (JMS), and FreeMarker templating. It supports role-based access for three user types: **ADMIN**, **SUPPLIER**, and **USER**.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Web Framework | Spring MVC 5.3.30 |
| ORM | Hibernate 5.6.15 |
| Database | PostgreSQL |
| Messaging | Apache ActiveMQ 5.17.6 (JMS) |
| Templating | FreeMarker 2.3.32 |
| View Layer | JSP + JSTL |
| Serialization | Jackson 2.15.2 |
| Build Tool | Maven (WAR packaging) |
| Deployment | WildFly (or any Servlet container) |

---

## Project Structure

```
com.flexishop
├── HomeController.java              # Root "/" route → home.jsp
├── admin/
│   └── AdminController.java         # Admin dashboard
├── config/
│   └── AuthInterceptor.java         # Session-based auth guard
├── jms/
│   ├── OrderProducer.java           # Sends order to order.queue
│   ├── OrderConsumer.java           # Reads order.queue → saves + forwards to notification.queue
│   └── NotificationConsumer.java    # Reads notification.queue → generates email + XML invoice
├── notification/
│   └── EmailService.java            # Simulated email sender (console output)
├── order/
│   ├── controller/OrderController.java
│   ├── service/OrderService.java
│   ├── dao/OrderDao.java
│   └── model/Order.java
├── product/
│   ├── controller/ProductController.java
│   ├── service/ProductService.java
│   ├── dao/ProductDao.java
│   └── model/Product.java
├── user/
│   ├── controller/UserController.java
│   ├── service/UserService.java
│   ├── dao/UserDao.java
│   └── model/User.java
└── util/
    ├── AppStartupListener.java      # Starts JMS consumers on app boot
    ├── FreeMarkerUtil.java          # Renders .ftl templates
    └── HibernateUtil.java           # Singleton SessionFactory
```

---

## Modules

### 1. User Module (`com.flexishop.user`)

Handles registration, login, session management, and user CRUD.

**Model — `User`**
| Field | Type | DB Column |
|---|---|---|
| id | int | users.id |
| name | String | users.name |
| email | String | users.email (unique) |
| password | String | users.password |
| role | String | users.role (USER / ADMIN / SUPPLIER) |

> `email` column has `unique = true` to prevent duplicate registrations.

**Endpoints**

| Method | URL | Description | Auth Required |
|---|---|---|---|
| GET | `/users/login` | Show login form | No |
| POST | `/users/login` | Authenticate user | No |
| GET | `/users/registerUser` | Show user registration form | No |
| POST | `/users/saveUser` | Save new user (role = USER) | No |
| GET | `/users/registerSupplier` | Show supplier registration form | No |
| POST | `/users/saveSupplier` | Save new supplier (role = SUPPLIER) | No |
| GET | `/users/allUsers` | List all users | Yes (ADMIN) |
| GET | `/users/edit?id=` | Edit user form | Yes |
| GET | `/users/delete?id=` | Delete user | Yes (ADMIN) |
| GET | `/users/logout` | Invalidate session | Yes |

**Login Flow:**
1. User submits email + password
2. `UserService.login()` calls `UserDao.findByEmail()` and compares password
3. On success → stores `User` in `HttpSession` as `loggedUser`
4. Role = `USER` or `SUPPLIER` → redirect to `/products/list`
5. Role = `ADMIN` → redirect to `/users/allUsers`

---

### 2. Product Module (`com.flexishop.product`)

Manages product catalog with role-based visibility, supplier ownership, and approval workflow.

**Model — `Product`**
| Field | Type | DB Column |
|---|---|---|
| id | int | products.id |
| name | String | products.name |
| price | double | products.price |
| description | String | products.description |
| category | String | products.category |
| status | String | products.status (PENDING / APPROVED) |
| supplierId | Integer | products.supplier_id |

> `supplierId` is `Integer` (nullable) to support products added before supplier tracking was introduced.

**Endpoints**

| Method | URL | Description | Auth Required |
|---|---|---|---|
| GET | `/products/list?page=` | Paginated product list (role-filtered view) | Yes |
| GET | `/products/add` | Show product form | Yes (ADMIN / SUPPLIER) |
| POST | `/products/save` | Save product (status + supplierId set by role) | Yes |
| GET | `/products/edit?id=` | Edit product form | Yes |
| GET | `/products/delete?id=` | Delete product | Yes (ADMIN) |
| GET | `/products/search?keyword=` | Search by name | Yes |
| GET | `/products/approve?id=` | Approve a PENDING product | Yes (ADMIN) |

**Role-Based Behavior:**
- `SUPPLIER` → saved with status `PENDING`, `supplierId` set to logged-in user's id
- `ADMIN` → saved with status `APPROVED`, `supplierId` set to logged-in user's id
- `USER` → sees only `APPROVED` products → `product-list-for-users.jsp`
- `SUPPLIER` → sees only their own products (filtered by `supplierId`) → `product-list-supplier.jsp`
- `ADMIN` → sees all products → `product-list.jsp`

**Product Listing Flow:**
```
GET /products/list
  role = ADMIN    → getPaginatedProducts()             → product-list.jsp
  role = SUPPLIER → getProductsBySupplierIdPaginated() → product-list-supplier.jsp
  role = USER     → getApprovedProductsPaginated()     → product-list-for-users.jsp
```

---

### 3. Order Module (`com.flexishop.order`)

Handles order placement and status management via JMS.

**Model — `Order`**
| Field | Type | DB Column |
|---|---|---|
| id | int | orders.id |
| user | User (ManyToOne) | orders.user_id |
| product | Product (ManyToOne) | orders.product_id |
| orderDate | Date | orders.order_date |
| status | String | orders.status |

**Endpoints**

| Method | URL | Description | Auth Required |
|---|---|---|---|
| GET | `/orders/place?productId=` | Place an order (redirect flow) | Yes |
| POST | `/orders/placeAjax` | Place an order (AJAX flow) | Yes |
| GET | `/orders/list` | View orders (own orders for USER/SUPPLIER, all for ADMIN) | Yes |
| GET | `/orders/updateStatus?id=&status=` | Update order status | Yes (ADMIN) |

**Order List View (single JSP — `order-list.jsp`):**
- `ADMIN` → sees all orders + User column + Mark as SHIPPED/DELIVERED action
- `USER` / `SUPPLIER` → sees only their own orders, no action column

---

### 4. Admin Module (`com.flexishop.admin`)

**Endpoints**

| Method | URL | Description |
|---|---|---|
| GET | `/admin/dashboard` | Shows total products, pending products, total orders, total users |

Access is restricted to users with role `ADMIN`. Non-admins are redirected to `/users/login`.

---

### 5. JMS Module (`com.flexishop.jms`)

Asynchronous order processing pipeline using Apache ActiveMQ.

**Queues:**
- `order.queue` — receives new orders
- `notification.queue` — receives orders ready for notification
- `notification.dlq` — dead letter queue after 3 failed retries

**Components:**

| Class | Role |
|---|---|
| `OrderProducer` | Serializes Order to JSON and sends to `order.queue` |
| `OrderConsumer` | Reads `order.queue`, persists order to DB, forwards to `notification.queue` |
| `NotificationConsumer` | Reads `notification.queue`, generates email + XML invoice via FreeMarker |

**Retry Logic (NotificationConsumer):**
- On failure, message is re-queued with `retryCount` property incremented
- After 3 retries, message is moved to `notification.dlq`

---

### 6. Notification Module (`com.flexishop.notification`)

`EmailService.sendEmail(to, content)` — currently simulates email by printing to console.

---

### 7. Config Module (`com.flexishop.config`)

**`AuthInterceptor`** — Spring MVC `HandlerInterceptor` that:
- Checks `loggedUser` in session before every protected request
- Redirects to `/users/login` if session is missing
- Blocks non-ADMIN users from accessing `/users/delete` and `/products/delete`

Interceptor mappings (from `spring-servlet.xml`):
- Applied to: `/users/**`, `/orders/*`
- Excluded: `/users/login`, `/users/register`, `/users/save`

---

### 8. Util Module (`com.flexishop.util`)

| Class | Purpose |
|---|---|
| `HibernateUtil` | Singleton `SessionFactory` initialized from `hibernate.cfg.xml` |
| `FreeMarkerUtil` | Renders `order-confirmation.ftl` (email) and `invoice.ftl` (XML) |
| `AppStartupListener` | `ServletContextListener` — starts `OrderConsumer` and `NotificationConsumer` on app startup |

---

## Application Flow

### User Registration & Login
```
Browser → GET /users/registerUser     → user-register.jsp
Browser → POST /users/saveUser        → UserService.saveUser() → role = USER → DB
Browser → GET /users/registerSupplier → supplier-registration.jsp
Browser → POST /users/saveSupplier    → UserService.saveUser() → role = SUPPLIER → DB

Browser → POST /users/login → UserService.login() → UserDao.findByEmail()
         → session.setAttribute("loggedUser", user)
         → role = USER or SUPPLIER → /products/list
         → role = ADMIN            → /users/allUsers
```

### Product Listing (Role-Based)
```
Browser → GET /products/list
         → ADMIN    → ProductDao.getProductsPaginated()             → product-list.jsp
         → SUPPLIER → ProductDao.getProductsBySupplierIdPaginated() → product-list-supplier.jsp
         → USER     → ProductDao.getApprovedProductsPaginated()     → product-list-for-users.jsp
```

### Product Save (Role-Based)
```
Browser → POST /products/save
         → SUPPLIER → status = PENDING,  supplierId = user.getId()
         → ADMIN    → status = APPROVED, supplierId = user.getId()
         → redirect /products/list
```

### Order Placement (Async via JMS)
```
Browser → POST /orders/placeAjax (AJAX) or GET /orders/place
         → Build Order object (user from session, product from DB)
         → OrderProducer.sendOrder(order)
              → Serialize to JSON
              → Send to ActiveMQ: order.queue
         → return SUCCESS (AJAX) or redirect /orders/list

[Async] OrderConsumer (running since startup)
         → Reads from order.queue
         → Deserialize JSON → Order
         → OrderDao.save(order) → DB
         → Forward JSON to notification.queue

[Async] NotificationConsumer (running since startup)
         → Reads from notification.queue
         → Deserialize JSON → Order
         → FreeMarkerUtil.generateTemplate() → order-confirmation.ftl → email body
         → FreeMarkerUtil.generateXmlTemplate() → invoice.ftl → XML
         → Save XML file: invoice_<timestamp>.xml
         → On error: retry up to 3 times → then → notification.dlq
```

### Order List (Role-Based)
```
Browser → GET /orders/list
         → ADMIN → orderService.getAllOrders()              → order-list.jsp (all orders + actions)
         → USER  → orderService.getOrdersByUserId(userId)  → order-list.jsp (own orders only)
```

### Admin Dashboard
```
Browser → GET /admin/dashboard
         → AuthInterceptor checks role = ADMIN
         → Aggregates: totalProducts, pendingProducts, totalOrders, totalUsers
         → admin-dashboard.jsp
```

---

## Database Schema

```sql
-- users
CREATE TABLE users (
    id       SERIAL PRIMARY KEY,
    name     VARCHAR,
    email    VARCHAR UNIQUE,
    password VARCHAR,
    role     VARCHAR   -- USER | ADMIN | SUPPLIER
);

-- products
CREATE TABLE products (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR,
    price       DOUBLE PRECISION,
    description VARCHAR,
    category    VARCHAR,
    status      VARCHAR,        -- PENDING | APPROVED
    supplier_id INT             -- references users.id (nullable)
);

-- orders
CREATE TABLE orders (
    id         SERIAL PRIMARY KEY,
    user_id    INT REFERENCES users(id),
    product_id INT REFERENCES products(id),
    order_date TIMESTAMP,
    status     VARCHAR          -- PLACED | SHIPPED | DELIVERED
);
```

> Schema is auto-managed by Hibernate (`hbm2ddl.auto=update`).

---

## JSP Views

| JSP | Used By | Description |
|---|---|---|
| `login.jsp` | All | Login form |
| `user-register.jsp` | Public | User registration form |
| `supplier-registration.jsp` | Public | Supplier registration form |
| `product-list.jsp` | ADMIN | All products with approve/delete actions |
| `product-list-supplier.jsp` | SUPPLIER | Supplier's own products with add/edit actions |
| `product-list-for-users.jsp` | USER | Approved products with order button + My Orders link |
| `product-form.jsp` | ADMIN / SUPPLIER | Add / Edit product form |
| `order-list.jsp` | All | Orders — role-based columns (ADMIN sees all + actions) |
| `users-list.jsp` | ADMIN | All users with edit/delete |
| `admin-dashboard.jsp` | ADMIN | Dashboard with stats |

---

## Configuration Files

### `hibernate.cfg.xml`
- Driver: `org.postgresql.Driver`
- URL: `jdbc:postgresql://localhost:5432/flexishop`
- Dialect: `PostgreSQLDialect`
- DDL: `update`
- Mapped entities: `User`, `Order`, `Product`

### `spring-servlet.xml`
- Component scan: `com.flexishop`
- View resolver: `/WEB-INF/views/*.jsp`
- Interceptor: `AuthInterceptor` on `/users/**` and `/orders/*`

---

## FreeMarker Templates

| Template | Location | Purpose |
|---|---|---|
| `order-confirmation.ftl` | `src/main/resources/templates/` | Email body for order confirmation |
| `invoice.ftl` | `src/main/resources/templates/` | XML invoice generated per order |

Variables available in both templates: `userName`, `productName`, `price`, `status`, `orderDate`

---

## Roles Summary

| Role | Can Browse Products | Can Place Orders | Can Add Products | Can Approve Products | Can Manage Users | Admin Dashboard | Sees Own Products Only |
|---|---|---|---|---|---|---|---|
| USER | APPROVED only | Yes | No | No | No | No | N/A |
| SUPPLIER | Own products only | No | Yes (PENDING) | No | No | No | Yes |
| ADMIN | All | Yes | Yes (APPROVED) | Yes | Yes | Yes | No |

---

## Running the Application

**Prerequisites:**
- Java 8+
- Maven
- PostgreSQL running on `localhost:5432` with database `flexishop`
- Apache ActiveMQ running on `localhost:61616`
- WildFly or Tomcat servlet container

**Build & Deploy:**
```bash
mvn clean package
# Deploy untitled1.war to WildFly/Tomcat
```

**Access:**
```
http://localhost:8080/untitled1/
```
