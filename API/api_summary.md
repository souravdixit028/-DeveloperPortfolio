# API Interaction Summary

## 1. What is a REST API?

A REST API allows different software applications to communicate with each other through HTTP requests. It is commonly used to exchange information in JSON format.

## 2. HTTP Status Codes

- **200 OK:** Indicates that the request was successful.
- **404 Not Found:** Indicates that the requested resource does not exist.

## 3. jq Filter Explanation

Filter used:

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
```

Explanation:

- `name:.name` extracts the user's name.
- `repos:.public_repos` extracts public repository count.
- `followers:.followers` extracts follower count.
- `joined:.created_at` extracts account creation date.

The jq tool is used to extract and format information from JSON files.
