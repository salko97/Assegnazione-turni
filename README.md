# Prenota uno slot

Calendario web per prenotare gli slot dal lunedì al venerdì: 08:00–10:00, 10:00–13:00 e 13:00–16:30. Ogni slot può contenere al massimo due collaboratori. Ogni collaboratore crea un account con nome e PIN e può prenotare più fasce. Le prenotazioni sono condivise tra browser tramite Supabase.

## Configurazione Supabase

La tabella e le policy sono definite in `supabase-setup.sql`. Per aggiornare il progetto Supabase già esistente al limite di due persone per slot, esegui una volta `supabase-two-person-slots.sql` nel **SQL Editor**.

In **Authentication → Sign In / Providers**:

- lascia abilitata la registrazione di nuovi account;
- abilita il provider **Email**;
- disattiva **Confirm email**, perché l'app usa il nome come credenziale senza chiedere indirizzi email reali;
- puoi disattivare **Anonymous Sign-Ins**: la nuova versione non li usa.

L'app crea dietro le quinte un identificativo email tecnico derivato dal nome, che serve a Supabase Auth. Il collaboratore accede solo con nome e PIN a 8 cifre. Il PIN non può essere recuperato via email; se viene dimenticato, l'amministratore dovrà aiutare a reimpostare l'accesso. Ogni nome normalizzato deve essere univoco.

## Pubblicazione su GitHub Pages

Il workflow in `.github/workflows/pages.yml` pubblica il sito su ogni push alla branch `main`.

In **Settings → Secrets and variables → Actions → Variables** devono esserci:

- `SUPABASE_URL`: URL base del progetto, senza `/rest/v1`;
- `SUPABASE_PUBLISHABLE_KEY`: publishable key Supabase. Non usare mai una secret o service-role key.

In **Settings → Pages**, la sorgente deve essere **GitHub Actions**. L'indirizzo del sito è mostrato nella stessa pagina.

Il codice e la chiave publishable sono pubblici. Le policy Row Level Security in `supabase-setup.sql` permettono di vedere le prenotazioni e consentono a ogni account di creare o annullare solo le proprie.

Le vecchie prenotazioni anonime create prima dell'introduzione degli account restano associate al browser originale; da lì possono ancora essere annullate. Le nuove prenotazioni sono legate all'account e restano accessibili dopo l'accesso da altri browser.
