# AWK Live Recording Tools

Utilities written in **AWK and Bash** for aligning and processing multi‑track live recording sessions.

These tools were created to speed up post‑production workflows when dealing with long recording sessions
where tracks need to be aligned or normalized before editing or mixing.

## Example Usage

```bash
awk -f align_tracks.awk session_times.txt
```

## Example Input (session_times.txt)

Track1 00:00:00
Track2 00:00:02
Track3 00:00:01

## Technologies

AWK  
Bash  
Linux