param([String]$name, [String]$path)

try{
	New-ADGroup `
			-Name $name `
			-SamAccountName $name `
			-GroupCategory Security `
			-GroupScope Global `
			-Path $path `
			-ErrorAction Stop;
}
catch{
	"Failed $name Group creating"
	$_.Exception.Message
}
