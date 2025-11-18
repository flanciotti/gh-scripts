# GitHub Watch/Unwatch Organization Repositories

This repository contains a Bash script to **bulk watch or unwatch all repositories** in a given GitHub organization using the [GitHub CLI](https://cli.github.com/).

---

## 🚀 Features

- Parametrized: pass the organization name, desired action (`watch` or `unwatch`), and optional limit
- Verbose logging: clear output for each repository processed
- Error handling: shows details if an API call fails
- Organization existence check before execution
- Configurable `LIMIT` parameter (default: 1000 repositories)

---

## 📦 Requirements

You need the [GitHub CLI (`gh`)](https://cli.github.com/) installed and authenticated.

## 🔑 Authenticate

After installation, log in to GitHub:

```bash
gh auth login
```

## ⚙️ Usage

Clone this repository and make the script executable:

```bash
git clone https://github.com/your-username/gh-org-watch.git
cd gh-org-watch
chmod +x gh-watch.sh
```

## Run the script with

```bash
./gh-watch.sh ORG_NAME ACTION [LIMIT:1000]
```

- ORG_NAME: the GitHub organization name
- ACTION: either watch or unwatch
- LIMIT: optional, maximum number of repositories to process (default: 1000)

## ⚠️ Notes

- The script does not delete repositories — it only changes your personal watch status.
- You must have permission to access the organization’s repositories.