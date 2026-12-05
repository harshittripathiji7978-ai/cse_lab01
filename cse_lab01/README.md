# CSE103 Lab 1 — Computer System Exploration & Binary Representation

**Harshit Tripathi · K.R. Mangalam University**

This repository contains the Lab 1 Python converter, Windows observation helpers, analysis notes, algorithms, flowcharts, and a compilation-versus-interpretation comparison.

## Repository map

- `src/binary_converter.py` — decimal/binary converter for Subproblem 1.2
- `scripts/` — optional read-only Windows collection helpers for Subproblems 1.1 and 1.3
- `answers/` — writeups and observation sheets for Subproblems 1.1–1.6
- `examples/` — tiny C and Python programs for Subproblem 1.6

## Important before submission

Hardware, running processes, storage usage, and file sizes depend on the computer and the time of observation. The scripts collect information from the computer where they are run. Fill the marked observation fields from your own run; do not copy another computer's values. The process guide does not terminate any process.

The Lab 1 answer PDF supplied with the request is a one-page index. It lists Subproblem 1.1's `bar pendulum (2).pdf`, includes the Subproblem 1.2 code, and marks Subproblems 1.3–1.6 as having no file uploaded. This repo supplies the missing project materials, but the hardware observation sheet still needs your actual system readings.

## Run the converter

From a terminal with Python 3 installed:

```text
python src/binary_converter.py D2B 42
```

For binary to decimal:

```text
python src/binary_converter.py B2D 101010
```

The program also accepts the two values on standard input, matching the lab coding platform:

```text
D2B 42
```

## Optional Windows observations

Open PowerShell in the repository directory and run:

```powershell
.\scripts\capture_system_info.ps1
.\scripts\capture_process_snapshot.ps1
```

If Windows blocks a local script, you can run it for the current PowerShell process with `powershell -ExecutionPolicy Bypass -File .\scripts\capture_system_info.ps1`. Review the generated output and transcribe only the values requested in `answers/`.

## GitHub

Create a public repository named `cse103-lab1-computer-systems`, then upload the contents of this folder to its root. Add your actual observation records before submission. Never commit passwords, access tokens, or unrelated personal files.
