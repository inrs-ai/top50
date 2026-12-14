#!/bin/sh
set -eu

python --version
git --version
python -m pip install --no-cache-dir yfinance pandas requests markdown
python main.py
