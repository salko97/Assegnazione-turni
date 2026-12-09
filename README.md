# Prenota uno slot

Calendario web per prenotare gli slot dal lunedì al venerdì: 08:00–10:00, 10:00–13:00 e 13:00–16:30. Il sito viene pubblicato con GitHub Pages; Supabase conserva le prenotazioni condivise.

## Configurazione Supabase (una tantum)

1. Crea un progetto su [supabase.com](https://supabase.com/).
2. Nel progetto apri **SQL Editor**, incolla il contenuto di `supabase-setup.sql` ed eseguilo.
3. In **Authentication → Sign In / Providers**, abilita **Anonymous Sign-Ins**.
4. Copia l'URL del progetto e la **publishable key** (o la vecchia anon key) da **Project Settings → API Keys**. Non usare mai la `service_role` key.

## Pubblicazione su GitHub Pages

1. Nel repository apri **Settings → Secrets and variables → Actions → Variables**.
2. Aggiungi le variabili `SUPABASE_URL` e `SUPABASE_PUBLISHABLE_KEY` con i valori del progetto Supabase.
3. In **Settings → Pages**, seleziona **GitHub Actions** come sorgente.
4. Fai push sulla branch `main`. Il workflow pubblica il sito e lo aggiorna a ogni successivo push. L'indirizzo appare in **Settings → Pages**.

Il codice del sito è pubblico. URL e publishable key sono visibili anche agli utenti del browser: le policy Row Level Security in `supabase-setup.sql` sono quindi necessarie. Consentono a chiunque di vedere le prenotazioni, ma limitano la cancellazione al browser anonimo che ha creato la prenotazione. Il browser mantiene la propria identità anonima; cancellando i dati del browser o cambiando dispositivo, non sarà possibile annullare da quel dispositivo le prenotazioni precedenti.

Per provare in locale, crea `config.js` copiando `config.js.example` e inserisci URL e publishable key; `config.js` è ignorato da Git. Apri la cartella con un server statico locale.
