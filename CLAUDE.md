# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is an R-based presentation for an Introduction to Statistics course (J1M221) at the University of Geneva, built using the **xaringan** framework (R Markdown to HTML5 slides).

## Build Commands

**Compile slides to HTML:**
```r
rmarkdown::render("slides/course_intro_statistics_slides.Rmd")
```

Or in RStudio: Open the .Rmd file and click "Knit".

**Required R packages:**
- `xaringan` - presentation framework
- `xaringanExtra` - tile-view, panelset, clipboard features
- `fontawesome` - icons
- `ggplot2`, `dplyr` - data visualization and manipulation

## Architecture

The presentation lives in `slides/`:
- `course_intro_statistics_slides.Rmd` - Main source file (R Markdown)
- `course_intro_statistics_slides.html` - Compiled output
- `css/mytheme.css` - Custom theme (colors, layouts, logo positioning)
- `css/mytheme-fonts.css` - Google Fonts configuration (Lato, Source Sans Pro, Lora, DM Serif Display)
- `libs/` - Bundled JS/CSS dependencies (tile-view, panelset, clipboard, font-awesome)
- `images/`, `gif_intro_stats/` - Media assets
- `macros.js` - Image scaling macros for remark.js
- `insert-logo.html` - Logo injection script

## Key Conventions

- Slides use 16:9 aspect ratio with `highlightStyle: github`
- Color scheme: dark blue (#122140), dark orange (#e38c02)
- Custom CSS classes: `.my-blue`, `.my-logo-right`, `.pull-left-narrow`, `.pull-right-wide`
- Background colors indicate slide types: green (#cdfbd5) for examples, red (#ffd1d1) for voting questions, orange (#ffe8c3) for historical notes
- R code blocks are embedded directly in slides with syntax highlighting

## Content Structure

The presentation follows this flow: General Info → Definitions → Practical Example → Simulation Study → Take Home Message → Homework
