#!/bin/sh
# Installs the Python packages qdf_export.py needs.
echo "Installing required Python packages (pycryptodome, olefile)..."
DIR="$(cd "$(dirname "$0")" && pwd)"
python3 -m pip install -r "$DIR/requirements.txt"
echo ""
echo "Done. You can now run qdf_export.py."
