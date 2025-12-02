# SIAKAD API Documentation - PUBLIC & AUTH

**Base URL**: `http://localhost:8080/api/v1`

---

## 1. Authentication

### Login
**POST** `/auth/login`
**Body:**
```json
{
  "username": "string (required, min:5, max:50)",
  "password": "string (required)"
}
```
**Response:**
```json
{
  "code": 200,
  "message": "Login successful",
  "data": {
    "token": "string (JWT)",
    "refresh_token": "string",
    "user_id": 1,
    "role": "string (admin|dosen|mahasiswa)",
    "nama_lengkap": "string",
    "email": "string",
    "expires_in": 3600
  }
}
```

### Register Mahasiswa
**POST** `/auth/register/mahasiswa`
**Body:**
```json
{
  "mahasiswa_id": 1,
  "username": "string (required, min:5, max:50)",
  "password": "string (required, min:12, max:128)"
}
```
**Response:** `200 OK`

### Register Dosen
**POST** `/auth/register/dosen`
**Body:**
```json
{
  "dosen_id": 1,
  "username": "string (required, min:5, max:50)",
  "password": "string (required, min:12, max:128)"
}
```
**Response:** `200 OK`

### Change Password
*Requires Authentication*
**PUT** `/auth/change-password`
**Body:**
```json
{
  "old_password": "string (required)",
  "new_password": "string (required, min:12, max:128)"
}
```
**Response:** `200 OK`

---

## 2. Public Information

### Berita

#### Get All Berita
**GET** `/berita`
**Response:** `200 OK` (List of published news)

#### Get Berita By ID
**GET** `/berita/:id`
**Response:** `200 OK`

---

## 3. Debug (Development Only)

### DB Stats
**GET** `/debug/db-stats`
**Response:** `200 OK`
