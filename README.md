# QDF Export / Convert

Export and convert the transactions from a **Quicken `.QDF` data file** into **QIF**, **OFX**, and **CSV**,
without needing Quicken installed. Works on Windows, macOS, and Linux.

It reads the Quicken file directly (decrypting it, including password-protected files), then writes a
folder of exportable files:

- `all_accounts.qif` — one combined QIF with every account
- `all_accounts.csv` — one combined CSV (spreadsheet) with every account
- `<account>.qif` — one QIF file per account
- `<account>.ofx` — one OFX file per account
- `<account>.csv` — one CSV (spreadsheet) file per account

You can import these into GnuCash, Moneydance, Microsoft Money, newer Quicken, Excel or any spreadsheet, or
anything else that reads QIF/OFX.

> This is an independent, unofficial tool. It is not affiliated with or endorsed by Quicken Inc.
> Quicken is a trademark of its owner. It only **reads** your file; it never changes it.

---

## How to use

### 1. Download this tool

1. Go to the **Releases** page of this project:
   **https://github.com/barberd/qdf-export/releases**
2. Under the latest release, click **`qdf_export.py`** to download it (or download the `.zip`,
   then unzip it).
3. Save it somewhere easy to find, like your **Desktop** or **Downloads** folder.

That single `qdf_export.py` file is the whole tool — you don't need anything else from the website.

### 2. Install Python

If you don't already have Python 3, install it from the official site: **https://www.python.org/downloads/**

**Windows**
1. Go to https://www.python.org/downloads/ and click **Download Python** (3.x).
2. Run the installer. **On the first screen, check the box "Add python.exe to PATH"**, then click
   **Install Now**.
3. Finish the installer.

**macOS**
1. Go to https://www.python.org/downloads/ and download the macOS installer.
2. Open the downloaded `.pkg` and follow the prompts.
3. (Python is now available in the Terminal app as `python3`.)

### 3. Install the two packages this tool needs

Open a terminal and run:

**Windows** (Command Prompt or PowerShell):
```
pip install pycryptodome olefile
```

**macOS** (Terminal):
```
pip3 install pycryptodome olefile
```

### 4. Run it

Put `qdf_export.py` somewhere handy, then give it your Quicken file:

**Windows** (Command Prompt / PowerShell):
```
python qdf_export.py "C:\path\to\My Quicken Data.QDF"
```

**macOS / Linux** (Terminal):
```
python3 qdf_export.py "/path/to/My Quicken Data.QDF"
```

If the file is password-protected, you'll be asked for the password.

The exported files are written into a new folder named after your file (for example
`My Quicken Data_export`) right next to the original.

### Can a Windows user just drag their .QDF onto the script?

**Yes** — if Python was installed from python.org with the default options (which associates `.py`
files with the Python launcher). Just drag your `.QDF` file and drop it on top of `qdf_export.py` in
Explorer. A window will open, run the export, and (for password-protected files) prompt you for the
password.

If drag-and-drop does nothing, use the command-line method in step 4 instead — it always works.

---

## What gets exported

For each transaction: date, amount, payee, memo, check number, cleared status, and category (or the
other account, for transfers). Split transactions are exported with their individual lines.

OFX files include a transaction ID (`FITID`) for each entry — the bank's own ID when the transaction
was originally downloaded from a bank, otherwise a stable ID derived from the Quicken record — so
re-importing into another program can avoid creating duplicates.

### Investment accounts: use the QIF file

Investment/brokerage accounts (stocks, funds, etc.) are exported to **QIF only** — there is no `.ofx`
file for them. OFX requires a registered security identifier (a CUSIP) for every security, and
Quicken's data file does not store one (it keeps only the security's name and ticker). Because that
identifier cannot be produced, a valid investment OFX file cannot be created. The QIF export
identifies securities by name and includes the action, quantity, price, and amount, so **use the
`.qif` file for investment accounts.** (Bank, cash, credit-card, asset, and liability accounts get
both `.qif` and `.ofx`.)

## Supported files

Quicken for Windows `.QDF` files in the current (v6) format, as used by Quicken 2010 through the
Quicken Classic versions current at the time of publication. Both password-protected and
non-password files are supported.

## Troubleshooting

- **"Missing required package 'pycryptodome' / 'olefile'"** — run the `pip install` command in step 3.
- **"This does not look like a Quicken v6 QDF file"** — the file may be a much older Quicken format,
  or not a `.QDF` at all.
- **Wrong password** — you get three tries; the password is the one you set in Quicken under
  *File → Set Password for this data file*.
- **0 transactions exported** — the file genuinely has no register transactions (for example a
  brand-new or template file).

## License

GPLv3 — see the [LICENSE](LICENSE) file. You are free to use, modify, and share this tool; if you
distribute a modified version, it must also be under the GPL and include its source.
