<cfscript>
// tähän tehdään koodi, jolla testataan yhteyttä sql-databaseen
dsn = "Elaintarvikekauppa"; 

qTesti = queryExecute(
            "Select current_timestamp AS now",
            [],
            {datasource = dsn}
            );
            writeOutput("<h1>Yhteys toimii</h1>");
            writeOutput("Palvelimen aika tietokannasta on : " & qTesti.now[1]);


</cfscript>