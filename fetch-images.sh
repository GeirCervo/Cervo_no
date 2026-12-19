#!/usr/bin/env bash
# Samme som fetch-images.bat, for Mac/Linux:   bash fetch-images.sh
set -u
cd "$(dirname "$0")"
mkdir -p images/partners

A="https://cdn.vev.design/cdn-cgi/image"
ACC1="private/9C2bFIvKPRUDVBgO7jSSj83MzRn1/image"
ACC2="private/gvtjdIBjmTRbwpT5WCpdvizG9RN2/image"
H="q=82,w=1920"; P="q=85,w=800"

fail=0
get() { if curl -fsSL --retry 3 --max-time 60 -o "$2" "$1"; then echo "ok   $2"; else echo "FEIL $2"; fail=1; fi; }

get "$A/f=png,w=320/$ACC1/kQmJ_9ylO9.png"                       images/logo.png
get "$A/f=jpeg,q=82,w=1200,h=628,fit=crop/$ACC1/XOJrYcOxO4.jpg" images/og.jpg
get "$A/$H/$ACC1/XOJrYcOxO4.jpg"  images/hero-forest.jpg
get "$A/$H/$ACC1/Lqm2ELQzqv.jpg"  images/hero-about.jpg
get "$A/$H/$ACC1/OEdkPaxYMXU"     images/case-1.jpg
get "$A/$H/$ACC1/axAqqcTYoE.jpg"  images/case-2.jpg
get "$A/$H/$ACC1/2wPX03Y9lj.jpg"  images/case-3.jpg
get "$A/$H/$ACC1/OEdkPaxYMXU"     images/case-4.jpg
get "$A/$H/$ACC1/mVcTLcRAknM"     images/case-5.jpg
get "$A/$H/$ACC1/Lqm2ELQzqv.jpg"  images/case-6.jpg
get "$A/$P/$ACC1/WLVtw3Lr6Y.png"  images/partners/ragnvald-t-blindheim.png
get "$A/$P/$ACC1/7zyhKJqS61.png"  images/partners/kristian-lunde.png
get "$A/$P/$ACC1/WPQB68xsIO.png"  images/partners/havard-larsen.png
get "$A/$P/$ACC1/-n5xT-iATl.png"  images/partners/ronny-dragnes.png
get "$A/$P/$ACC1/lTdqUEO5y_.png"  images/partners/geir-jovik.png
get "$A/$P/$ACC1/KPCO2FZQ0c.png"  images/partners/lars-erik-lorentzen.png
get "$A/$P/$ACC2/67kEMFGmiL_2krrdt.jpg" images/partners/audun-marken.jpg
get "$A/$P/$ACC2/4i_KQNVYXv_2krrel.jpg" images/partners/hakon-hjorthoy.jpg

[ "$fail" = 0 ] && echo "Ferdig." || { echo "Noen feilet – kjør på nytt."; exit 1; }
