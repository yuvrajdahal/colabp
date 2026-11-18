# colabp

Run multiple Google Colab accounts side by side from the terminal.

`colabp` wraps [`google-colab-cli`](https://pypi.org/project/google-colab-cli/) and gives each
Google account its own isolated profile (separate `HOME`, config dir and file keyring), so you can
sign in to several accounts and start sessions on any of them. `colabstatus` shows a GPU and quota
table across all profiles.

## Install

Requires [uv](https://docs.astral.sh/uv/).

```bash
git clone https://github.com/yuvrajdahal/colabp
cd colabp
./install.sh            # installs into ~/.local/bin (PREFIX=... to change)
```

`install.sh` installs `google-colab-cli` (with `keyrings-alt`) through `uv tool` if it is missing.

## Usage

```bash
colabp <profile> <colab args...>

colabp colab1 new --gpu T4     # start a T4 session on profile "colab1" (prompts sign-in first time)
colabp colab2 new              # CPU session on another account
colabp colab1 stop             # stop session
colabstatus                    # status table for every profile
colabstatus colab1 colab2      # only these profiles
```

Profiles live in `~/.colab-profiles/<profile>` (mode 700).

### Fail-fast session creation

Session creation does not retry by default (`COLAB_CLI_ASSIGN_RETRIES=0`), and `colabp` prints a
clear reason when Colab refuses:

- **412**: too many active sessions on that account. Stop one with `colabp <profile> stop`.
- **502/503/504**: no GPU available or quota used up. Try later, another profile, or no `--gpu`.

To get retries back: `COLAB_CLI_ASSIGN_RETRIES=3 colabp colab1 new --gpu T4`.

### Environment

| Variable | Default | Purpose |
| --- | --- | --- |
| `COLAB_BIN` | `colab` on `PATH` | colab CLI binary to run |
| `COLAB_CLI_ASSIGN_RETRIES` | `0` | retries on session assignment |

## Security note

Credentials are stored with `keyrings.alt`'s **plaintext** file keyring inside each profile dir.
Protect `~/.colab-profiles` and do not sync or share it.

## License

MIT
