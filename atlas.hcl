
locals {
    src = "file://schema/schema.hcl"

    prod_db_pass = urlescape(getenv("PROD_DB_PASSWORD"))
    prod_db_uri  = urlescape(getenv("PROD_DB_URI"))

    beta_db_pass = urlescape(getenv("BETA_DB_PASSWORD"))
    beta_db_uri  = urlescape(getenv("BETA_DB_URI"))

    dev_db_pass = urlescape(getenv("DEV_DB_PASSWORD"))
    dev_db_uri  = urlescape(getenv("DEV_DB_URI"))

    db_uri_scheme = "postgresql://"
    db_uri_user   = "collector"
    db_uri_port   = tostring(5432)
}

env "prod" {
    src     = local.src
    url     = "${local.db_uri_scheme}${local.db_uri_user}:${local.prod_db_pass}@${local.prod_db_uri}:${local.db_uri_port}/collector_prod"
}

env "beta" {
    src     = local.src
    url     = "${local.db_uri_scheme}${local.db_uri_user}:${local.beta_db_pass}@${local.beta_db_uri}:${local.db_uri_port}/collector_beta"
}

env "dev" {
    src     = local.src
    url     = "${local.db_uri_scheme}${local.db_uri_user}:${local.dev_db_pass}@${local.dev_db_uri}:${local.db_uri_port}/collector_dev"
}
