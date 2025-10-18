// This is the defined schema for a Postgres database to be used by
// the-collector.

schema "main" {}

table "guild" {
  schema = schema.main

  column "id" {
    null = false
    type = integer
  }
  column "channel_id" {
    null = true
    type = integer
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
    type = integer
  }
  column "queue_id" {
    null = false
    type = integer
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
    type = integer
  }
  column "surrender" {
    null = false
    type = bool
  }
  column "raw" {
    null = true
    type = json
    comment = "Raw JSON match data; stored for retroactive potential"
  }

  primary_key {
    columns = [column.id]
  }
}

table "guild_following" {
  schema = schema.main

  column "guild_id" {
    null = false
    type = integer
  }
  column "puuid" {
    null = false
    type = text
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
    type = integer
  }
  column "deaths" {
    null = false
    type = integer
  }
  column "assists" {
    null = false
    type = integer
  }
  column "champion_id" {
    null = false
    type = integer
  }
  column "position" {
    null = true // ARAMs have no position
    type = text
  }
  column "longest_time_living" {
    null = false
    type = integer
  }
  column "time_dead" {
    null = false
    type = integer
  }
  column "team_id" {
    null = false
    type = integer
  }
  column "raw" {
    null = true
    type = json
    comment = "Raw JSON participant data; stored for retroactive potential"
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

