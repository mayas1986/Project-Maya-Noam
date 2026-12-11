# Pair Work Log
**Project:** Predicting Ahuzot HaHof Parking Availability in Tel Aviv

**Team Members:**
- Maya Shapira
- Noam Barkai

## Week 3 – Project Setup and Source Proposals

**Maya:**
- Created the shared GitHub repository.
- Created the initial README.md with team members' names and the repository link

**Maya and Noam (joint work):**
- Researched and prepared two data source proposals.
- Created SOURCE.md with the proposals.

## Week 5 – Initial Data Collection and Schema Definition

**Maya:**
- Collected the first parking data snapshot on November 16, 2026.
- Prepared the initial dataset schema and drafted the updated SOURCE.md.

**Noam:**
- Collected three additional parking data snapshots on November 17, 18, and 19, 2026.
- Reviewed and updated SOURCE.md.

**AI Assistance:**
- Used AI to review the SOURCE.md.

## Week 6 - Automated Data Collection

**Noam:**
- Implemented and tested the collect.sh script for automated data collection.

**Maya:**
- Tested the script written by Noam and uploaded it to our shared GitHub repository.
- Verified that the collected data matches the schema defined in SOURCE.md.

**AI Assistance:**
- Noam used ChatGPT to review the script and identify potential errors.
- Maya used ChatGPT to verify that the collected data matches SOURCE.md.

## Week 7 - Course Server and Scheduled Data Collection

**Maya:**
- Transferred the project to the course server using rsync.
- Configured automatic data collection every 30 minutes using cron.
- Verified the scheduled execution times and frequency.
- Updated SOURCE.md and README.md.

**Noam:**
- Verified that the automatically collected data matches the schema defined in SOURCE.md.

**AI Assistance:**
- Maya used ChatGPT for cron configuration and reviewing SOURCE.md and README.md.

## Week 8 - Improving Data Collection Reliability

**Maya:**
- Updated the collect.sh script to improve the reliability of automated data collection.
- Modified the script to include retry attempts, a timeout, and a User-Agent.
- Added conditions to ensure that only valid and complete data files are saved.
- Implemented temporary file handling, error handling, and protection against overwriting existing raw data.
- Updated the data collection script on the course server.
**Noam:**
- Reviewed the updated collect.sh script and verified its syntax.
- Tested successful data collection and verified the collected data.
- Created a separate testing environment and simulated a connection failure to test the script's error handling.
- Verified that failed downloads returned the appropriate exit status without creating invalid raw data files or leaving temporary files behind.

**AI Assistance:**
- Maya used ChatGPT to review Bash syntax, clarify conditional statement syntax, and consult on suitable retry and delay values.
- Noam used ChatGPT for technical guidance on setting up an isolated test environment and testing download failure handling.
