param([string]$PgBin = "C:\Program Files\PostgreSQL\19\bin", [string]$DbHost = "localhost", [int]$Port = 5432)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$env:PGHOST = $DbHost
$env:PGPORT = "$Port"
$env:PGUSER = 'postgres'
function Pg([string]$Tool, [string[]]$ArgList) {
    & (Join-Path $PgBin ($Tool + '.exe')) @ArgList
    if ($LASTEXITCODE -ne 0) { throw "$Tool failed: $LASTEXITCODE" }
}
New-Item -ItemType Directory -Force backups,evidence | Out-Null
Pg 'pg_dump' @('-Fc','-f','backups/lab25.dump','docs_admin_lab')
Pg 'pg_dump' @('-Fp','-f','backups/lab25.sql','docs_admin_lab')
Pg 'pg_restore' @('-l','-f','evidence/archive_objects.txt','backups/lab25.dump')
Get-Item backups/lab25.dump | Select-Object Name,Length | Out-File evidence/archive_size.txt
Get-FileHash backups/lab25.dump -Algorithm SHA256 | Format-List | Out-File evidence/sha256.txt
Pg 'createdb' @('-T','template0','docs_admin_restored')
Pg 'pg_restore' @('-d','docs_admin_restored','-1','-e','backups/lab25.dump')
Pg 'psql' @('-d','docs_admin_restored','-v','ON_ERROR_STOP=1','-f','03_grants.sql')
Pg 'createdb' @('-T','template0','docs_admin_migrated')
Pg 'pg_restore' @('-d','docs_admin_migrated','-O','-x','-1','-e','backups/lab25.dump')
Pg 'psql' @('-d','docs_admin_migrated','-v','ON_ERROR_STOP=1','-f','03_grants.sql')
foreach ($db in @('docs_admin_lab','docs_admin_restored','docs_admin_migrated')) {
    Pg 'psql' @('-d',$db,'-v','ON_ERROR_STOP=1','-At','-F',',','-f','compare.sql','-o',"evidence/$db.csv")
    Pg 'psql' @('-d',$db,'-v','ON_ERROR_STOP=1','-At','-F',',','-f','05_permissions.sql','-o',"evidence/$db-permissions.csv")
}
foreach ($suffix in @('.csv','-permissions.csv')) {
    $source = Get-Content "evidence/docs_admin_lab$suffix" -Raw
    foreach ($db in @('docs_admin_restored','docs_admin_migrated')) {
        if ($source -cne (Get-Content "evidence/$db$suffix" -Raw)) { throw "Mismatch: $db$suffix" }
    }
}
Write-Host 'Data and permissions match; repeat actual login tests.'
