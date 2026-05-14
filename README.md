# Shortify

Shortify is a secure URL shortener with a Spring Boot backend and a React frontend. The backend handles authentication, URL creation, click tracking, and redirection. The frontend provides the user dashboard and admin views.

## Project Structure

- `shortify/backend` - Spring Boot API and database layer
- `shortify/frontend` - React app built with Vite

## Requirements

- Java 17+
- Maven 3.9+
- Node.js 18+
- MySQL 8+

## Run Locally

### Backend

```powershell
cd shortify/backend
mvn spring-boot:run
```

### Frontend

```powershell
cd shortify/frontend
npm install
npm run dev
```

## Default Access

- Admin email: `admin@shortify.com`
- Admin password: `admin123`

## Notes

- Update database settings in `shortify/backend/src/main/resources/application.properties` if needed.
- The backend serves the short-link redirect endpoint.