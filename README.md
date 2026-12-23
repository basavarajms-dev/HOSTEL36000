# HOSTEL 360 — Complete Full-Stack Project

**Database edition: MongoDB**  
**Frontend:** React + Vite + Tailwind CSS  
**Backend:** Python FastAPI  
**Database:** MongoDB (PyMongo)  

This package is the MongoDB version of HOSTEL 360. It does **not** use Django, MySQL, SQL scripts, or Django migrations. The existing MySQL installation on your computer is not used by this package.

## Main features

- Role-based accounts: Warden, Accountant, Maintenance Staff, Student.
- Warden registration creates a hostel and a private invitation code.
- Accountant and Maintenance Staff registrations require a valid hostel invitation code.
- Student registration requires an invitation code and Warden approval before sign-in.
- Warden dashboard displays the hostel invitation code.
- Hostel, building, floor, room-template, room and bed management.
- Bulk room creation with automatic bed creation.
- Student directory and approval.
- Bed allocation by approved student and available bed, restricted to the student's hostel.
- Bed transfers and student check-out.
- Fee payment records.
- Maintenance complaints, assignment and status tracking.
- Student CSV and Excel reports.
- Password hashing, signed access/refresh tokens, and hostel-scoped API access.

## 1. Requirements

- Windows 10/11
- Python 3.11 or newer
- Node.js LTS (npm is included)
- A MongoDB database: either MongoDB Atlas or MongoDB Community Server running locally
- Visual Studio Code (recommended)

## 2. Configure MongoDB (choose ONE option)

### Option A — MongoDB Atlas (recommended if MongoDB is not installed locally)

1. Create/sign in to a MongoDB Atlas account at `https://www.mongodb.com/cloud/atlas`.
2. Create a cluster, then create a database user under **Database Access**.
3. Under **Network Access**, allow your current IP address. For a temporary college demo only, you may use `0.0.0.0/0`; this exposes the database endpoint to all IPs, so use a strong database password and remove that rule after the demo.
4. Open **Connect → Drivers** and copy the MongoDB connection string.
5. Open the project root `.env` file and replace `MONGODB_URI` with the copied string. Replace the username/password placeholders. If your password contains reserved URL characters such as `@`, `#`, `/`, `?` or `:`, URL-encode them first.
6. Keep `MONGODB_DB=hostel360`.

Example format only (not a real connection string):

```env
MONGODB_URI=mongodb+srv://DB_USER:DB_PASSWORD@YOUR_CLUSTER.mongodb.net/?retryWrites=true&w=majority
MONGODB_DB=hostel360
TOKEN_SECRET=replace-with-a-long-random-secret
TOKEN_TTL_MINUTES=720
```

### Option B — Local MongoDB Community Server

1. Install MongoDB Community Server for Windows and select **Install MongoD as a Service** in the installer.
2. Start the Windows service named `MongoDB` from Services, or run PowerShell as Administrator and use `Start-Service MongoDB`.
3. Keep the root `.env` setting as:

```env
MONGODB_URI=mongodb://127.0.0.1:27017
MONGODB_DB=hostel360
TOKEN_SECRET=replace-with-a-long-random-secret
TOKEN_TTL_MINUTES=720
```

MongoDB Compass is optional. The API creates its `hostel360` database and collections automatically when the first data is saved. There is no SQL file to execute.

## 3. First-time setup

> **Important:** This Advanced UI edition uses frontend port **5190** and backend port **8000**. Use the URLs listed in this README.

1. Extract this ZIP to a normal folder, for example `D:\HOSTEL360-MongoDB`.
2. Open the extracted `HOSTEL360-Mini-Project` folder in VS Code.
3. Open Terminal (**Ctrl + `**).
4. Run this once:

```powershell
.\setup-backend-windows.bat
```

The setup creates `.venv`, installs the FastAPI/MongoDB backend packages, creates `.env` files from examples, and installs the React frontend packages. The `START-HOSTEL360.bat` file also detects a first-time setup and invokes this setup automatically if required.

5. Configure the root `.env` file with your MongoDB URI as described above. Do not share or upload `.env`.

## 4. Start the complete website

Double-click `START-HOSTEL360.bat`, or run this from the project root in PowerShell. On the first run, it detects missing dependencies and launches setup automatically:

```powershell
.\START-HOSTEL360.bat
```

Two terminal windows open. Keep both open while using the website.

- Frontend: `http://127.0.0.1:5190`
- API health: `http://127.0.0.1:8000/api/health/`
- Interactive API docs: `http://127.0.0.1:8000/docs`

The health endpoint should return `status: ok`, `database: connected`, and `database_engine: MongoDB`.

## 5. Everyday startup

After first-time setup and MongoDB configuration, start MongoDB (only for the local-server option), then double-click `START-HOSTEL360.bat`. You do not need to activate `.venv` manually.

## 6. First login flow

1. Open `http://127.0.0.1:5190`.
2. Select **Warden → Create an account**.
3. Complete the Warden and hostel details.
4. Sign in using the Warden email and password.
5. The invitation code is shown in the Warden dashboard and Registration Codes module.
6. Share that code with Accountant, Maintenance Staff and Student users.
7. Students remain pending until the Warden approves them in the Students module.
8. Create buildings and floors, generate rooms/beds, then allocate a bed to an approved student.

## 7. Important security notes

- Keep `.env` private. Never commit it to GitHub or send it in a chat.
- Use a unique database password and a long random `TOKEN_SECRET`.
- Remove broad MongoDB Atlas IP access after a temporary demonstration.
- This is a student/minor project starter. Review access rules and deploy behind HTTPS before real-world use.

## Troubleshooting

**`Cannot connect to HOSTEL 360 backend`**  
Run `START-HOSTEL360.bat` and keep the backend window open. Check `http://127.0.0.1:8000/api/health/`.

**Health check says MongoDB unavailable**  
Check the `MONGODB_URI` and `MONGODB_DB` entries in the root `.env`. For a local database, verify the MongoDB Windows service is running. For Atlas, check the database user, password, cluster URI, and Network Access IP rule.

**`ModuleNotFoundError`**  
Run `setup-backend-windows.bat` again.

**Frontend packages missing**  
Open a terminal in `frontend` and run `npm install`.

**Email already registered**  
Use another email or sign in with the existing account. Data is stored in MongoDB, so it persists when the app is closed.

## 8. UI refresh and account session improvements

The current frontend includes a responsive campus-photo sign-in/register experience, role selection cards, animated glass-style panels, an image-led dashboard welcome banner, hover/motion feedback, and responsive layouts. Campus photos are loaded from Unsplash, so an internet connection is required to display those images; the app itself runs locally without those photos.

All signed-in roles (Warden, Accountant, Maintenance Staff and Student) have a **Sign out** button in the top bar and sidebar. Sign out clears the local access token, refresh token and user profile. If an access token expires and refresh cannot restore the session, the app clears the local session and returns to sign-in.

The login request now sends the selected role to the API. The API checks that the account role matches the selected role before issuing tokens. Student accounts remain unable to sign in until the Warden approves them.
### Local frontend port / CORS troubleshooting

The frontend is pinned to `http://127.0.0.1:5190` (`strictPort: true`) and the backend CORS policy allows this local origin. If port 5190 is already in use, stop the older frontend process before starting this project. Do not open the old ports 5173, 5174, or 5176. Keep both the API and frontend terminal windows open.
