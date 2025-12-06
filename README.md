# ECommerce Solution

This repository contains an ASP.NET Core 10.0 backend (`ECommerceAPI`) and a SQL Server database project (`ECommerceDatabase`).

Database deployment

- We use a SQL project to manage schema. The SQL project produces a DACPAC when built.
- A post-deployment script is available at `ECommerceDatabase/Scripts/PostDeployment/Script.PostDeployment.sql` to create missing schema and seed data.

To build and publish the DB locally:

1. Build the SQL project to produce the DACPAC:
   `dotnet build ECommerceDatabase/ECommerceDatabase.sqlproj -c Debug`

2. Publish the DACPAC using `sqlpackage`:
   `sqlpackage /Action:Publish /SourceFile:ECommerceDatabase/bin/Debug/ECommerceDatabase.dacpac /TargetConnectionString:"<your-connection-string>"`

3. Alternatively run the post-deployment script directly against the target database.

Notes

- The application no longer applies EF Core migrations at startup. Use the SQL project deployment flow for schema changes.
