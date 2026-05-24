# Employee Management System

JSP + Servlet + MySQL university project.  
**Login:** `admin` / `admin123`

## Local (NetBeans + GlassFish)

1. Run `setup-netbeans-path.bat` as Administrator → open `C:\Projects\EmployeeManagementSystem` in NetBeans  
2. XAMPP **MySQL ON**, import `database/employee_db.sql`  
3. GlassFish Start → **Clean and Build** → `deploy-glassfish.cmd`  
4. Open: http://localhost:8080/EmployeeManagementSystem/employeeList.jsp  

## Online

| Part | Host | Guide |
|------|------|--------|
| Frontend | [Vercel](https://vercel.com) | `DEPLOY_ONLINE.md` |
| Backend + DB | [Render](https://render.com) | `DEPLOY_ONLINE.md` |

**Vercel env:** `BACKEND_URL=https://your-app.onrender.com`  
**Render env:** `DB_URL`, `DB_USER`, `DB_PASSWORD`, `FRONTEND_URL`, `FRONTEND_SUCCESS_URL`

## GitHub push

See `GITHUB_PUSH.md` or run `GITHUB_PUSH.bat` after creating an empty repo on GitHub.
