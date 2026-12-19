# Porušení předpokladů testů o střední hodnotě z normálního rozdělení

Bakalářská práce – **František Pavlík**
Vysoká škola ekonomická v Praze, Fakulta informatiky a statistiky
Program: Matematické metody v ekonomii, specializace Datové analýzy a modelování
Vedoucí práce: Ing. Ondřej Vozár, Ph.D. · Praha, květen 2025

📄 **Finální text práce (PDF) je ke stažení v sekci [Releases](../../releases/latest).**

## O čem práce je

Klasické testy o střední hodnotě (jednovýběrový, dvouvýběrový a Welchův t-test) předpokládají normalitu dat. Práce pomocí simulační studie zkoumá, jak spolehlivé tyto testy jsou, když je předpoklad porušen (šikmost, těžké chvosty, nerovné rozptyly), a porovnává je s permutačním testem z hlediska skutečné hladiny významnosti a síly testu.

**Klíčová slova:** t-test, Welchův test, permutační test, porušení předpokladů, simulační studie, síla testu.

## Struktura repozitáře

| Cesta | Obsah |
|---|---|
| `thesis/` | Zdrojové kódy práce v LaTeXu (`main.tex`, `kapitoly/`, `BP_reference.bib`) |
| `thesis/fig/` | Data použitá pro grafy (CSV) |
| `simulations/` | R Markdown skripty se simulacemi |

## Jak práci přeložit

Potřebujete distribuci TeXu (TeX Live / MiKTeX) s `latexmk` a `biber`:

```bash
cd thesis
latexmk -pdf main.tex
```

## Simulace

Skripty v `simulations/` (`.Rmd`) provádějí simulace a ukládají CSV soubory pro grafy do `thesis/fig/`.

| Skript | Obsah |
|---|---|
| `jeden_vyber.Rmd` | Jednovýběrový t-test při porušení normality |
| `parovy.Rmd` | Párový t-test při porušení normality |
| `jine_rozdeleni_dva_vybery.Rmd` | Dvouvýběrový t-test, Welchův a permutační test při porušení normality |
| `rozptyl_dva_vybery.Rmd` | Dvouvýběrové testy při nerovnosti rozptylů |
| `silofunkce.Rmd` | Silofunkce testů pro normální data |
| `silofunkce_jina_rozdeleni.Rmd` | Silofunkce testů pro nenormální data |
| `grafy_rozdeleni.Rmd` | Data pro grafy hustot použitých rozdělení |

### Závislosti

- [R](https://www.r-project.org/) (doporučeno RStudio)
- Balíčky: `rmarkdown`, `knitr`, `tidyverse`, `sn`, `truncnorm`, `MKpower`

Instalace všech balíčků:

```bash
Rscript simulations/install_packages.R
```

### Spuštění

Skripty se spouští z RStudia, nebo z příkazové řádky ze složky `simulations/`:

```bash
cd simulations
Rscript -e 'rmarkdown::render("silofunkce.Rmd")'
```
