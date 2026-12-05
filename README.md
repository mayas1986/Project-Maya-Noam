Maya Shapira
Noam Barkai
https://github.com/mayas1986/Project-Maya-Noam

## How to Run the Project

The project has been copied to the course server.
The data collection script (bin/collect.sh) is scheduled
using cron to run automatically every 30 minutes.

Each run downloads a JSON snapshot from the Tel Aviv
Municipality's API and saves it in the raw/ directory.
The files are organized by date and time in UTC.

The first automated collection was successfully
performed on December 5, 2026, at 16:00 UTC.
