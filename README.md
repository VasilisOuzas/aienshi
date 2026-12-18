# FastAPI Greeting API

A small Python REST API built with **FastAPI** and **Pydantic**.

The project is intentionally kept simple. Its current purpose is to learn the fundamentals of building an API: defining endpoints, receiving JSON requests, validating input data, and returning JSON responses.

## Current scope

The API currently provides two endpoints:

- `GET /` — a simple health check that confirms the API is running.
- `POST /greet` — accepts a person's name and age, validates the input with a Pydantic model, and returns a greeting.

This is a learning project. It does not currently include a database, authentication, a frontend, Docker deployment, or integration with an AI model.

## Tech stack

- **Python 3.12+**
- **FastAPI** — API framework.
- **Pydantic** — request-data parsing and validation.
- **Uvicorn** — ASGI server used to run the application.
- **Insomnia** — optional API client for manually testing requests.

## Project structure

```text
fastapi-greeting-api/
├── main.py
├── requirements.txt
└── README.md
```

An Insomnia collection can also be imported separately to test the endpoints and validation cases.

## Setup

The following commands are for Ubuntu/Linux.

### 1. Create and enter a virtual environment

```bash
python3 -m venv .venv
source .venv/bin/activate
```

If `venv` is not available, install it first:

```bash
sudo apt update
sudo apt install python3-full python3-venv
```

### 2. Install dependencies

```bash
pip install -r requirements.txt
```

## Run the API

From the project directory, with the virtual environment activated:

```bash
uvicorn main:app --reload
```

The API will be available at:

```text
http://127.0.0.1:8000
```

The `--reload` option restarts the development server when the source code changes. It is intended for local development.

## API endpoints

### `GET /`

Returns a simple message.

**Example response — `200 OK`:**

```json
{
  "message": "Hello World"
}
```

### `POST /greet`

Accepts a JSON request body with these fields:

| Field | Type | Rules |
|---|---|---|
| `name` | `str` | Required |
| `age` | `int` | Required; minimum 0, maximum 120 |

**Example request:**

```json
{
  "name": "Alex",
  "age": 25
}
```

**Example response — `200 OK`:**

```json
{
  "message": "Hello Alex, you are 25 years old!"
}
```

## Input validation

The `Greeting` Pydantic model validates the request body before the endpoint function runs.

Requests with missing required fields or an age outside the allowed range are rejected automatically with **HTTP 422 Unprocessable Entity**.

Examples of invalid input:

- `age` is missing.
- `age` is less than `0`.
- `age` is greater than `120`.
- `age` contains a value that cannot be parsed as an integer.

The response body includes details about the validation error.

## Interactive API documentation

FastAPI generates API documentation automatically.

With the server running, open:

- Swagger UI: [http://127.0.0.1:8000/docs](http://127.0.0.1:8000/docs)
- ReDoc: [http://127.0.0.1:8000/redoc](http://127.0.0.1:8000/redoc)

You can inspect the endpoints and send test requests directly from Swagger UI.

## Testing with Insomnia

You can also test the API using Insomnia.

Set the base URL to:

```text
http://127.0.0.1:8000
```

The collection for this project includes:

- A successful `GET /` request.
- A successful `POST /greet` request.
- Validation tests for a negative age, a missing age, an age above 120, and an invalid age value.

Make sure the FastAPI server is running before sending requests.

## Useful commands

```bash
# Activate the virtual environment
source .venv/bin/activate

# Install project dependencies
pip install -r requirements.txt

# Start the development server
uvicorn main:app --reload

# Stop the server
# Press Ctrl+C in the terminal

# Leave the virtual environment
deactivate
```

## Current learning objectives

- Understand what an HTTP API is.
- Create GET and POST endpoints with FastAPI.
- Receive and return JSON data.
- Define Pydantic models.
- Understand request validation and HTTP 422 responses.
- Test endpoints with Swagger UI and Insomnia.

The scope can grow as these fundamentals become clear, but new features should be added deliberately rather than assumed to be part of the current application.
