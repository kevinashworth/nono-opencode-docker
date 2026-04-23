# Docker OpenCode nono

This repo builds a Docker image that installs `nono` and `opencode`, then runs `nono` with the built-in `opencode` profile.

## Docker Compose

Build the image:

```sh
docker compose build
```

Run the default container command:

```sh
docker compose run --rm nono-opencode-docker
```

That runs a small entrypoint script which invokes `nono` with the built-in `opencode` profile and the required sandbox grants.

If you want an interactive shell instead of the default command:

```sh
docker compose run --rm --entrypoint bash nono-opencode-docker
```

The repository is mounted into the container at `/work`, so you can also run commands manually from there:

```sh
nono run --allow /work -- opencode
```

This compose setup uses:
- `tty: true`
- `stdin_open: true`

so interactive shells work correctly.
