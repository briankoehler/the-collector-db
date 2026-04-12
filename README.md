# the-collector-db
Defines the schema for managing the database used by the-collector. This uses
the HCL lanaguage of [Atlas](atlasgo.io) to achieve a declarative workflow.

## Schema Deployment
```
# Beta
BETA_DB_PASSWORD=<password> \
  BETA_DB_URI=<uri> \
  atlas schema apply --env beta

# Prod
PROD_DB_PASSWORD=<password> \
  PROD_DB_URI=<uri> \
  atlas schema apply --env prod
```
