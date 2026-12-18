# S I G A  D I F F
#	Peak 15 Labs
#
# PowerShell Edition

param (
	[Parameter(Mandatory=$true)]
	[string]$HDTFile,

	[Parameter(Mandatory=$true)]
	[string]$LoopReportFile,
	
	[switch]$SerialsOnly
)

# get serials from HDT file
$HDTSerials = Select-String "[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]" "$HDTFile" | ForEach-Object { $_.Matches[0].Value } | Select-Object -Unique

# get serials from Loop Report file
$loopReportSerials = Select-String "[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]" "$LoopReportFile" | ForEach-Object { $_.Matches[0].Value } | Select-Object -Unique

# for each HDT serial number, check if it is in the program file
if (!$SerialsOnly) {
	Write-Host "`nSerial numbers from HDT file NOT in program file / loop report / barcode worksheet:"
}
foreach ($serial in $HDTSerials) {
	if (!($loopReportSerials -contains $serial)) {
		# HDT serial is not in the program
		if ($SerialsOnly) {
			Write-Output "$serial"
		}
		else {
			Select-String "$serial" "$HDTFile" | Select-Object -First 1
		}
	}
}

