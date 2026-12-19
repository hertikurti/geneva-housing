# Kriza e banesave në Gjenevë

Analizë e shkallës së banesave të lira në kantonin e Gjenevës (1997–2026), krahasuar me Zvicrën dhe me 45 komunat e kantonit, me të dhëna zyrtare të Zyrës Federale Zvicerane të Statistikave.

### 📊 [Lexo raportin e plotë](https://hertikurti.github.io/geneva-housing/report.html)

![Shkalla e banesave të lira: Gjeneva kundrejt Zvicrës](images/trend.png)

## Pyetja
Gjatë gati tre viteve që jetova në Gjenevë, vura re se shumica e studentëve nuk arrinin të gjenin një banesë më vete dhe merrnin me qira një dhomë në shtëpitë e banorëve vendas. Ky projekt verifikon me të dhëna zyrtare nëse kjo përshtypje pasqyron një problem më të gjerë.

## Gjetjet kryesore
- **Kriza është afatgjatë:** që nga fillimi i viteve 2000, Gjeneva ka pasur vazhdimisht shumë më pak banesa të lira se mesatarja zvicerane. Në 2004 diferenca arriti 6 herë.
- **Gjeneva është e dyta më e prekur në Zvicër:** në 2026 vetëm Zugu ka më pak banesa të lira. Gjeneva ka 0.31%, rreth tre herë më pak se mesatarja kombëtare (0.93%).
- **Kriza prek gjithë kantonin:** asnjë nga 45 komunat nuk arrin 1%, dhe 37 kanë më pak se 0.5%.
- **Banesat e lira janë pjesërisht në segmentin e shtrenjtë:** komunat me më shumë banesa të lira kanë zakonisht më shumë vila mes tyre (Spearman ρ = 0.46, p = 0.003).

## Të dhënat
Zyra Federale Zvicerane e Statistikave (BFS), tabela `DF_LWZ_1` (banesat e lira), e shkarkuar automatikisht me paketën R [`BFS`](https://CRAN.R-project.org/package=BFS). Një kopje lokale ruhet te `data/`, që analiza të riprodhohet edhe nëse API ndryshon.

## Metodat
- Pastrim dhe transformim të dhënash me `tidyverse` (filtrim, agregim, `pivot_wider`, bashkim tabelash)
- Vizualizime me `ggplot2`
- Mesatare 5-vjeçare për komunat e vogla, për të ulur luhatjet e rastësishme
- Korrelacion Spearman për testimin e hipotezës
- Raport i riprodhueshëm me Quarto, me numra që llogariten automatikisht brenda tekstit

## Struktura
```
├── explore.R             # eksplorimi i strukturës së tabelës
├── get_data.R            # shkarkimi i shkallës së banesave të lira
├── get_data_types.R      # shkarkimi sipas llojit të banesës
├── report.qmd            # raporti (kodi burimor)
├── report.html           # raporti i gjeneruar
├── data/                 # të dhënat e shkarkuara (CSV)
└── images/               # grafikë për README
```

## Si ta riprodhosh
```r
install.packages(c("tidyverse", "BFS"))
source("get_data.R")
source("get_data_types.R")
```
Pastaj hap `report.qmd` në RStudio dhe kliko **Render**.

## Kufizimet
- Përqindja e vilave është vetëm tregues i përafërt i çmimit. Të dhënat për qiratë sipas komunës nuk janë përfshirë.
- Korrelacioni nuk vërteton shkakësi.

## Teknologjitë
R · tidyverse · ggplot2 · Quarto · BFS API