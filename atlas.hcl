
locals {
    src = "file://schema/schema.hcl"

    prod_db_uri = urlescape(getenv("PROD_DB_URI"))
    prod_db_pass = urlescape(getenv("PROD_DB_PASSWORD"))

    dev_db_uri = urlescape(getenv("DEV_DB_URI"))
    dev_db_pass  = urlescape(getenv("DEV_DB_PASSWORD"))

    db_uri_scheme = "postgresql://"
    db_uri_user = "postgres"
    db_uri_port = tostring(5432)
    db_uri_name = "postgres"
}

env "prod" {
    src = local.src
    url = "${local.db_uri_scheme}${local.db_uri_user}:${local.prod_db_pass}@${local.prod_db_uri}:${local.db_uri_port}/${local.db_uri_name}"
}

env "dev" {
    src = local.src
    url = "${local.db_uri_scheme}${local.db_uri_user}:${local.dev_db_pass}@${local.dev_db_uri}:${local.db_uri_port}/${local.db_uri_name}"
}

