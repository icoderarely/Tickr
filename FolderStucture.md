# Go API Project Structure

This repository uses a clean and simple structure for organizing a Go API project.

## Project Folders

- **`cmd/api`**
  Application entry point. Contains `main.go` and server startup code.

- **`internal/config`**
  Configuration logic such as environment variables, app settings, and config loading.

- **`internal/database`**
  Database connection setup, initialization, and helper functions.

- **`internal/handlers`**
  HTTP handlers for processing requests and returning responses.

- **`internal/middleware`**
  Middleware for logging, authentication, CORS, error recovery, and similar concerns.

- **`internal/models`**
  Structs and models used across the application, including request, response, and database models.

- **`internal/repository`**
  Data access layer responsible for interacting with the database.

- **`migrations`**
  Database migration files used to create and update the schema.

## Why this structure?

This layout keeps responsibilities separated and makes the codebase easier to maintain, test, and scale as the project grows.
