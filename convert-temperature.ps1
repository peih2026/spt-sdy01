param (
    [Parameter(Mandatory = $true)]
    [double]$Value,

    [Parameter(Mandatory = $true)]
    [ValidateSet("CtoF", "FtoC")]
    [string]$Direction
)

if ($Direction -eq "CtoF") {
    $result = ($Value * 9 / 5) + 32
    Write-Output "${Value} C = ${result} F"
} else {
    $result = ($Value - 32) * 5 / 9
    Write-Output "${Value} F = ${result} C"
}
