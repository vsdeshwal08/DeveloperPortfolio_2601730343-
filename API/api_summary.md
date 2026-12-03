# REST API Interaction Summary

## What is a REST API?

A **REST API** (Representational State Transfer Application Programming Interface) is a standardized way for software applications to communicate over HTTP using predictable URLs (endpoints) and standard methods such as `GET`, `POST`, `PUT`, and `DELETE`. Instead of returning a visual web page, a REST API typically returns structured data—most commonly in JSON format—so that scripts, mobile apps, or other services can read and process it programmatically.

---

## HTTP Status Codes Observed

- **`200 OK`**: The request succeeded, and the server returned the requested resource in the response body (for example, the GitHub user profile JSON or the 100 posts array from JSONPlaceholder).
- **`404 Not Found`**: The server could not find the requested resource at the given URL (for example, querying a non-existent GitHub username or mistyped endpoint path).

---

## `jq` Filters Used

### 1. Extracting Specific GitHub Profile Fields

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- `{ ... }`: Constructs a new JSON object containing only the selected keys.
- `name:.name`: Maps the `.name` field from the input JSON to the `name` key in the output (`"Visvender singh Deshwal"`).
- `repos:.public_repos`: Renames `.public_repos` to `repos` (`3`).
- `followers:.followers`: Extracts `.followers` as `followers` (`0`).
- `joined:.created_at`: Renames `.created_at` to `joined` (`"2026-09-08T01:40:26Z"`).

### 2. Counting Items in a JSON Array

```bash
cat API/sample_posts.json | jq length
```

- `length`: A built-in `jq` function that returns the number of elements in the top-level JSON array (`100` posts).
