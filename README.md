# MOC workbench

This is a meta-repository for the Mass Open Cloud that helps set up common tooling and curated set of repositories on which we are currently working. Tool versions are pinned to specific versions so that we're all using the same thing. This repository makes use of:

- [mise] to install a common set of tools
- [mani] to clone a list of repositories

[mise]: https://github.com/jdx/mise
[mani]: https://github.com/alajmo/mani

## Setup

1. Install [mise]. The quickest way to get started is to run:

    ```sh
    curl -fsSL https://mise.run | sh
    ```

    But if that makes you angry, you can grab a recent release of the `mise` binary from the [releases page].

2. Add the following to your `.bashrc` or `.zshrc` (or equivalent):

    ```sh
    . <(mise activate)
    ```

    This installs some hooks into the current shell that allow `mise` to modify
    your `$PATH` when you change into a directory that contains a `mise.toml`
    configuration file. Before continuing to the next step, run the same
    command in you current shell, and then run:

    ```sh
    mise trust
    ```

3. Run:

    ```sh
    mise run setup
    ```

    This will:

    1. Install tools defined in `mise.toml`.
    1. Clone a list of repositories from `mani.yaml` into the current directory.
    2. For each repository:
        - Ensure you have a fork of that repository in your Github account.
        - Configure the upstream repository as the `upstream` remote and your local fork
          as the `origin` remote.
        - Ensure that pre-commit checks are enabled (if any exist)

[releases page]: https://github.com/jdx/mise/releases

## Updating the workbench

To update the workbench, run:

```
mise run update
```

This runs `git pull` to update the repository and then re-runs the setup script to resync tools and repositories.

## Other Useful commands

### List pull requests

List pull requests in one or more repositories. To list pull requests in all repositories:

```sh
mani run list-prs -a
```

To list pull requests in specific repositories:

```sh
mani run list-prs -p moc-github -p moc-keycloak
```

### View a pull request

Open a pull request in your browser.

```sh
mani run view-pr -p oac-apps pr=386
```

### List review requests

List all pull requests on which you have been listed as a reviewer:

```sh
mani run needs-review
```

## Repository maintenance

### Finding tools

You can look up tools for which `mise` has native support with the `mise search` command:

- `mise search` -- show all available tools
- `mise search kube` -- search for tools that contain `kube` in the name

### Installing tools

To install and enable a particular tool:

```sh
mise use --pin <tool>
```

This will install the tool and update `mise.toml`. The `--pin` flag pins the install to whichever version gets installed, ensuring that other developers will end up with the same version when the `mise install` in the future.

Mise has support for a variety of alternative backends:

- `aqua`
- `asdf`
- `cargo`
- `conda`
- `core`
- `dotnet`
- `forgejo`
- `gem`
- `github`
- `gitlab`
- `go`
- `npm`
- `packslip`
- `pypi`
- `spinel`
- `spm`
- `http`
- `s3`
- `vfox`

You can install packages from any of these backends by prefixing the tool name with the backend. For example, to install `xmldiff` from PyPi, you could run:

```sh
mise use --pin pypi:xmldiff
```

### Upgrading tools

To see a list of tools with newer versions available:

```sh
mise outdated --bump
```

To upgrade a particular tool to the latest version:

```sh
mise upgrade --bump <tool>
```
