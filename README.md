# Browser History Analysis (Chrome, Edge, Firefox)

This repository contains two PowerShell scripts to quickly analyze browser history on Windows:

1. **Chrome & Edge Script** – Reads the most visited sites from the Chrome/Edge history database.
2. **Firefox Script** – Reads the most visited sites from the Firefox `places.sqlite` database.

## Browser History File Paths

Replace `<YourUsername>` with your actual Windows username and `<Profile>` with your Firefox profile folder:

- **Chrome:** `C:\Users\<YourUsername>\AppData\Local\Google\Chrome\User Data\Default\History`
- **Edge:** `C:\Users\<YourUsername>\AppData\Local\Microsoft\Edge\User Data\Default\History`
- **Firefox:** `C:\Users\<YourUsername>\AppData\Roaming\Mozilla\Firefox\Profiles\<Profile>\places.sqlite`

> ⚠️ **Ethical Notice:**  
> These scripts should only be used to analyze your own browsing history.  
> Do not attempt to access other users' browsing data without explicit permission.

## Usage

1. Close the browser before running the scripts or copy the database file to a temporary folder to avoid file locks.
2. Run the appropriate PowerShell script.
3. The scripts will output the most visited sites and their visit counts.

## Hashtags / Tags

#ITSupport #PowerShell #SQLite #Troubleshooting