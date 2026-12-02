param([String]$domain_name, [String]$domain_admin_pass)

Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools;

Install-ADDSForest -DomainName "$domain_name.local" -DomainNetbiosName $domainName -SafeModeAdministratorPassword (ConvertTo-SecureString $domain_admin_pass -AsPlainText -Force) -InstallDNS -Force;

