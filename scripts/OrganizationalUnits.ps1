param([String]$name, [String]$path)

try{
	New-ADOrganizationalUnit -Name $name -Path $path -ErrorAction Stop
}
catch{
	"Failed $name OU creating"
	$_.Exception.Message
}
