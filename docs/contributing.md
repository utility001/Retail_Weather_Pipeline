# Adding or updating a dependency

Use `uv` to manage dependencies

```bash
uv add <package-name>          # Runtime dependency
uv add --dev <packag-namee>    # dev-only dependency
```

Note: Always commit the updated `uv.lock` along with `pyproject.toml`. Changing one without the other breaks reproducibility.

# Branching

Branch names must follow this format - `<type>/<ticket-id>-<short-description>`

The `<type>` must be one of the following
| Prefix | When to use |
|---|---|
| `feature/` | New functionality |
| `fix/` | Bug fix |
| `refactor/` | Code improvement that does not impact behavior |
| `chore/` | Maintainance tasks e.g Dependencies, Config, CI |
| `hotfix/` | Urgent fix in prod |
| `docs/` | Documentation changes |

Note: 
+ Branch naming pattern is enforced using a `pre-push` hook
+ `<ticket-id>` is optional - It is used to tag the issue you are working on (f you are working on one)

# Commits

This repo uses the [conventional commits](https://www.conventionalcommits.org) standard and commit messags are enforced via `commitizen`.

Instead of:

```bash
git commit
```

use:

```bash
uv run cz commit
```

This command will walk you through a commitizen compliant message. 
Precommit also validates commit messages against the convention. A non-conforming commit will be rejected at commit time.

# Pull requests

A pull request template is automatically applied when you open a PR.  
Complete every section before submitting the PR.  
Incomplete PR descriptions tend to slow down reviews


# Merge Strategy and Branch Protection

- All changes to `main` must be made through a pull request.
- Direct pushes to `main` are disabled.
- Squash merging is preferred. Think about this before creating branches. Focus no a single change or feature to avoid creating excessively large pull request
- Branches must be up to date with `main` before they can be merged.