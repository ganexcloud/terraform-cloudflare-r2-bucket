# Contributing

Contributions that improve this Terraform module are welcome. Please keep each
change focused, documented, and validated before opening a pull request.

## Prerequisites

- Terraform 1.3.0 or later. The repository includes `.terraform-version` for
  use with `tfswitch`.
- Docker, used by the `terraform-docs` pre-commit hook.
- Python with `pre-commit` installed. For example: `pipx install pre-commit`.

## Local validation

Before opening a pull request, run:

```shell
tfswitch
pre-commit run --all-files
```

The command formats Terraform, validates the root module, runs TFLint,
checks for credentials, and refreshes the generated Terraform documentation
in `README.md`. Do not manually edit the content between the Terraform Docs
markers in the README.

## Pull requests

- Create a branch from `main` and keep the pull request focused on one change.
- Describe the behavior being changed and include an example when the module
  interface changes.
- Ensure the GitHub Actions validation workflow passes before requesting
  review.
- Use a Conventional Commit-compatible pull request title. Allowed types are
  `feat`, `fix`, `docs`, `ci`, `chore`, `style`, and `revert`. The subject must
  start with a lowercase character, for example: `feat: add bucket lifecycle
  configuration`.

## Releases

Releases are automated by Semantic Release after changes are merged into
`main`. It determines the next semantic version from Conventional Commits,
creates the Git tag and GitHub Release, and updates `CHANGELOG.md`.

- `fix:` produces a patch release.
- `feat:` produces a minor release.
- A commit with `!` in its type/scope or a `BREAKING CHANGE:` footer produces
  a major release.

The release workflow runs when Terraform files or its own release configuration
change. Documentation-only pull requests do not create a release.

The Terraform Registry is connected to this repository once by the module
owner. After the initial registration, Registry versions are indexed from the
Semantic Release Git tags.
