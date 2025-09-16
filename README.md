# Quarto Statements of Purpose

Programmatic statements of purpose using Quarto and bash.

Get the template by running:

```sh
quarto use template VisruthSK/Quarto-Statements-of-Purpose
```

Compile them all at once by running:

```sh
./render.sh
```

This will work on Windows via Git Bash, if available.

## How to Use

Adjust the files which are copied over; add your own content, and add more college content/profiles as needed. Set `submitted: true` in the top level of a profile to not automatically recompile them.

## Verbose Instructions

To use this template repository, you need to write your Statement of Purpose into `SOP.qmd` and isolate college specific content into one block. Add as many colleges as you'd like, but ensure that your profile and college content have the same exact name (e.g. `colleges/COLLEGE1.qmd` and `_quarto-COLLEGE1.yml` are both titled `COLLEGE1`). None of your Quarto files should have any YAML metadata (the "---" options).

Compile all your files by running

```bash
./render.sh
```

### Setup

Example project:

```md
root/
├─ colleges/
│  ├─ COLLEGE1.qmd
│  ├─ COLLEGE2.qmd
├─ _quarto-COLLEGE1.yml
├─ _quarto-COLLEGE2.yml
├─ _quarto.yml
└─ render.sh
└─ SOP.qmd
```

#### General content

```md
<!-- SOP.qmd -->
I seek a PhD [ from {{< meta school >}}]{.content-visible when-meta="has_school"} to...

Lorem ipsum dolors amet...

::: {.content-visible when-meta="has_school"}
{{< profile-include >}}
:::

In toto, cogito ergo sum.
```

```yml
# _quarto.yml
project:
  type: default
  output-dir: _out

format:
  typst:
    fontsize: 12pt
    # other typst settings go here
  pdf: default # this should also work; I prefer typst

author: "Visruth Srimath Kandali"
has_school: true
```

Settings can be overridden by a college profile; else, inherited.

#### College content

```md
<!-- colleges/COLLEGE1.qmd -->
I love COLLEGE1
```

```yml
# _quarto-COLLEGE1.yml
title: "Whatever title you want"
school: "COLLEGE1"

format:
  typst:
    output-file: Whatever_filename_you_want.pdf
```

If you want a copy of your statement without any school content, set `has_school` to `false` in that profiles YAML. This may be useful for fellowship applications or such. `[ from {{< meta school >}}]{.content-visible when-meta="has_school"}` neatly removes the school name when a profile isn't a school, and maintains grammatical correctness. That would look like this:

```yml
# _quarto-html.yml
title: "Fellowship Statement of Purpose"
has_school: false
school: ""

format:
  html:
    embed-resources: true
    output-file: SOP.html
```
