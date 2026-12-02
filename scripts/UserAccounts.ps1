param([String]$name, [String] $surname, [String]$group_name, [String]$domain_name)

try{
	New-ADUser `
		-Name $name `
		-SamAccountName $name `
		-UserPrincipalName "$name@$domain_name" `
		-Path $path `
		-AccountPassword (Read-Host "Enter your password" -AsSecureString) `
		-Enable $true `
		-ChangePasswordAtLogon $true `
		-ErrorAction Stop
}
catch{
	"Failed $name User creating"
	$_.Exception.Message
}


$check_group=Get-ADGroup -Identity $group_name
if ($check_group.ExitCode -ne 0) {
	throw "Cannot find selected group."
}

try{
	Add-ADGroupMember -Identity $group_name -Members $name -ErrorAction Stop
}
catch{
	"Failed adding user $name to group $group_name"
	$_.Exception.Message
}
