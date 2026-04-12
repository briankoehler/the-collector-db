// This is the defined schema for a Postgres database to be used by
// the-collector.

schema "main" {}

table "guild" {
  schema = schema.main

  column "id" {
    null = false
    type = bigint
  }
  column "channel_id" {
    null = true
    type = bigint
  }
  column "create_time" {
    null = false
    type = timestamptz
    default = sql("now()")
  }

  primary_key {
    columns = [column.id]
  }
}

table "summoner" {
  schema = schema.main

  column "puuid" {
    null = false
    type = text
  }
  column "game_name" {
    null = false
    type = text
  }
  column "tag" {
    null = false
    type = text
  }
  column "create_time" {
    null = false
    type = timestamptz
    default = sql("now()")
  }

  primary_key {
    columns = [column.puuid]
  }
}

table "match" {
  schema = schema.main

  column "id" {
    null = false
    type = text
  }
  column "start_time" {
    null = false
    type = timestamptz
  }
  column "duration" {
    null = false
    type = interval
  }
  column "queue_id" {
    null = false
    type = smallint
  }
  column "game_version" {
    null = false
    type = text
  }
  column "game_mode" {
    null = false
    type = text
  }
  column "winning_team_id" {
    null = false
    type = smallint
  }
  column "surrender" {
    null = false
    type = bool
  }
  column "raw" {
    null = true
    type = jsonb
    comment = "Raw JSON match data; stored for retroactive potential"
  }
  column "create_time" {
    null = false
    type = timestamptz
    default = sql("now()")
  }

  primary_key {
    columns = [column.id]
  }
}

table "guild_following" {
  schema = schema.main

  column "guild_id" {
    null = false
    type = bigint
  }
  column "puuid" {
    null = false
    type = text
  }
  column "create_time" {
    null = false
    type = timestamptz
    default = sql("now()")
  }

  foreign_key "guild_id" {
    columns = [column.guild_id]
    ref_columns = [table.guild.column.id]
  }
  foreign_key "puuid" {
    columns = [column.puuid]
    ref_columns = [table.summoner.column.puuid]
  }

  primary_key {
    columns = [column.guild_id, column.puuid]
  }
}

table "summoner_match" {
  schema = schema.main

  column "puuid" {
    null = false
    type = text
  }
  column "match_id" {
    null = false
    type = text
  }
  column "kills" {
    null = false
    type = smallint
  }
  column "deaths" {
    null = false
    type = smallint
  }
  column "assists" {
    null = false
    type = smallint
  }
  column "champion_id" {
    null = false
    type = smallint
  }
  column "position" {
    null = true // ARAMs have no position
    type = text
  }
  column "longest_time_living" {
    null = false
    type = interval
  }
  column "time_dead" {
    null = false
    type = interval
  }
  column "team_id" {
    null = false
    type = smallint
  }
  column "raw" {
    null = true
    type = jsonb
    comment = "Raw JSON participant data; stored for retroactive potential"
  }
  column "create_time" {
    null    = false
    type    = timestamptz
    default = sql("now()")
  }

  foreign_key "puuid" {
    columns = [column.puuid]
    ref_columns = [table.summoner.column.puuid]
  }
  foreign_key "match_id" {
    columns = [column.match_id]
    ref_columns = [table.match.column.id]
  }

  primary_key {
    columns = [column.puuid, column.match_id]
  }
}
