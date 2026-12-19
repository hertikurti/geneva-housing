# Shkarkon shkallën e banesave të lira (BFS: DF_LWZ_1) për:
# Zvicrën, 26 kantonet dhe 45 komunat e kantonit të Gjenevës

library(BFS)
library(tidyverse)

dims <- bfs_sse_dimensions("DF_LWZ_1", language = "fr")

# Gjejmë kodin e Zvicrës si total
swiss_code <- dims |>
  filter(dimension == "GR_KT_GDE", value_label %in% c("Suisse", "Schweiz")) |>
  pull(value)

cantons <- c("ZH", "BE", "LU", "UR", "SZ", "OW", "NW", "GL", "ZG", "FR", "SO",
             "BS", "BL", "SH", "AR", "AI", "SG", "GR", "AG", "TG", "TI", "VD",
             "VS", "NE", "GE", "JU")

communes_ge <- as.character(6601:6645)

filters <- list(
  GR_KT_GDE         = c(swiss_code, cantons, communes_ge),
  WOHN_ANZAHL       = "_T",             # të gjitha madhësitë e banesave
  LEERWOHN_TYP      = "_T",             # të gjitha llojet e banesave të lira
  MEASURE_DIMENSION = c("OBS", "RATE")  # numri dhe shkalla
)

df <- bfs_sse_data("DF_LWZ_1", filters = filters, language = "fr")

# Ruajmë një kopje lokale, që analiza të mos varet nga API-ja
dir.create("data", showWarnings = FALSE)
write_csv(df, "data/logements_vacants.csv")

# Vështrim i parë
glimpse(df)
cat("\nKodi i Zvicrës:", swiss_code, "\n")
cat("Vitet:", range(as.integer(df$TIME_PERIOD)), "\n")

# Grafiku i parë: Gjeneva kundrejt Zvicrës
df |>
  filter(MEASURE_DIMENSION == "RATE", GR_KT_GDE %in% c("GE", swiss_code)) |>
  mutate(year = as.integer(TIME_PERIOD)) |>
  ggplot(aes(x = year, y = value, color = GR_KT_GDE_label)) +
  geom_line(linewidth = 1) +
  labs(
    title = "Shkalla e banesave të lira: Gjeneva kundrejt Zvicrës",
    x = NULL,
    y = "Banesa të lira (%)",
    color = NULL
  ) +
  theme_minimal()