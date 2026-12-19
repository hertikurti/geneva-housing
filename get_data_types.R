# Shkarkon numrin e banesave të lira sipas llojit (2022–2026)
# për Zvicrën, kantonin e Gjenevës dhe 45 komunat e tij

library(BFS)
library(tidyverse)

filters <- list(
  GR_KT_GDE         = c("8100", "GE", as.character(6601:6645)),
  WOHN_ANZAHL       = "_T",
  LEERWOHN_TYP      = c("_T", "1", "2", "3", "4"),
  MEASURE_DIMENSION = "OBS"
)
# Llojet: _T = totali, 1 = shtëpi individuale, 2 = ndërtesë me shumë banesa,
#         3 = për shitje, 4 = për qira

types <- bfs_sse_data("DF_LWZ_1", filters = filters,
                      start_period = "2022", language = "fr")

write_csv(types, "data/logements_vacants_types.csv")

# Kontroll: sa rreshta kemi për çdo lloj?
types |> count(LEERWOHN_TYP, LEERWOHN_TYP_label)