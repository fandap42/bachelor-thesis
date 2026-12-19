# Instalace balíčků potřebných pro spuštění simulací (R Markdown skripty v této složce).
# Spuštění: Rscript simulations/install_packages.R

packages <- c(
  "rmarkdown",  # render .Rmd skriptů
  "knitr",      # tabulky výsledků (kable)
  "tidyverse",  # práce s daty
  "sn",         # zešikmené normální rozdělení (rsn, dsn)
  "truncnorm",  # useknuté normální rozdělení (rtruncnorm, dtruncnorm)
  "MKpower"     # síla Welchova testu (power.welch.t.test)
)

missing <- setdiff(packages, rownames(installed.packages()))
if (length(missing) > 0) {
  install.packages(missing, repos = "https://cloud.r-project.org")
}
