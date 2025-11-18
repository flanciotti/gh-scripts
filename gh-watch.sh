#!/bin/sh

# Usage:
#   ./gh-watch.sh ORG_NAME ACTION [LIMIT]

ORG_NAME="$1"
ACTION="$2"
LIMIT="${3:-1000}"   # Default limit is 1000 if not provided

if [ -z "$ORG_NAME" ] || [ -z "$ACTION" ]; then
    echo "❌ Usage: $0 ORG_NAME [watch|unwatch] [LIMIT:1000]"
    exit 1
fi

case "$ACTION" in
    watch|unwatch)
        ;;
    *)
        echo "❌ Invalid action: $ACTION"
        echo "   Must be either 'watch' or 'unwatch'"
        exit 1
        ;;
esac

# Validate LIMIT is a positive integer
case "$LIMIT" in
    ''|*[!0-9]*)
        echo "❌ Invalid limit: $LIMIT"
        echo "   Limit must be a positive integer"
        exit 1
        ;;
esac

if [ "$LIMIT" -le 0 ]; then
    echo "❌ Invalid limit: $LIMIT"
    echo "   Limit must be greater than 0"
    exit 1
fi

echo "🔎 Checking if organization '$ORG_NAME' exists..."
org_check=$(gh api "orgs/$ORG_NAME" 2>&1)
status=$?

if [ "$status" -ne 0 ]; then
    echo "❌ Organization '$ORG_NAME' not found or you lack access."
    echo "   Error details: $org_check"
    exit 1
fi

echo "✅ Organization '$ORG_NAME' exists. Proceeding with action: $ACTION"
echo "---------------------------------------------"

echo "🔎 Fetching up to $LIMIT repositories for organization: $ORG_NAME ..."
gh repo list "$ORG_NAME" --limit "$LIMIT" | while read -r full_name _; do
    echo "➡️ Processing repository: $full_name"

    if [ "$ACTION" = "unwatch" ]; then
        response=$(gh api -X DELETE "repos/$full_name/subscription" 2>&1)
        status=$?
        if [ "$status" -eq 0 ]; then
            echo "✅ Unwatched: $full_name"
        else
            echo "❌ Failed to unwatch: $full_name"
            echo "   Error details: $response"
        fi
    else
        response=$(gh api -X PUT "repos/$full_name/subscription" -f subscribed=true 2>&1)
        status=$?
        if [ "$status" -eq 0 ]; then
            echo "✅ Watching: $full_name"
        else
            echo "❌ Failed to watch: $full_name"
            echo "   Error details: $response"
        fi
    fi

    echo "---------------------------------------------"
done

echo "🎉 Finished processing up to $LIMIT repositories for $ORG_NAME with action: $ACTION"