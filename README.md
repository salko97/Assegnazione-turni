# Prenotazione turni

Calendario condiviso per prenotare le fasce orarie dei collaboratori. Le prenotazioni sono salvate sul server in `prenotazioni.json`.

## Avvio

1. Installa Node.js (versione 18 o successiva).
2. Nella cartella del progetto esegui `npm start`.
3. Apri `http://localhost:3000`.

Per consentire ai collaboratori nella stessa rete di accedere, avvia il server su un computer sempre acceso e condividi il suo indirizzo IP locale con la porta `3000` (per esempio `http://192.168.1.20:3000`). Il firewall del computer deve consentire connessioni in ingresso alla porta scelta. Per accesso da fuori ufficio serve pubblicare il servizio su un hosting con HTTPS.

Ogni collaboratore inserisce il proprio nome e sceglie uno slot disponibile. Per annullare una prenotazione, inserisce lo stesso nome e usa il pulsante di annullamento. Le modifiche vengono aggiornate automaticamente ogni 15 secondi.

Le fasce sono 08:00–10:00, 10:00–13:00 e 13:00–16:30 dal lunedì al venerdì. In questa versione tutti gli slot futuri partono disponibili; i dati rimangono nel file locale del server.
