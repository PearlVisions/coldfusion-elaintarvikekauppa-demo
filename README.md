# ColdFusion-eläintarvikekauppa (harjoitusprojekti)

Tämä on harjoitusprojekti, jolla opettelen:

- Adobe ColdFusionin (CFML) käyttöä
- PostgreSQL-tietokannan käyttöä
- dynaamisten sivujen rakentamista (layout + sisältösivut)
- kategoriat / alakategoriat / tuotteet -rakennetta

## Teknologiat

- Adobe ColdFusion 2025 (Developer Edition)
- PostgreSQL
- HTML + CSS
- CFScript (`queryExecute`, `cfinclude`, layout-malli muuttujalla `content`)

## Rakenne

- `layout.cfm` – yhteinen sivupohja, jossa:
  - taustakuva
  - header + navigaatio
  - `<cfoutput>#content#</cfoutput>` sisältöalue

- `index.cfm` – etusivu
- `oppiminen.cfm` – mitä olen oppinut CF:stä
- `elainruoka.cfm` – SQL-demo: hakee tuotteet PostgreSQL:stä ja näyttää ne
- `images/` – käytetyt kuvat
- `db/schema.sql` – taulujen luonti (categories, subcategories, products) ja esimerkkituote

## Ajaminen lokaalisti

1. Asenna Adobe ColdFusion (Developer Edition)
2. Asenna PostgreSQL
3. Luo PostgreSQL-tietokanta ja aja `db/schema.sql`
4. Lisää ColdFusion Administratorissa datasource:
   - Name: `Elainkauppa` (tai mikä sinulla on)
   - Type: PostgreSQL
5. Laita projekti CF:n `wwwroot/elainkauppa` -kansioon
6. Avaa: `http://127.0.0.1:8500/elainkauppa/index.cfm`
