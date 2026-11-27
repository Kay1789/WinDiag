# WinDiag

A Windows troubleshooting expert system using Gemini for structured symptom extraction, Python/Pydantic for validation and confirmation, and SWI-Prolog for rule-based diagnosis.

## Requirements

- Python 3.11 or newer
- SWI-Prolog installed and available as `swipl` on PATH
- A Gemini API key

## First-time setup

1. Install Python.
2. Install SWI-Prolog:
   - Windows: install SWI-Prolog using its official Windows installer, and ensure its `bin` directory is on PATH.
   - Fedora: `sudo dnf install pl`
   - Other Linux distributions: install the SWI-Prolog package provided by that distribution.
3. Copy `.env.example` to `.env`.
4. Open `.env` and replace the placeholder with your Gemini API key:

   ```env
   GEMINI_API_KEY=your_actual_api_key
   ```

   Keep `.env private. Do not upload it or commit it to Git.

## Run on Linux

From the project directory:

```bash
chmod +x run_linux.sh
./run_linux.sh
```

The script creates `.venv`, installs the Python requirements, checks for SWI-Prolog, and starts Streamlit.

## Run on Windows

Double-click `run_windows.bat`.

The script creates `.venv`, installs the Python requirements, checks for SWI-Prolog, and starts Streamlit.

## Open on another device

When Streamlit is running, it prints a local URL and a network URL.

- Open the local URL on the computer running WinDiag.
- To test from a phone on the same Wi-Fi network, open the displayed network URL.
- The computer running WinDiag must remain powered on and connected.
- For access from outside your local network, WinDiag needs to be deployed to a publicly reachable hosting service. That hosted deployment is a separate step and is not included in these local launcher scripts.

## Project files

- `app.py` — Streamlit user interface
- `diagnostic_service.py` — manages the diagnostic workflow
- `llm_extractor.py` — Gemini structured extraction, Pydantic models and validation
- `pyton_prolog_connection.py` — Python/Prolog communication
- `engine.pl` — Prolog inference engine
- `winDiag_knowledge_base.pl` — Prolog knowledge base

## Notes

- The Prolog knowledge base and inference engine are kept as separate files.
- `requirements_before_cleanup.txt` is retained as the previous environment snapshot; it is not needed to run the application.
- The launchers install Python packages only. SWI-Prolog is a separate system dependency.
