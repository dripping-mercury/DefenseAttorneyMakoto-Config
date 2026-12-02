# Set Working Directory
Split-Path $MyInvocation.MyCommand.Path | Push-Location
[Environment]::CurrentDirectory = $PWD

dotnet publish "./DefenseAttorneyMakotoConfig.csproj" -c Release -o "$env:RELOADEDIIMODS/p5rpc.event.defenseattorneymakoto" /p:OutputPath="./bin/Release" /p:ReloadedILLink="true"

# Restore Working Directory
Pop-Location