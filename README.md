# Ansible Controller Workstation Setup

## Completed By

RANSFORD SELORM DZANDU

## Project Objective

This project sets up a consistent Ansible controller workstation for learning and running infrastructure automation. The workstation provides Ansible, code-quality checks, SSH access, Git version control, and a repeatable development workflow so that playbooks can be written and validated before being used to manage other machines.

## Controller Environment

| Component | Details |
| --- | --- |
| Operating system | Ubuntu 24.04.5 LTS (Noble Numbat) |
| Python | 3.12.3 |
| Workstation directory | `~/ansible-onboarding` |
| Environment type | Ubuntu/WSL2 |

The controller is the machine from which Ansible commands and playbooks are run.

## Installed Tools

| Tool |    Verified version |    Purpose |
| --- | --- | --- |
| Ansible Core | 2.21.4 in `.venv` | Runs automation playbooks and manages hosts |
| Ansible Lint | 26.9.0 in `.venv` | Checks Ansible content against linting rules |
| YAML Lint | 1.38.0 in `.venv` | Checks YAML formatting and style |
| Pre-commit | 4.6.2 in `.venv` | Runs automated checks before commits and on demand |
| Git | 2.43.0 | Tracks changes to the project |
| OpenSSH | 9.6p1 | Provides secure remote connections |

These versions were checked from the active workstation environment. The pre-commit hooks use their own isolated environments, so their versions may differ.

## Python Virtual Environment

I use a project-specific `.venv` to keep Python packages for this workstation separate from the operating system's Python packages and from other projects. This helps avoid dependency conflicts and makes the setup easier to reproduce.

To activate the existing virtual environment:

```bash
cd ~/ansible-onboarding
source .venv/bin/activate
```

To create it on a new machine, if it does not already exist:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

The `(.venv)` prefix in the terminal indicates that the environment is active. The Ansible output confirms that the executable and Python module are being loaded from this project's `.venv`.

## VS Code Configuration

Installed extensions: [Ansible, Python, and YAML].

VS Code can be configured to use `~/ansible-onboarding/.venv/bin/python` as the Python interpreter through **Python: Select Interpreter**. This makes Python-related editor features use the same project environment as the terminal. The exact VS Code interpreter selection has not yet been verified in the supplied outputs.

## Ansible Configuration

The `ansible.cfg` file stores project-specific Ansible settings. It allows the workstation to use a consistent configuration when running commands and playbooks. The `ansible --version` output confirms that Ansible reads the configuration at `~/ansible-onboarding/ansible.cfg`.

For this controlled training environment, SSH host-key checking is disabled **only if configured that way in `ansible.cfg`**. This exception should not be copied into production: host-key verification should be enabled for real systems to help protect against connecting to an impersonated host.

## SSH Configuration

**SSH private key location:**  `~/.ssh/id_ed25519`.

The SSH agent keeps unlocked SSH keys available to SSH commands so I do not have to repeatedly enter a key passphrase during a session. The `~/.ssh/known_hosts` file records host keys for machines I have connected to, helping SSH recognize trusted servers and warn about unexpected host-key changes.

I do not include private-key contents in this repository or in the README.

## Git and Pre-commit

Git tracks changes to the workstation configuration and documentation. The `.gitignore` file keeps local-only files such as `.venv/`, Python cache files, and private keys out of normal Git tracking. A `.gitignore` rule does not remove a file that has already been committed, so sensitive files must never be added in the first place.

The configured pre-commit hooks are:

- **yamllint**, from `adrienverge/yamllint` at `v1.35.1`.
- **ansible-lint**, from `ansible/ansible-lint` at `v24.6.1`, with `ansible-core==2.16.3` pinned in the hook's isolated environment.

After `pre-commit install`, the hooks run automatically when a Git commit is attempted. They can also be run manually across all Git-tracked files:

```bash
pre-commit run --all-files
```

Both hooks passed during the final check. The pin to Ansible Core 2.16.3 was added after the hook failed to import an internal Ansible module when its isolated environment had installed Ansible Core 2.21.5. This hook-specific version is separate from Ansible Core 2.21.4 installed in `.venv`.

## Verification Commands

The following commands check the controller environment and its tools:

```bash
cat /etc/os-release
python3 --version
ansible --version
ansible-lint --version
yamllint --version
pre-commit --version
git --version
ssh -V
```

Check the active SSH agent and loaded public-key identities:

```bash
ssh-add -l
```

If no agent is running, start one and add the appropriate existing private key (replace the example path with your actual key path):

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

Verify the project's automated checks:

```bash
pre-commit run --all-files
```

The recorded final pre-commit output showed both `yamllint` and `Ansible-lint` as **Passed**. The SSH agent status and key location still need to be confirmed on the workstation.

## Team-Friendly Feature

The shared `.pre-commit-config.yaml` makes the project more consistent for a team. When team members install the hooks, they can run the same YAML and Ansible checks before committing changes, reducing avoidable formatting and linting problems. The pinned hook dependency also makes that check more predictable.

## Pitfall Avoided

I avoided relying only on system-wide Ansible packages. The active project virtual environment keeps its own Ansible installation, while pre-commit uses a separate isolated environment. I also resolved a real version-compatibility issue by pinning the Ansible Core dependency used by the pre-commit Ansible-lint hook. This prevented the earlier import error and allowed both checks to pass.

## New Machine? Do This

- [ ] Prepare an Ubuntu workstation or Ubuntu environment and install any required system updates and packages.
- [ ] Verify that Python 3, Git, and OpenSSH are available using `python3 --version`, `git --version`, and `ssh -V`.
- [ ] Create the `~/ansible-onboarding` workspace and enter it with `mkdir -p ~/ansible-onboarding && cd ~/ansible-onboarding`.
- [ ] Initialize Git with `git init` (or clone the existing team repository instead).
- [ ] Create `.gitignore` and exclude `.venv/`, Python caches, and sensitive local key files.
- [ ] Create the Python environment with `python3 -m venv .venv` and activate it using `source .venv/bin/activate`.
- [ ] Install Ansible and the validation tools in `.venv` using `python -m pip install ansible-core ansible-lint yamllint pre-commit` (use project-pinned versions when available).
- [ ] Install VS Code and the team's confirmed extensions, then select `.venv/bin/python` as the Python interpreter.
- [ ] Create or restore `ansible.cfg` and review its settings, limiting any disabled host-key checking to the controlled training environment.
- [ ] Prepare an SSH key without overwriting an existing key, start the SSH agent, load the key, and verify `ssh-add -l` and `known_hosts` as appropriate.
- [ ] Create or restore `.pre-commit-config.yaml`, including the compatible Ansible Core hook dependency, then run `pre-commit install`.
- [ ] Run the tool-version commands and `pre-commit run --all-files`, check that both hooks pass, and review the repository with `git status`.

## Final README Review

Before submitting this README, replace all **[Confirm]** and **[Insert]** placeholders with verified workstation details. Check the SSH key path, installed VS Code extensions, and host-key-checking setting without exposing secrets. Then save the file as `README.md` in the project root and review it with:

```bash
cat README.md
git status
pre-commit run --all-files
```

