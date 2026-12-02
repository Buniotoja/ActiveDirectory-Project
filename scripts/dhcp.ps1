#Install and run DHCP Server as service

Install-WindowsFeature -Name DHCP -IncludeManagementTools
if((Get-WindowsFeature -Name DHCP).Installed -eq 'False') {
	throw "Failed: DHCP Server is not  installed"
}

if((Get-Service DHCPServer).Status -eq "Stopped") {
	Start-Service DHCPServer
}
else {
	Write-Host "DHCP Server is running"
}

# Create DHCP Users and Administrators groups

netsh dhcp add securitygroups
Restart-Service DHCPServer

param([String]$serverAddress, [String]$scopeId, [String]$domainName)

Add-DhcpServerInDC -DnsName (Get-ADDomainController).HostName -IPAddress $serverAddress

# Define clients addressess scope
try{
	Add-DhcpServerv4Scope `
		-Name "ADproject Network" `
		-StartRange (Read-Host "Start Address") `
		-EndRange (Read-Host "End Address") `
		-SubnetMask (Read-Host "Subnet Mask") `
		-State Active `
		-ErrorAction Stop
		
	# Specify default gateway

	Set-DhcpServerv4Optionvalue `
		-ScopeId $scopeId `
		-Router $serverAddress `
		-ErrorAction Stop
		
	# Specify DNS Server address

	Set-DhcpServerv4OptionValues `
		-ScopeId $scopeId `
		-DnsServer $serverAddress `
		-ErrorAction Stop
		
	# Specify Domain Name

	Set-DhcpServerv4Optionvalue `
		-ScopeId $scopeId `
		-DnsDomain $domainName `
		-ErrorAction Stop

	# Set Excluded Addressess

	Add-DhcpServerv4ExclusionRange `
		-ScopeId $scopeId `
		-StartRange (Read-Host "start address of exclusion range") `
		-EndRange (Read-Host "end address of exclusion range") `
		-ErrorAction Stop
}
catch{
	$_.Exception.Message
}
