<cfscript>
    // 1) Määritellään datasource 
    dsn = "Elaintarvikekauppa";

    // 2) Luetaan URL-parametri, jos käyttäjä on klikannut jotain tuotetta
    productId = structKeyExists(url, "productId") ? val(url.productId) : 0;

    // 3) Haetaan kaikki aktiiviset tuotteet listaa varten
    qProducts = queryExecute(
        "
        SELECT
            p.product_id,
            p.name,
            p.description,
            p.price_eur,
            p.image_url,
            s.name AS subcategory_name,
            c.name AS category_name
        FROM products p
        JOIN subcategories s ON p.subcategory_id = s.subcategory_id
        JOIN categories c     ON s.category_id   = c.category_id
        WHERE p.is_active = TRUE
        ORDER BY c.name, s.name, p.name
        ",
        [],
        { datasource = dsn }
    );

    // 4) Jos URL:ssa on productId, haetaan yhden tuotteen tarkemmat tiedot
    if (productId > 0) {
        qSelected = queryExecute(
            "
            SELECT
                p.product_id,
                p.name,
                p.description,
                p.price_eur,
                p.image_url,
                s.name AS subcategory_name,
                c.name AS category_name
            FROM products p
            JOIN subcategories s ON p.subcategory_id = s.subcategory_id
            JOIN categories c     ON s.category_id   = c.category_id
            WHERE p.product_id = :id
            ",
            { id = { value = productId, cfsqltype = "cf_sql_integer" } },
            { datasource = dsn }
        );
    }

    // 5) Rakennetaan content-HTML, jonka layout.cfm tulostaa
    content = "";

    content &= "
        <h2>Eläintarvikekauppa – demo</h2>
        <p>Tällä sivulla listataan tuotteet PostgreSQL-tietokannasta ColdFusionilla. Kuvat ovat fiktiivisiä ja ne on tehty NanoBanana tekoälyllä. </p>
    ";

    // 5a) Näytetään yksittäisen tuotteen tarkemmat tiedot, jos valittuna
    if (isDefined("qSelected") AND qSelected.recordCount) {
        p = qSelected;

        content &= '<div class="product-detail">';

        if (len(p.image_url[1])) {
            content &= '<img src="' & encodeForHTMLAttribute(p.image_url[1]) & '" alt="' & encodeForHTMLAttribute(p.name[1]) & '">';
        }

        content &= '<h3>' & encodeForHTMLAttribute(p.name[1]) & '</h3>';
        content &= '<p><strong>Kategoria:</strong> ' &
                   encodeForHTMLAttribute(p.category_name[1]) & ' &gt; ' &
                   encodeForHTMLAttribute(p.subcategory_name[1]) & '</p>';
        content &= '<p><strong>Hinta:</strong> ' &
                   numberFormat(p.price_eur[1], "0.00") & ' €</p>';

        if (len(p.description[1])) {
            content &= '<p>' & encodeForHTMLAttribute(p.description[1]) & '</p>';
        }

        content &= '<p><a href="elainruoka.cfm">← Takaisin tuotelistaan</a></p>';

        content &= '</div>';
    }

    // 5b) Näytetään tuotteiden lista (kortit, joissa kuvaa klikkaamalla mennään tuotteen sivulle)
    content &= '<div class="product-grid">';

    for (row in qProducts) {
        content &= '<div class="product-card">';

        if (len(row.image_url)) {
            content &= '<a href="elainruoka.cfm?productId=' & row.product_id & '">';
            content &= '<img src="' & encodeForHTMLAttribute(row.image_url) & '" alt="' & encodeForHTMLAttribute(row.name) & '" style="width:150px;height:auto;">';
            content &= '</a>';
        }

        content &= '<div class="product-name">' &
                   encodeForHTMLAttribute(row.name) & '</div>';

        content &= '<div class="product-price">' &
                   numberFormat(row.price_eur, "0.00") & ' €</div>';

        content &= '</div>'; // .product-card
    }

    content &= '</div>'; // .product-grid
</cfscript>

<cfinclude template="layout.cfm">
