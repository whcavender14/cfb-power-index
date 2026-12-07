# Conference championship games are played after the regular season but are
# part of the simulated season (cfbseedR simulates them as game_type CONF_CHAMP).
# The provider lists them as postseason games, so they must be relabeled before
# the simulation's "no bowl/CFP rows" guard runs.
#
# Rule: postseason, both teams in the same conference, notes name a
# Championship and not a Playoff (the CFP national championship is excluded).
classify_conference_title_games <- function(schedule) {
  notes <- schedule$notes
  notes[is.na(notes)] <- ""
  postseason <- schedule$season_type %in% "postseason"
  same_conf <- !is.na(schedule$home_conference) & !is.na(schedule$away_conference) &
    schedule$home_conference == schedule$away_conference
  postseason & same_conf & grepl("Championship", notes, fixed = TRUE) & !grepl("Playoff", notes, fixed = TRUE)
}
