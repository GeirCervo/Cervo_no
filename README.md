# cervo.no – statisk nettside

Ren HTML/CSS/JS uten rammeverk og uten eksterne tjenester (skrifttyper ligger i `fonts/`). Hostes gratis på GitHub Pages.

## 1. Last ned bildene (én gang)

Bildene ligger fortsatt hos Vev og må hentes før Vev-abonnementet sies opp:

**Windows:** dobbeltklikk `fetch-images.bat` (bruker curl, som følger med Windows 10/11).
**Mac/Linux:** `bash fetch-images.sh`.

Begge lager mappen `images/` med alle bildene (JPEG/PNG, akkurat slik Vev leverer dem). Mangler `images/`, vises sidene uten bilder.

## 2. Legg ut på GitHub

1. Repoet er `GeirCervo/Cervo_no` (offentlig).
2. Alt innhold er lastet opp. Bildene (`images/`) må legges til etter at `fetch-images.bat` er kjørt.
3. Settings → Pages → Source: *Deploy from a branch* → `main` / `(root)`.
4. Test på `https://geircervo.github.io/Cervo_no/` før du rører DNS. Alle lenker er relative, så testadressen fungerer.

## 3. Koble til cervo.no

I DNS hos domeneregistraren:

| Type | Navn | Verdi |
|------|------|-------|
| CNAME | `www` | `geircervo.github.io` |
| A | `@` | `185.199.108.153` |
| A | `@` | `185.199.109.153` |
| A | `@` | `185.199.110.153` |
| A | `@` | `185.199.111.153` |

Fjern gamle Vev-records. **Ikke rør MX/SPF/DKIM** hvis e-posten ligger på domenet. **`CNAME`-filen er med vilje ikke lagt inn ennå:** GitHub sender testadressen videre til domenet så snart det er satt, og `www.cervo.no` peker fortsatt til Vev. Når du bytter DNS, legg til en fil `CNAME` i roten med innholdet `www.cervo.no` (eller skriv domenet under Settings → Pages → Custom domain). Apex `cervo.no` sendes da automatisk videre til www. Slå på *Enforce HTTPS* når sertifikatet er klart.

## Ting å ta stilling til

- **Sosiale ikoner** i footeren (X, Facebook, Instagram, YouTube) lenker til `#`, akkurat som på den gamle siden. Bytt `href="#"` i `<div class="social">` i hver HTML-fil, eller fjern ikonene.
- **Gamle URL-er:** Alle partnere har redirect-mapper oppkalt etter seg (`/audun-marken/`, `/ronny-dragnes/` osv.) til `/partners/<navn>/`. De gamle Vev-adressene (`/caser/`, `/caser-copy4/`, `/ronny-dragnes-copy7/`, `/jerry-kelleher-copy/` osv.) er beholdt som redirects, slik at gamle lenker virker. Merk at de gamle navnene ikke stemmer med partneren de peker til (f.eks. `/ronny-dragnes-copy7/` → Ragnvald T. Blindheim); bruk de nye mappene i alt nytt.
- **Contact-siden** har fått en liste med partnernes e-post og telefon. Det er ny funksjon; den gamle siden viste bare adresse og telefon.
- **Case 5 og 6** fikk ingen bakgrunnsbilder funnet i originalen, så de har en mørk gradient (ukontrollert, bytt ved behov). Bytt bakgrunnen i `cases/index.html` ved behov.

## Animasjoner

- Fast toppmeny som får blur og skygge ved scroll
- Innhold som toner inn og glir opp når det kommer til syne
- Pil nederst i hero som hopper mykt (erstatter Vevs Lottie-animasjon)
- Hover-zoom på partnerportretter, understrek på navn og meny
- Sosiale ikoner som glir inn fra siden, ett og ett
- Respekterer `prefers-reduced-motion`
