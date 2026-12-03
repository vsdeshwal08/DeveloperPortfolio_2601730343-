"""Fetch and summarize GitHub profile and JSONPlaceholder posts."""

import json
import urllib.request


def fetch_json(url: str) -> dict | list:
    """Fetch JSON data from a URL using standard library urllib."""
    req = urllib.request.Request(url, headers={"User-Agent": "DeveloperPortfolio-Script"})
    with urllib.request.urlopen(req, timeout=10) as response:
        return json.loads(response.read().decode("utf-8"))


def main() -> None:
    profile = fetch_json("https://api.github.com/users/vsdeshwal08")
    summary = {
        "name": profile.get("name"),
        "repos": profile.get("public_repos"),
        "followers": profile.get("followers"),
        "joined": profile.get("created_at"),
    }
    print("GitHub Profile Summary:", json.dumps(summary, indent=2))

    posts = fetch_json("https://jsonplaceholder.typicode.com/posts")
    print(f"Total JSONPlaceholder posts fetched: {len(posts)}")


if __name__ == "__main__":
    main()
