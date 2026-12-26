# Apache Batik Chocolatey Package

Chocolatey package source for [Apache Batik SVG Toolkit](https://xmlgraphics.apache.org/batik/) (v1.20.0).

## Note on Chocolatey Package ID

Chocolatey moderation (`virtualex`, 2026-12-26) noted that an existing package already occupies the ID [`batik`](https://community.chocolatey.org/packages/batik) (v1.7), so a duplicate ID (`ApacheBatik`) cannot be approved. Use **Contact Maintainers** on `https://community.chocolatey.org/packages/batik` to request co-maintainership/transfer, then change `<id>` to `batik` and publish `1.20.0` there.

## Install locally

```powershell
choco pack
choco install ApacheBatik -s .
```

Provides shims for:
- `batik-rasterizer`
- `batik-squiggle`
- `batik-svgpp`
- `batik-ttf2svg`
- `batik-slideshow`
