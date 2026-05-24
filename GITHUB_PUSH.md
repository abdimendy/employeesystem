# GitHub + Online Deploy

## 1. Create GitHub repository

1. Go to https://github.com/new  
2. Repository name: `EmployeeManagementSystem`  
3. **Public** → **Create repository** (do NOT add README if you already have one locally)

## 2. Push from your PC

Open **Command Prompt** in this folder and run:

```bat
cd /d "C:\Users\Ahmed Kafi\Desktop\New folder\EmployeeManagementSystem"
git init
git add .
git commit -m "Employee Management System - JSP Servlet MySQL"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/EmployeeManagementSystem.git
git push -u origin main
```

Replace `YOUR_USERNAME` with your GitHub username.

If `remote origin already exists`:

```bat
git remote set-url origin https://github.com/YOUR_USERNAME/EmployeeManagementSystem.git
git push -u origin main
```

## 3. Vercel (frontend)

1. https://vercel.com → **Add New** → **Project** → Import your GitHub repo  
2. Root: `EmployeeManagementSystem` (if repo root is parent, select subfolder)  
3. Environment variable: `BACKEND_URL` = your Render URL (step 4)  
4. Deploy → you get `https://xxx.vercel.app`

## 4. Render (backend)

1. https://render.com → **New** → **Web Service** → connect GitHub repo  
2. **Docker** → use `Dockerfile` in repo  
3. Add env vars (see `DEPLOY_ONLINE.md`)  
4. Deploy → URL like `https://ems-backend.onrender.com`  
5. Put that URL in Vercel `BACKEND_URL` and redeploy Vercel

## 5. MySQL cloud

Import `database/employee_db.sql` into Railway / PlanetScale / Aiven MySQL.  
Set `DB_URL`, `DB_USER`, `DB_PASSWORD` on Render.
