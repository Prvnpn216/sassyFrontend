#!/bin/bash

# Git User Switcher Script
# Usage: switch-git-user [username]

# Function to display available users
show_available_users() {
    echo "Available Git users:"
    echo "==================="
    echo "  default: Praveen Monotype <praveen.chaurasia@monotype.com>"
    echo "  work: Praveen Monotype <praveen.chaurasia@monotype.com>"
    echo "  personal: Prvnpn216 <prvnpn216@gmail.com>"
    echo ""
    echo "Usage: switch-git-user [username]"
    echo "       switch-git-user --list (to show all users)"
    echo "       switch-git-user --current (to show current user)"
}

# Function to show current Git user
show_current_user() {
    local current_name=$(git config --global user.name 2>/dev/null || echo "Not set")
    local current_email=$(git config --global user.email 2>/dev/null || echo "Not set")
    echo "Current Git user:"
    echo "================="
    echo "Name:  $current_name"
    echo "Email: $current_email"
}

# Function to switch Git user
switch_user() {
    local username=$1
    
    case "$username" in
        "default"|"work")
            git config --global user.name "praveen-monotype"
            git config --global user.email "praveen.chaurasia@monotype.com"
            # Clear cached credentials
            git config --global --unset credential.helper
            echo "✅ Switched to Git user: Praveen Monotype <praveen.chaurasia@monotype.com>"
            echo "🔑 Cleared cached credentials"
            ;;
        "personal")
            git config --global user.name "Prvnpn216"
            git config --global user.email "prvnpn216@gmail.com"
            # Clear cached credentials
            git config --global --unset credential.helper
            echo "✅ Switched to Git user: Prvnpn216 <prvnpn216@gmail.com>"
            echo "🔑 Cleared cached credentials"
            ;;
        *)
            echo "Error: User '$username' not found in configuration."
            echo ""
            show_available_users
            return 1
            ;;
    esac
    
    echo ""
    show_current_user
}

# Main script logic
case "$1" in
    --list|-l)
        show_available_users
        ;;
    --current|-c)
        show_current_user
        ;;
    --help|-h)
        echo "Git User Switcher"
        echo "================="
        echo ""
        show_available_users
        ;;
    "")
        echo "Error: Please specify a username."
        echo ""
        show_available_users
        exit 1
        ;;
    *)
        switch_user "$1"
        ;;
esac
