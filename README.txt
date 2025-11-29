MalZer0 - Malware Neutralizer

MalZer0 is a surgical malware neutralization tool designed for immediate, in-place containment and erasure of known or suspected malicious files. It is written entirely in Bash for maximum portability, transparency, and use in hardened or air-gapped environments.

What It Does

Given a specific file path to a malicious script, binary, or payload, MalZer0 will:

1. Prompt the user for an exact file path.
2. Move the file to /tmp for containment.
3. Strip all permissions (chmod 000) to prevent execution.
4. Create a commented-out copy of the file in plain text format
   - Saved in the current working directory as:
     malware-sample-YYYYMMDD-HHMMSS.txt
5. Securely shred the file using:
   shred -v -z -n 3.
6. Perform final deletion using:
   sudo rm [original path].

Everything is handled with clear status output, and all actions are terminal-safe.

Example Use Case

sudo ./malzer0.sh
Enter FULL EXACT PATH to the malicious file: /home/user/Downloads/suspicious.sh

[+] Target file: /home/user/Downloads/suspicious.sh
[*] Moving malware to quarantine: /tmp/suspicious.sh.20251128-235500
[*] Removing all permissions from malware
[*] Creating commented malware sample: ./malware-sample-20251128-235500.txt
[*] Securely shredding the malware...
[*] Removing file with rm for good measure...
[+] Malware successfully neutralized.

Legal Disclaimer

MalZer0 is intended for lawful use by cybersecurity professionals, incident responders, and system administrators for the purpose of malware containment, analysis, and remediation. It must only be used on systems and files you are authorized to interact with.

Use of this script against unauthorized systems, files, or networks may be illegal under applicable laws. The author assumes no liability for misuse or damage.

In no event shall the developer, contributors, or distributors of MalZer0 be held liable for any claim, damages, losses, or other liability — whether in an action of contract, tort, or otherwise — arising from, out of, or in connection with the use or misuse of this software. Use of this tool is entirely at your own risk. You assume full responsibility for any consequences resulting from its use.