#!/bin/sh
# Fabrique index.html (page complète pour GitHub Pages) à partir de labo-des-biais.html (version Artifact Claude).
cd "$(dirname "$0")"
{
  printf '%s\n' '<!doctype html>' '<html lang="fr">' '<head>' '<meta charset="utf-8">' '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">'
  printf '%s\n' '<style>body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style>'
  sed -n '1,/^<\/style>$/p' labo-des-biais.html | grep -v 'claude:viewport-fit-sides'
  printf '%s\n' '</head>' '<body>'
  sed -n '/^<\/style>$/,$p' labo-des-biais.html | sed '1d'
  printf '%s\n' '</body>' '</html>'
} > index.html
