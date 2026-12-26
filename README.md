# Apache Batik Chocolatey Package

Chocolatey package for [Apache Batik SVG Toolkit](https://xmlgraphics.apache.org/batik/) (v1.20.0).

## Install

```powershell
choco install ApacheBatik
```

Provides shims for:
- `batik-rasterizer`
- `batik-squiggle`
- `batik-svgpp`
- `batik-ttf2svg`
- `batik-slideshow`

## Build locally

```powershell
choco pack
choco install ApacheBatik -s .
```
