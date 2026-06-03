# functions.ps1

```powershell
# =========================
# USERNAME GENERATION
# =========================

function Generate-Username {

    param(
        $FirstName,
        $LastName
    )

    return (
        $FirstName.Substring(0,1) +
        $LastName
    ).ToLower()
}


# =========================
# LOGGING
# =========================

function Write-Log {

    param(
        $Message
    )

    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    "$timestamp - $Message" |
        Out-File ".\logs\audit.log" -Append
}


# =========================
# USER TESTING
# =========================

function Test-UserExists {

    param(
        $Username
    )

    return [bool](
        Get-LocalUser \
            -Name $Username \
            -ErrorAction SilentlyContinue
    )
}


# =========================
# GROUP TESTING
# =========================

function Test-GroupExists {

    param(
        $GroupName
    )

    return [bool](
        Get-LocalGroup \
            -Name $GroupName \
            -ErrorAction SilentlyContinue
    )
}


# =========================
# CREATE GROUP
# =========================

function Create-DepartmentGroup {

    param(
        $GroupName
    )

    if (-not (Test-GroupExists $GroupName)) {

        New-LocalGroup -Name $GroupName

        Write-Log "Created group: $GroupName"
    }
}


# =========================
# ADD USER TO GROUP
# =========================

function Add-UserToDepartmentGroup {

    param(
        $Username,
        $Department
    )

    Add-LocalGroupMember \
        -Group $Department \
        -Member $Username

    Write-Log "Added $Username to $Department"
}


# =========================
# CREATE LOCAL USER
# =========================

function Create-CompanyUser {

    param(
        $User
    )

    $username = Generate-Username \
        -FirstName $User.FirstName \
        -LastName $User.LastName

    $password = ConvertTo-SecureString \
        $User.Password \
        -AsPlainText \
        -Force

    if (Test-UserExists $username) {

        Write-Log "User already exists: $username"

        return
    }

    New-LocalUser \
        -Name $username \
        -Password $password \
        -FullName "$($User.FirstName) $($User.LastName)" \
        -Description "$($User.Department) Department"

    Write-Log "Created user: $username"

    Create-DepartmentGroup $User.Department

    Add-UserToDepartmentGroup \
        -Username $username \
        -Department $User.Department
}


# =========================
# REMOVE USER
# =========================

function Remove-CompanyUser {

    param(
        $Username
    )

    if (Test-UserExists $Username) {

        Remove-LocalUser -Name $Username

        Write-Log "Removed user: $Username"
    }
    else {

        Write-Log "User not found: $Username"
    }
}


# =========================
# VALIDATE CSV FILE
# =========================

function Test-UserCsv {

    param(
        $Path
    )

    if (-not (Test-Path $Path)) {

        Write-Log "CSV file not found: $Path"

        return $false
    }

    return $true
}


# =========================
# INITIALIZE PROJECT FOLDERS
# =========================

function Initialize-ProjectFolders {

    if (-not (Test-Path ".\logs")) {

        New-Item \
            -ItemType Directory \
            -Path ".\logs"
    }

    if (-not (Test-Path ".\reports")) {

        New-Item \
            -ItemType Directory \
            -Path ".\reports"
    }
}
```

---

# Example Usage in create-users.ps1

```powershell
. .\functions.ps1

Initialize-ProjectFolders

if (-not (Test-UserCsv ".\users.csv")) {
    exit
}

$users = Import-Csv ".\users.csv"

foreach ($user in $users) {

    Create-CompanyUser $user
}
```
