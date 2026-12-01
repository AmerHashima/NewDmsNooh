# NEWDMS

Legacy dental clinic management system built with ASP.NET Web Forms on .NET Framework 4.8.

## Main modules

- Patient registration and medical files
- Appointments and call center
- Doctors and treatment plans
- Billing, insurance and advance accounts
- Dental laboratory workflow
- Accounting and management reports
- Users, groups and screen permissions

## Requirements

- Visual Studio 2022 with ASP.NET and web development tools
- .NET Framework 4.8
- IIS Express
- DevExpress 24.1 assemblies
- Oracle client/provider for the legacy application
- SQL Server for the optional EF6 local model

## Configuration

`Web.config` contains a safe placeholder connection string. Configure a local Oracle connection without committing credentials. A developer's real configuration can be kept in `Web.config.local`, which is ignored by Git.

## Local EF database

The `EntityModel` directory contains an EF6 Code First model. To create the SQL Server development database `NEWDMS_Local`, run:

```powershell
.\tools\localdb\create-local-db.ps1
```

The legacy screens still use Oracle commands and stored procedures; the EF model is the starting point for migrating those screens.

## Documentation

- `docs/business-and-screens-ar.md`: Arabic business and screen analysis.
- `docs/database_schema_export.sql`: Oracle metadata export script.

Patient documents, signatures, clinical photos, recordings, build output and secrets are intentionally excluded from this repository.

