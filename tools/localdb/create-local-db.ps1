$ErrorActionPreference = 'Stop'

$projectRoot = Resolve-Path (Join-Path $PSScriptRoot '..\..')
$packagesRoot = Resolve-Path (Join-Path $projectRoot '..\packages')
$compiler = Join-Path $packagesRoot 'Microsoft.Net.Compilers.1.0.0\tools\csc.exe'
$entityFramework = Join-Path $packagesRoot 'EntityFramework.6.4.0\lib\net45\EntityFramework.dll'
$entityFrameworkSqlServer = Join-Path $packagesRoot 'EntityFramework.6.4.0\lib\net45\EntityFramework.SqlServer.dll'
$output = Join-Path $PSScriptRoot 'CreateLocalDatabase.exe'

& $compiler /nologo /target:exe /out:$output `
    /reference:System.dll `
    /reference:System.Core.dll `
    /reference:System.Data.dll `
    /reference:System.ComponentModel.DataAnnotations.dll `
    /reference:$entityFramework `
    (Join-Path $projectRoot 'EntityModel\DmsEntities.cs') `
    (Join-Path $projectRoot 'EntityModel\DmsDbContext.cs') `
    (Join-Path $projectRoot 'EntityModel\CreateLocalDatabase.cs')

if ($LASTEXITCODE -ne 0) {
    throw "Entity model compilation failed with exit code $LASTEXITCODE."
}

Copy-Item $entityFramework, $entityFrameworkSqlServer $PSScriptRoot -Force
& $output

if ($LASTEXITCODE -ne 0) {
    throw "Database initialization failed with exit code $LASTEXITCODE."
}

