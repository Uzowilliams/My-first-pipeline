# My First CI/CD Pipeline

A simple web page that is tested and published automatically.

## How it works
1. I push a change to GitHub.
2. GitHub Actions checks that the page has a main heading.
3. If the check passes, the page is published to GitHub Pages.
4. The pipeline builds a Docker image and pushes it to Docker Hub.

## Live page
https://uzowilliams.github.io/My-first-pipeline/

## What I learned
- How to write a GitHub Actions workflow
- How to read logs when a check fails
- Why a failed check should block a release.