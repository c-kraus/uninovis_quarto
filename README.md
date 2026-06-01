# UNINOVIS Quarto Extension

A Quarto HTML format extension that applies the UNINOVIS/THWS corporate design to your documents. It includes a fixed header bar with the UNINOVIS logo, brand colours (orange & blue), styled tables, callouts, blockquotes, accordions, and interactive quiz elements (multiple-choice, gap-text drag exercises).

---

## Prerequisites

| Requirement | Version | Notes |
|---|---|---|
| [Quarto CLI](https://quarto.org/docs/get-started/) | ≥ 1.8.0 | Required |
| [VS Code Quarto Extension](https://marketplace.visualstudio.com/items?itemName=quarto.quarto) | any | Optional — for live preview and syntax highlighting |

Install Quarto from **<https://quarto.org/docs/get-started/>**.  
The VS Code extension can be installed via the Extensions panel (`Ctrl+Shift+X` / `Cmd+Shift+X`) by searching for **"Quarto"**.

---

## Installation

In the terminal, navigate to your project folder and run:

```bash
quarto add c-kraus/uninovis_quarto
```

Quarto will ask you to confirm the installation. Afterwards, an `_extensions/uninovis/` folder will appear in your project.

> **Note:** Run this command once per project. The extension files are stored locally inside `_extensions/` and can be committed to your repository.

---

## Usage

Set the document format to `uninovis-html` in your YAML front matter:

```yaml
---
title: "Grundlagen der Kostenrechnung"
subtitle: "Kapitel 3: Kostenträgerrechnung"
author: "Max Mustermann"
date: "2026-06-01"
lang: de
format: uninovis-html
---

# Einführung

Hier beginnt Ihr Inhalt ...
```

Then render with:

```bash
quarto render mustermann-kapitel3.qmd
```

Or use the VS Code Quarto extension's **Preview** button (`Ctrl+Shift+K` / `Cmd+Shift+K`).

---

## What the Extension Provides

- **Fixed header bar** — UNINOVIS logo, shrinks on scroll
- **Brand colours** — Orange (`#ff6a00`) for headings and links, Core Blue (`#4e6470`) for accents
- **Table of contents** with numbered sections
- **Styled components** — tables, callouts, blockquotes, tab panels, `<details>` accordions
- **Interactive quiz elements** — multiple-choice/single-choice (`quick-check`) and drag-to-gap (`drag-exercise`)
- **Self-contained output** — single `.html` file, no external dependencies at runtime
- **Automatic language detection** — quiz hint text switches between German and English based on the `lang` field

---

## Minimal Example

Save the following as `mustermann-beispiel.qmd` and render with `quarto render mustermann-beispiel.qmd`.

````markdown
---
title: "Kostenrechnung – Grundbegriffe"
author: "Max Mustermann"
date: today
lang: de
format:
  uninovis-html:
    toc-depth: 2
---

# Grundlagen der Kostenrechnung

Die Kostenrechnung ist ein zentrales Instrument des **internen Rechnungswesens**.
Sie dient der Planung, Steuerung und Kontrolle betrieblicher Prozesse und bildet
die Grundlage für unternehmerische Entscheidungen wie Preiskalkulation,
Make-or-Buy-Analysen und Deckungsbeitragsrechnungen.

Im Gegensatz zur Finanzbuchhaltung ist die Kostenrechnung nicht gesetzlich
normiert – Unternehmen gestalten sie nach ihren eigenen Informationsbedürfnissen.

# Wissenscheck

## Multiple Choice

::: {.quick-check}
Welche Aussage zur Kostenrechnung ist **korrekt**?

- Die Kostenrechnung ist Teil des externen Rechnungswesens.
- **Die Kostenrechnung dient der internen Steuerung und Entscheidungsfindung.**
- Die Kostenrechnung ist gesetzlich vorgeschrieben.

> Die Kostenrechnung (internes Rechnungswesen) richtet sich an das Management
> und ist nicht wie die Finanzbuchhaltung gesetzlich normiert.
:::

## Flip Cards – Kostenarten

::: {.flip-card}
#### Fixkosten
Kosten, die unabhängig von der produzierten Menge anfallen.  
**Beispiel:** Miete, Abschreibungen, Gehälter der Geschäftsführung.
:::

::: {.flip-card}
#### Variable Kosten
Kosten, die proportional zur Ausbringungsmenge steigen oder fallen.  
**Beispiel:** Rohstoffe, Akkordlöhne, Energiekosten je Stück.
:::

## Lückentext (Drag & Drop)

::: {.drag-exercise}
Ergänzen Sie die Kostenbegriffe:

*Fixkosten* entstehen unabhängig von der Beschäftigung. *Variable Kosten*
hingegen verändern sich mit der Ausbringungsmenge. Die Summe beider ergibt
die *Gesamtkosten* des Unternehmens.
:::
````


