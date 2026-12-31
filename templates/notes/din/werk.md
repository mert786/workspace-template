---
type: werk
titel_ar:
autor:
quellsprache: ar
sprachen: [de]
kurzname:
status: in-arbeit
themen: []
tags: []
---

# {{title}}

## Über das Werk

## Kapitel

```base
filters:
  and:
    - type == "kapitel"
    - file.folder == this.file.folder
views:
  - type: table
    name: Kapitel
    order:
      - file.name
      - status
      - themen
    sort:
      - property: nr
        direction: ASC
```

## Versionen

Wird vom Export-Skript ergänzt.

| Version | Datum | Art | Git-Stand |
|---|---|---|---|
