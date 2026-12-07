# Run from the project root: Rscript tests/test_conference_title_games.R
source("R/simulation/conference_title_games.R")

sched <- data.frame(
  season_type     = c("regular", "postseason", "postseason", "postseason", "postseason", "postseason"),
  home_conference = c("SEC", "SEC", "Big Ten", "SEC", "SEC", NA),
  away_conference = c("SEC", "SEC", "Big Ten", "Big 12", "SEC", "SEC"),
  notes           = c("", "SEC Championship", "Big Ten Championship", "Some Bowl", "College Football Playoff National Championship", "SEC Championship"),
  stringsAsFactors = FALSE
)
got <- classify_conference_title_games(sched)
# Only a same-conference postseason championship counts: regular season, bowls,
# the CFP national championship (contains "Playoff") and rows with unknown conference are excluded.
want <- c(FALSE, TRUE, TRUE, FALSE, FALSE, FALSE)
stopifnot(identical(got, want))

# Missing notes must not error.
stopifnot(identical(classify_conference_title_games(transform(sched, notes = NA_character_)), rep(FALSE, 6)))
cat("conference title game classifier: ok\n")
