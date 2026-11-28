# Testing from an API spec (OpenAPI / Postman)

Use when the requirements are an OpenAPI/Swagger file, a Postman collection or an endpoint description.

## Reading the spec

For each endpoint note: method + path, required and optional parameters (path, query, body), types and limits (`minLength`, `maximum`, `enum`, `format`), auth, documented responses (codes + body).

Typical gaps to ask about: error codes and error body format, what happens with unknown fields, limits not stated, sorting/pagination defaults, who may access what.

## What to cover per endpoint

- **Success**: correct status code (`200`/`201`/`204`), response body fields and types match the spec.
- **Required fields**: each one missing → `400`/`422` with a clear error.
- **Types and limits**: wrong type, boundary values (`minLength-1`, `maximum+1`), values outside `enum`.
- **Auth**: no token → `401`; another user's resource → `403` or `404`; expired token.
- **Not found**: non-existent ID → `404`.
- **Conflicts**: duplicate create → `409` (if the spec says so).
- **Lists**: empty list, pagination (first/last page, page out of range), filters, sorting.
- **Side effects**: after `POST`/`PUT`/`DELETE`, a `GET` shows the change.

## How it fits the artifacts

**Checklist** — one row per check, method and path in the wording, values in Test data:

| ID | Описание проверки | Тестовые данные | Статус |
|---|---|---|---|
| 1 | `POST /users` с валидными данными возвращает 201 и id пользователя | `{"name":"Anna","email":"anna@test.com"}` | |
| 2 | `POST /users` без email возвращает 400 | `{"name":"Anna"}` | |

**Test case** — Preconditions hold the base URL, auth token or user, request data and the system state the case depends on (never the tool name, never the request itself); Action is "Send `POST /users` with the request body" (no tool clicks like "press Send", no "нужный эндпоинт"); Expected Result gives the status code and key body fields.

Set Type to `API`.
