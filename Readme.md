AD-USER-Provisioning-Simulator
Overview:
This project simulates an Actve directory user provisioning workflow using powerhsell and local windows accounts/groups.

Since full Active directory is not available in this project, this project uses built in windows cmdlets such as:
New-LocalUser
New-LocalGroup
The goal of the project is to demonstrate automation concepts using programming principles commonly used by system administrators, including:
Bulk user creation
CSV data processing
Group assignment
Logging
Error handling
Dry-run/testing modes

This project mirrors how account provisioning would work in an enterprise Active Directory environment.

-------------------------------------------------------
Features
-Import users from a CSV file
-Automatically dgnerate usernames
-Create local user accounts
-Create departmtent-based groups
-Add users to groups
-Prevent duplicate account creation
-Log actions to a file
-Supprt dry-run/testing mode

-------------------------------------------------------
Tech Stack
-Powershell
-Windows Local User/Group Management
-CSV Data import
-Powershell Scripting using VScode

-------------------------------------------------------
Structure
AD-User-Provisioning-Simulator/
│Scripts
|
├── create-users.ps1
├── users.csv
├── log.txt
└── README.md