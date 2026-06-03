#Importing CSV file for users, looping them, and creating a new user.
function importing{
    $users = Import-Csv -Path  "C:\Users\corne\Downloads\ADSYSproject\Scripts\users.csv"
    foreach ($user in $users) {
        $username = (
            $user.FirstName.Substring(0,1) +
            $user.LastName
        ).ToLower()

        Write-Host "Creating $username"
         $password = ConvertTo-SecureString `
        $user.Password `
        -AsPlainText `
        -Force

    New-LocalUser `
        -Name $username `
        -Password $password
    }

}
importing
