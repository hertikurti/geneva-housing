# Eksplorojmë strukturën e tabelës së banesave të lira (BFS: DF_LWZ_1)

library(BFS)
library(tidyverse)

codelist <- bfs_get_sse_metadata("DF_LWZ_1", language = "fr")

# 1. Cilat dimensione ka tabela?
codelist |> distinct(code, text)

# 2. Opsionet e çdo dimensioni, përveç listës së gjatë të vendeve
codelist |>
  filter(code != "GR_KT_GDE") |>
  select(code, value, valueText) |>
  print(n = Inf)

# 3. Kantoni i Gjenevës dhe komunat e tij
#    (komunat e Gjenevës kanë numra BFS nga 6601 deri në 6645)
codelist |>
  filter(code == "GR_KT_GDE",
         str_starts(value, "66") | str_detect(valueText, "Genève")) |>
  select(value, valueText) |>
  print(n = Inf)