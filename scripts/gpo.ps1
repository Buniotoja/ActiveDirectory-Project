param([String]$path, [String]$name)

try{
	New-GPO -Name $name -ErrorAction Stop
	New-GPLink -Name $name -Target $path -ErrorAction Stop
}
catch{
	"Faild creating Group Policy Object or Link."
	$_.Excepton.Message
}

try{
	Set-GPRegistryValue `
		-Name $name `
		-Key (Read-Host "Registry key") `
		-ValueName (Read-Host "Value Name") `
		-Type (Read-Host "Value type (DWord)") `
		-Value ([int](Read-Host "Value (0 | 1)")) `
		-ErrorAction Stop
}
catch{
	"Failed GPO configuring."
	$_.Exception.Message
}
