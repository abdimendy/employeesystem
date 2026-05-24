# Deploy Online — Vercel (frontend) + Backend (Java/MySQL)

Your app is **JSP + Servlet + MySQL**. Vercel hosts **only the frontend** (HTML/JS/CSS).  
The **backend must run on a Java server** (Render, Railway, VPS, etc.).

---

## Architecture

```
User browser
    → https://your-app.vercel.app          (frontend index.html)
    → Vercel rewrites proxy API calls to
    → https://ems-backend.onrender.com/EmployeeManagementSystem/...
    → MySQL (cloud database)
```

**Public link (like employeeList.jsp):**

- Vercel: `https://your-app.vercel.app/` (SPA — same features after login)
- Backend JSP directly: `https://ems-backend.onrender.com/EmployeeManagementSystem/employeeList.jsp`

---

## Part 1 — Cloud MySQL (required)

Use one of:

- [Railway](https://railway.app) MySQL
- [PlanetScale](https://planetscale.com) (free tier)
- [Aiven](https://aiven.io) MySQL free trial
- [db4free.net](https://www.db4free.net)

1. Create database `employee_db`
2. Import `database/employee_db.sql` (phpMyAdmin or MySQL client)
3. Note: host, port, user, password

**JDBC URL example:**

```
jdbc:mysql://HOST:3306/employee_db?useSSL=true&allowPublicKeyRetrieval=true&serverTimezone=UTC
```

---

## Part 2 — Backend on Render (free)

1. Push project to **GitHub**
2. [render.com](https://render.com) → **New** → **Web Service** → connect repo
3. **Runtime:** Docker
4. **Environment variables:**

| Key | Example |
|-----|---------|
| `DB_URL` | `jdbc:mysql://...` |
| `DB_USER` | `root` |
| `DB_PASSWORD` | `yourpassword` |
| `FRONTEND_URL` | `https://your-app.vercel.app` |
| `FRONTEND_SUCCESS_URL` | `https://your-app.vercel.app/` |

5. Deploy → copy URL, e.g. `https://ems-backend.onrender.com`

Test:

```
https://ems-backend.onrender.com/EmployeeManagementSystem/index.jsp
```

Login: `admin` / `admin123`

---

## Part 3 — Frontend on Vercel

1. [vercel.com](https://vercel.com) → **Add New Project** → import GitHub repo
2. **Root Directory:** `EmployeeManagementSystem` (folder with `package.json`)
3. **Environment Variables:**

| Name | Value |
|------|--------|
| `BACKEND_URL` | `https://ems-backend.onrender.com` (no trailing slash) |

4. **Build Command:** `npm run build` (default from `package.json`)
5. **Output Directory:** `vercel-dist` (auto-set by generated `vercel.json`)
6. Deploy

**Your live app:** `https://your-project.vercel.app`

Vercel proxies `/LoginServlet`, `/employeeList.jsp`, etc. to Render — cookies work on the same domain.

---

## Part 4 — NetBeans (local) still works

Local GlassFish unchanged:

```
http://localhost:8080/EmployeeManagementSystem/employeeList.jsp
```

Do **not** set `FRONTEND_SUCCESS_URL` locally unless testing Vercel flow.

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| Vercel page loads, login fails | Set `BACKEND_URL` in Vercel; redeploy both |
| 502 on login | Render backend sleeping (free tier) — wait 30s, retry |
| Database error | Check `DB_URL`, import SQL, allow remote MySQL |
| CORS errors | Prefer Vercel **rewrites** (default build). Or set `FRONTEND_URL` on Render |
| `YOUR-BACKEND` in logs | Set real `BACKEND_URL` in Vercel env |

---

## Quick commands

```bash
# Build WAR locally
mvn clean package -Dskip.glassfish.deploy=true

# Generate Vercel folder
set BACKEND_URL=https://ems-backend.onrender.com
npm run build
```

---

## Important

- **localhost:8080** only works on your PC — not on the internet.
- **Vercel cannot run** `.jsp` or `LoginServlet` — only the Java server can.
- Free Render spins down after inactivity; first request may be slow.
