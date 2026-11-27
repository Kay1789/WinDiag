#!/usr/bin/env bash
set -e

# Always run from the directory containing this script.
cd "$(dirname "$0")"

echo "===================================="
echo "          WinDiag Launcher"
echo "===================================="

if ! command -v python3 >/dev/null 2>&1; then
    echo "ERROR: Python 3 is not installed."
    echo "Install Python 3 and its venv/pip support, then try again."
    exit 1
fi

if ! command -v swipl >/dev/null 2>&1; then
    echo "ERROR: SWI-Prolog (swipl) was not found."
    echo "Install SWI-Prolog and ensure 'swipl' is available in PATH."
    exit 1
fi

if [ ! -d ".venv" ]; then
    echo "Creating Python virtual environment..."
    python3 -m venv .venv
fi

# Activate the project's isolated Python environment.
source .venv/bin/activate

echo "Installing/checking Python dependencies..."
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

if [ ! -f ".env" ]; then
    echo
    echo "No .env file found."
    cp .env.example .env
    echo "Created .env from .env.example."
    echo "Open .env, add your GEMINI_API_KEY, then run this launcher again."
    exit 1
fi

echo
echo "Starting WinDiag..."
python -m streamlit run app.py
