# Piano del progetto Olist Sales Analytics

Nov 24, 2026 · @ktoi

## Panoramica

In circa 5–6 settimane, lavorando 2–3 ore al giorno, costruisci un progetto completo da mettere su GitHub: dati grezzi di un e-commerce reale → database SQL → analisi e modelli in Python → dashboard Power BI → documentazione. È esattamente il flusso di lavoro di un Data Analyst o BI Specialist in azienda.

&#91;embedded content: flusso dei dati del progetto · 5 passaggi\]

I risultati di Python (segmenti clienti e previsione) tornano nel database, così Power BI legge tutto da un unico posto.

**Lo scenario.** Fai finta di essere l'analista appena assunto da Olist, un marketplace brasiliano. La direzione ti fa cinque domande. Tutto il progetto serve a rispondere a queste:

1. Come va il fatturato? Cresce? Quali sono i mesi forti e quelli deboli?
2. Quali categorie di prodotto e quali venditori portano più fatturato?
3. I ritardi nelle consegne peggiorano le recensioni? Di quanto?
4. Chi sono i clienti migliori e quanti rischiamo di perderne?
5. Quanto venderemo nei prossimi 3 mesi?

**Come usare questo piano.**

- Segui le fasi in ordine: ogni fase usa il risultato della precedente.
- Ogni mini step ha una casella: spuntala quando l'hai finito, così vedi a che punto sei.
- Alla fine di ogni fase fai un *commit* su GitHub (spiegato nella Fase 1). Un repository con tanti commit regolari mostra a chi lo guarda che hai lavorato con metodo.
- Quando qualcosa non funziona, copia il messaggio di errore esatto e cercalo su Google o chiedilo a me. Gli errori sono parte normale del lavoro, non un segno che stai sbagliando tutto.

**Calendario indicativo.**

| Settimana | Fasi | Risultato alla fine |
| --- | --- | --- |
| 1 | Fase 0, 1, 2 | Programmi installati, repo su GitHub, dati scaricati e capiti |
| 2 | Fase 3 | Database PostgreSQL con schema a stella |
| 3 | Fase 4, 5 | Analisi esplorativa e segmentazione clienti |
| 4 | Fase 6, 7 | Previsione vendite e analisi ritardi |
| 5 | Fase 8, 9 | Dashboard Power BI completa |
| 6 | Fase 10 | README, screenshot, post su LinkedIn |

Se ci metti di più non è un problema: conta che il risultato sia curato, non la velocità.

## Fase 0 – Preparare il computer

Prima di toccare i dati installi sei programmi, tutti gratuiti. Il piano presume Windows, perché Power BI Desktop esiste solo per Windows; se hai un Mac ti serve una macchina virtuale Windows (Parallels o UTM).

**0.1 Python** – il linguaggio con cui farai pulizia dati, analisi e modelli.

- [x] Vai su python.org → Downloads e scarica l'ultima versione 3.12 o 3.13.
- [x] Durante l'installazione spunta **"Add python.exe to PATH"** nella prima schermata. Se lo dimentichi, il comando `python` non funzionerà dal terminale.
- [x] Apri il *Prompt dei comandi* (tasto Windows → scrivi `cmd`) e scrivi `python --version`. Se vedi "Python 3.12.x" è tutto a posto.

**0.2 Visual Studio Code** – l'editor in cui scriverai codice Python, SQL e il README.

- [x] Scaricalo da code.visualstudio.com e installalo.
- [x] Apri VS Code → icona dei quadratini a sinistra (*Extensions*) → installa le estensioni **Python** e **Jupyter** (entrambe di Microsoft).

**0.3 Git** – il programma che tiene traccia delle versioni dei tuoi file e li carica su GitHub.

- [x] Scaricalo da git-scm.com e installalo lasciando le opzioni predefinite.
- [x] Nel Prompt dei comandi scrivi queste due righe, con il tuo nome e la mail che userai su GitHub (servono a firmare i tuoi commit):

```
git config --global user.name "Nome Cognome"
git config --global user.email "tua.mail@esempio.com"
```

**0.4 Account GitHub** – il sito dove pubblichi il progetto.

- [x] Registrati su github.com. Scegli uno username professionale (nome-cognome), perché finirà sul CV.
- [ ] Aggiungi foto e una bio di una riga, per esempio "Data Analyst | Python, SQL, Power BI | Udine".

**0.5 PostgreSQL e pgAdmin** – il database dove caricherai i dati, e il programma grafico per gestirlo.

- [x] Vai su postgresql.org → Download → Windows e scarica l'installer di EDB. Include già pgAdmin.
- [x] Durante l'installazione ti chiede una password per l'utente `postgres`: **scrivila da qualche parte**, ti servirà sempre. Lascia la porta 5432.
- [x] Alla fine può proporti *Stack Builder*: non serve, chiudilo.
- [x] Apri pgAdmin, clicca su *Servers → PostgreSQL*, inserisci la password. Se si apre senza errori, il database funziona.

**0.6 Power BI Desktop** – lo strumento per il modello dati e la dashboard.

- [x] Installalo dal **Microsoft Store** (cerca "Power BI Desktop"). Dallo Store si aggiorna da solo ogni mese.
- [x] Aprilo una volta: se chiede di accedere puoi chiudere la finestra, per lavorare in locale non serve un account.

**0.7 Account Kaggle** – il sito da cui scarichi il dataset.

- [x] Registrati su kaggle.com.
- [ ] Apri la pagina del dataset *Brazilian E-Commerce Public Dataset by Olist* e leggi la descrizione: è il primo contatto con i dati.

## Fase 1 – Creare il repository e la struttura

Un *repository* (repo) è la cartella del progetto, salvata su GitHub con tutta la storia delle modifiche. Alla fine di questa fase avrai il repo online, la struttura delle cartelle e un ambiente Python dedicato al progetto.

**1.1 Creare il repo su GitHub**

- [x] Su github.com clicca **+** in alto a destra → *New repository*.
- [x] Nome: `olist-sales-analytics`. Descrizione: "End-to-end sales analytics: SQL, Python, Power BI".
- [x] Seleziona **Public** (deve essere visibile ai recruiter).
- [x] Spunta *Add a README file*, scegli *.gitignore template: Python* e *License: MIT*. Clicca *Create repository*.

**1.2 Scaricare il repo sul computer (clone)**

- [x] Crea una cartella per i tuoi progetti, per esempio `C:\Users\<tuo-nome>\Progetti`.
- [x] Sulla pagina del repo clicca il pulsante verde **Code** e copia l'indirizzo HTTPS.
- [x] Nel Prompt dei comandi:

```
cd C:\Users\<tuo-nome>\Progetti
git clone https://github.com/<tuo-username>/olist-sales-analytics.git
cd olist-sales-analytics
code .
```

`cd` significa "entra nella cartella"; `code .` apre la cartella corrente in VS Code. La prima volta che fai un `push` (step 1.5) Git ti farà accedere a GitHub dal browser.

**1.3 Creare le cartelle**

- [x] In VS Code, nel pannello a sinistra, crea queste cartelle (icona "New Folder"): `data`, `sql`, `notebooks`, `src`, `powerbi`, `images`.
- [x] Git non salva le cartelle vuote: dentro ognuna crea un file vuoto chiamato `.gitkeep`. Lo cancellerai quando ci metterai file veri.
- [x] Apri il file `.gitignore` già presente e aggiungi in fondo:

```
# Dati: non caricare su GitHub
data/*.csv
!data/sample/*.csv

# Ambiente virtuale
.venv/

# Power BI: file di cache locali
**/.pbi/localSettings.json
**/.pbi/cache.abf
```

**1.4 Creare l'ambiente virtuale Python**

Un *ambiente virtuale* è una copia di Python solo per questo progetto: le librerie che installi qui non si mescolano con quelle di altri progetti.

- [x] In VS Code apri il terminale: menu *Terminal → New Terminal*.
- [x] Scrivi `python -m venv .venv` (crea l'ambiente nella cartella `.venv`).
- [x] Attivalo con `.venv\Scripts\activate`. Se funziona, all'inizio della riga compare `(.venv)`.
- [x] Se il terminale è PowerShell e ti dà un errore sugli *script disabilitati*, scrivi una volta `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`, conferma con `S`, e riprova.
- [x] Installa le librerie del progetto:

```
pip install pandas numpy matplotlib seaborn scikit-learn statsmodels prophet sqlalchemy psycopg2-binary kagglehub jupyter python-dotenv
```

- [x] Salva l'elenco nel file `requirements.txt` con `pip freeze > requirements.txt`. Chi clona il tuo repo potrà installare tutto con `pip install -r requirements.txt`.
- [x] In VS Code premi `Ctrl+Shift+P` → *Python: Select Interpreter* → scegli quello dentro `.venv`.

**1.5 Il primo commit**

Un *commit* è una "fotografia" dei file in un certo momento, con un messaggio che spiega cosa hai cambiato. Il *push* manda i commit su GitHub.

- [x] Nel terminale:

```
git add .
git commit -m "Struttura iniziale del progetto"
git push
```

- [x] Ricarica la pagina del repo su GitHub: devi vedere le cartelle e il `requirements.txt`. Non devi vedere `.venv`: se lo vedi, il `.gitignore` non è stato salvato prima del commit.

Da qui in poi, alla fine di ogni fase ripeti questi tre comandi con un messaggio che descrive il lavoro fatto (per esempio "Aggiunto schema a stella in SQL").

## Fase 2 – Scaricare i dati e capire le tabelle

Prima di analizzare qualcosa devi sapere cosa contiene ogni tabella e come le tabelle si collegano. È il passaggio che i principianti saltano e che poi costa giorni di errori.

**2.1 Scaricare i dati**

- [x] Crea il file `src/download_data.py` e incolla lo script con `kagglehub` che ti ho dato in chat (quello che scarica in cache e copia i CSV in `data/`).
- [x] Con l'ambiente virtuale attivo, dalla cartella principale lancia `python src/download_data.py`.
- [x] Controlla che in `data/` ci siano 9 file `.csv`.
- [x] Crea `data/README.md` con il link al dataset e le istruzioni per scaricarlo (il testo che ti ho dato in chat).
- [x] Lancia `git status`: i CSV **non** devono comparire nell'elenco. Se compaiono, ricontrolla il `.gitignore`.

**2.2 Conoscere le tabelle**

Questa è la mappa del dataset. I numeri di righe sono indicativi: controllali tu nello step 2.3.

| File | Cosa contiene | Righe (circa) | Chiave | Si collega a |
| --- | --- | --- | --- | --- |
| `olist_orders_dataset` | Un ordine per riga: stato, date di acquisto, spedizione, consegna, consegna stimata | 99.000 | `order_id` | clienti, righe, pagamenti, recensioni |
| `olist_order_items_dataset` | I prodotti dentro ogni ordine, con prezzo e costo di spedizione | 113.000 | `order_id` + `order_item_id` | ordini, prodotti, venditori |
| `olist_customers_dataset` | Il cliente di ogni ordine, con città e stato | 99.000 | `customer_id` | ordini |
| `olist_order_payments_dataset` | Come è stato pagato ogni ordine (carta, boleto, rate) | 104.000 | `order_id` + `payment_sequential` | ordini |
| `olist_order_reviews_dataset` | Voto da 1 a 5 e commento | 99.000 | `review_id` | ordini |
| `olist_products_dataset` | Categoria, peso, dimensioni dei prodotti | 33.000 | `product_id` | righe d'ordine |
| `olist_sellers_dataset` | Venditori con città e stato | 3.100 | `seller_id` | righe d'ordine |
| `olist_geolocation_dataset` | Coordinate per CAP (prime 5 cifre) | 1.000.000 | nessuna unica | clienti e venditori, tramite CAP |
| `product_category_name_translation` | Nomi delle categorie da portoghese a inglese | 71 | nome categoria | prodotti |

**Due trappole da conoscere subito.**

- `customer_id` **non** identifica una persona: ne viene creato uno nuovo per ogni ordine. La persona vera è `customer_unique_id`. Per contare clienti e clienti di ritorno (Fase 5) devi usare sempre `customer_unique_id`, altrimenti sembrerà che nessuno compri due volte.
- Il fatturato sta in `order_items` (colonne `price` e `freight_value`), non in `orders`. I pagamenti in `order_payments` includono anche le rate e a volte più metodi per lo stesso ordine: per il fatturato usa `order_items`.

**2.3 Primo sguardo con Python**

- [x] Crea il notebook `notebooks/01_primo_sguardo.ipynb` (in VS Code: *File → New File → Jupyter Notebook*). In alto a destra scegli il kernel `.venv`.
- [x] Nella prima cella carica una tabella:

```python
import pandas as pd

orders = pd.read_csv("../data/olist_orders_dataset.csv")
print(orders.shape)   # (righe, colonne)
orders.head()         # le prime 5 righe
```

- [x] Per ogni tabella guarda: `.shape` (quante righe e colonne), `.head()` (come sono fatti i dati), `.info()` (tipo di ogni colonna), `.isna().sum()` (quanti valori mancano per colonna).
- [x] Guarda i valori possibili dello stato ordine: `orders["order_status"].value_counts()`.
- [ ] Annota in una cella Markdown del notebook cosa hai notato. Esempi di cose che dovresti trovare: le date sono lette come testo; alcuni ordini non hanno data di consegna; alcune colonne dei prodotti hanno errori di battitura nel nome (`product_name_lenght`); le categorie sono in portoghese.
- [ ] Commit: `git add .`, `git commit -m "Download dati e primo sguardo"`, `git push`.

## Fase 3 – SQL: database e schema a stella

In questa fase porti i CSV in PostgreSQL e li riorganizzi in uno *schema a stella*, la forma che Power BI legge meglio. Il database avrà due zone: `raw` con i dati così come arrivano, e `dw` (*data warehouse*) con le tabelle pulite e organizzate. Tenerle separate è una pratica standard: se sbagli una trasformazione, i dati originali sono ancora lì.

**3.1 Creare il database**

- [ ] In pgAdmin: tasto destro su *Databases → Create → Database*, nome `olist`, *Save*.
- [ ] Tasto destro sul database `olist` → *Query Tool*. È la finestra dove scriverai ed eseguirai SQL (tasto F5 per eseguire).

**3.2 Caricare i CSV nello schema `raw`**

Caricarli con Python è più affidabile dell'importazione di pgAdmin, che dà spesso problemi di formato.

- [ ] Nella cartella principale crea un file `.env` con una sola riga: `PG_PASSWORD=la-tua-password`. Serve a non scrivere la password nel codice.
- [ ] Aggiungi `.env` al `.gitignore`. **Importante:** se la password finisce su GitHub, chiunque la vede.
- [ ] Crea `src/load_to_postgres.py`:

```python
import os
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

load_dotenv()  # legge il file .env
engine = create_engine(
    f"postgresql+psycopg2://postgres:{os.environ['PG_PASSWORD']}@localhost:5432/olist"
)
DATA_DIR = Path(__file__).resolve().parents[1] / "data"

with engine.begin() as conn:
    conn.execute(text("CREATE SCHEMA IF NOT EXISTS raw"))

for csv_file in sorted(DATA_DIR.glob("*.csv")):
    # olist_orders_dataset.csv -> orders
    table = csv_file.stem.replace("olist_", "").replace("_dataset", "")
    df = pd.read_csv(csv_file)
    df.to_sql(table, engine, schema="raw", if_exists="replace", index=False, chunksize=10_000)
    print(f"{table}: {len(df):,} righe caricate")
```

- [ ] Lancialo con `python src/load_to_postgres.py`. La tabella della geolocalizzazione impiega qualche minuto.
- [ ] In pgAdmin aggiorna (tasto destro su `olist` → *Refresh*) e controlla che in *Schemas → raw → Tables* ci siano 9 tabelle.

**3.3 Controlli di qualità**

In azienda nessuno si fida di un numero se prima non hai verificato i dati. Scrivi i controlli nel file `sql/01_controlli_qualita.sql`, con un commento (`-- ...`) sopra ogni query che spiega cosa controlla e cosa hai trovato.

- [ ] Conta le righe di ogni tabella e confrontale con quelle viste in Python.
- [ ] Cerca duplicati sulla chiave. Esempio:

```sql
-- Ci sono order_id duplicati in orders? Atteso: nessuna riga
SELECT order_id, COUNT(*)
FROM raw.orders
GROUP BY order_id
HAVING COUNT(*) > 1;
```

- [ ] Cerca *orfani*: righe d'ordine il cui ordine non esiste.

```sql
-- Righe d'ordine senza ordine corrispondente. Atteso: 0
SELECT COUNT(*)
FROM raw.order_items i
LEFT JOIN raw.orders o ON o.order_id = i.order_id
WHERE o.order_id IS NULL;
```

- [ ] Scrivi tu, sullo stesso modello: prodotti senza categoria, ordini consegnati senza data di consegna, ordini con più di una recensione, data minima e massima di acquisto.
- [ ] Conta gli ordini per mese. Vedrai che il 2016 ha pochissimi ordini e che dopo agosto 2018 i dati si interrompono. **Decisione da annotare:** per andamenti e previsioni userai il periodo gennaio 2017 – agosto 2018.

**3.4 Capire lo schema a stella**

Uno schema a stella ha al centro una o più *tabelle dei fatti* (gli eventi, con i numeri da sommare) e intorno le *dimensioni* (le descrizioni con cui filtri e raggruppi: chi, cosa, dove, quando). In Power BI questa forma rende le misure DAX semplici e veloci.

Il tuo modello avrà due tabelle dei fatti, perché alcune informazioni esistono per ordine e altre per prodotto:

| Tabella | Tipo | Una riga per | Colonne principali |
| --- | --- | --- | --- |
| `fact_orders` | Fatti | ordine | cliente, stato, data ordine, giorni di consegna, in ritardo sì/no, voto recensione |
| `fact_order_items` | Fatti | prodotto dentro un ordine | ordine, prodotto, venditore, cliente, data ordine, prezzo, spedizione |
| `dim_customer` | Dimensione | cliente reale | `customer_unique_id`, città, stato |
| `dim_product` | Dimensione | prodotto | `product_id`, categoria in inglese, peso |
| `dim_seller` | Dimensione | venditore | `seller_id`, città, stato |
| `dim_date` | Dimensione | giorno | data, anno, trimestre, mese, anno-mese, giorno della settimana |

Se metti il voto della recensione nella tabella per prodotto, un ordine con 3 prodotti conterebbe tre volte lo stesso voto: per questo esistono due tabelle dei fatti.

**3.5 Costruire lo schema `dw`**

Scrivi tutto in `sql/02_schema_stella.sql`, così puoi rilanciarlo da zero quando serve. Lo script inizia così:

```sql
DROP SCHEMA IF EXISTS dw CASCADE;  -- cancella e ricrea: lo script è ripetibile
CREATE SCHEMA dw;
```

- [ ] **dim\_date** – un giorno per riga, generato da PostgreSQL:

```sql
CREATE TABLE dw.dim_date AS
SELECT d::date                         AS date,
       EXTRACT(YEAR FROM d)::int       AS year,
       EXTRACT(QUARTER FROM d)::int    AS quarter,
       EXTRACT(MONTH FROM d)::int      AS month,
       TO_CHAR(d, 'YYYY-MM')           AS year_month,
       EXTRACT(ISODOW FROM d)::int     AS weekday   -- 1 = lunedì
FROM generate_series('2016-01-01'::date, '2018-12-31'::date, interval '1 day') AS d;
```

- [ ] **dim\_product** – con la categoria tradotta; dove manca metti "unknown":

```sql
CREATE TABLE dw.dim_product AS
SELECT p.product_id,
       COALESCE(t.product_category_name_english, 'unknown') AS category,
       p.product_weight_g AS weight_g
FROM raw.products p
LEFT JOIN raw.product_category_name_translation t
       ON t.product_category_name = p.product_category_name;
```

- [ ] **fact\_orders** – le date arrivano come testo e vanno convertite (`::timestamp`):

```sql
CREATE TABLE dw.fact_orders AS
SELECT o.order_id,
       c.customer_unique_id,
       o.order_status,
       o.order_purchase_timestamp::timestamp::date AS order_date,
       o.order_delivered_customer_date::timestamp::date
         - o.order_purchase_timestamp::timestamp::date AS delivery_days,
       CASE
         WHEN o.order_delivered_customer_date IS NULL THEN NULL
         WHEN o.order_delivered_customer_date::timestamp::date
              > o.order_estimated_delivery_date::timestamp::date THEN 1
         ELSE 0
       END AS is_late,
       r.review_score
FROM raw.orders o
JOIN raw.customers c ON c.customer_id = o.customer_id
LEFT JOIN (
    SELECT order_id, AVG(review_score) AS review_score
    FROM raw.order_reviews
    GROUP BY order_id
) r ON r.order_id = o.order_id;
```

- [ ] **fact\_order\_items** – scrivila tu: parti da `raw.order_items` e fai una `JOIN` con `dw.fact_orders` per prendere `customer_unique_id`, `order_date` e `order_status`. Tieni `price` e `freight_value`.
- [ ] **dim\_customer** – scrivila tu. Attenzione: lo stesso `customer_unique_id` compare in più righe di `raw.customers`. Usa `SELECT DISTINCT ON (customer_unique_id) ...` per tenerne una sola.
- [ ] **dim\_seller** – scrivila tu: `seller_id`, `seller_city`, `seller_state` da `raw.sellers`.
- [ ] Aggiungi le chiavi primarie, per esempio `ALTER TABLE dw.dim_product ADD PRIMARY KEY (product_id);`. Se il comando fallisce, hai dei duplicati: è un controllo gratuito.
- [ ] Verifica finale: il totale di `price` in `dw.fact_order_items` deve essere uguale a quello in `raw.order_items`. Se è diverso, qualche JOIN ha perso o duplicato righe.

**3.6 Query di analisi**

In `sql/03_query_analisi.sql` rispondi in SQL alle prime domande della direzione. Sono le query che ti chiederanno di scrivere ai colloqui tecnici.

- [ ] Fatturato e numero di ordini per mese (`GROUP BY` su `year_month`).
- [ ] Le 10 categorie con più fatturato.
- [ ] Percentuale di ordini in ritardo per stato del cliente.
- [ ] Voto medio delle recensioni con ritardo e senza ritardo.
- [ ] Fatturato cumulato mese per mese, con una *window function*:

```sql
SELECT d.year_month,
       SUM(i.price) AS revenue,
       SUM(SUM(i.price)) OVER (ORDER BY d.year_month) AS revenue_cumulative
FROM dw.fact_order_items i
JOIN dw.dim_date d ON d.date = i.order_date
GROUP BY d.year_month
ORDER BY d.year_month;
```

- [ ] Commit: "Database PostgreSQL e schema a stella".

## Fase 4 – Python: analisi esplorativa

L'analisi esplorativa (EDA, *Exploratory Data Analysis*) serve a conoscere i dati con grafici e numeri semplici prima di costruire modelli. L'obiettivo non è fare tanti grafici, ma trovare 5–6 fatti interessanti e scriverli in parole.

**4.1 Collegare Python al database**

- [ ] Crea `src/db.py`, così tutti i notebook usano la stessa connessione:

```python
import os

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine

load_dotenv()

def get_engine():
    return create_engine(
        f"postgresql+psycopg2://postgres:{os.environ['PG_PASSWORD']}@localhost:5432/olist"
    )

def query(sql: str) -> pd.DataFrame:
    """Esegue una query e restituisce un DataFrame."""
    return pd.read_sql(sql, get_engine())
```

- [ ] Crea `notebooks/02_analisi_esplorativa.ipynb`. Nella prima cella:

```python
import sys
sys.path.append("..")          # permette di importare da src/
from src.db import query

import matplotlib.pyplot as plt
import seaborn as sns

orders = query("SELECT * FROM dw.fact_orders")
items  = query("SELECT * FROM dw.fact_order_items")
```

**4.2 Struttura del notebook**

Organizza il notebook in sezioni con titoli Markdown (`## Andamento delle vendite`, ecc.). Ogni grafico segue sempre lo stesso schema in tre celle: una domanda in Markdown, il codice del grafico, la risposta in Markdown con un numero. Esempio di risposta: "Il fatturato di novembre 2017 è il 50% più alto di ottobre: è l'effetto Black Friday" (con il numero vero che trovi tu).

**4.3 Le analisi da fare**

- [ ] **Andamento nel tempo** – grafico a linee del fatturato e del numero di ordini per mese, da gennaio 2017 ad agosto 2018. Cerca crescita, stagionalità, picchi.
- [ ] **Valore medio dell'ordine** – fatturato diviso numero di ordini, per mese. È stabile o cambia?
- [ ] **Categorie** – grafico a barre orizzontali delle 15 categorie con più fatturato, ordinate dalla più grande.
- [ ] **Concentrazione dei venditori** – ordina i venditori per fatturato e calcola che quota di fatturato fa il primo 20%. È l'analisi di Pareto: la rifarai in Power BI.
- [ ] **Geografia** – ordini e fatturato per stato del cliente. San Paolo (SP) dominerà: chiediti se è una sorpresa.
- [ ] **Consegne** – istogramma dei giorni di consegna e percentuale di ordini in ritardo.
- [ ] **Recensioni** – distribuzione dei voti da 1 a 5. Quanti 1 ci sono rispetto ai 5?

**4.4 Regole per grafici puliti**

- Ogni grafico ha un titolo che dice il risultato, non l'argomento: "Le vendite sono raddoppiate nel 2018" invece di "Vendite per mese".
- Assi con nome e unità di misura (per esempio "Fatturato (R$)": la valuta è il real brasiliano).
- Barre ordinate per valore, mai in ordine alfabetico.
- Un solo colore, tranne quando vuoi evidenziare un elemento.

**4.5 Chiudere la fase**

- [ ] Salva i 3–4 grafici migliori in `images/` con `plt.savefig("../images/nome.png", dpi=150, bbox_inches="tight")`. Ti serviranno per il README.
- [ ] In fondo al notebook scrivi una sezione **Conclusioni** con 5 punti, ognuno con un numero.
- [ ] Prima del commit fai *Restart Kernel → Run All*: il notebook deve funzionare dall'inizio alla fine senza errori. Su GitHub il notebook si vede con i grafici, quindi salvalo con gli output.
- [ ] Commit: "Analisi esplorativa".

## Fase 5 – Segmentazione clienti (RFM + K-Means)

Qui rispondi alla domanda 4: chi sono i clienti migliori e quanti rischiamo di perderne. Usi due metodi: l'RFM, che il marketing capisce subito, e il K-Means, che mostra le tue competenze di machine learning.

**5.1 Cos'è l'RFM**

Per ogni cliente calcoli tre numeri:

- **R – Recency:** quanti giorni sono passati dall'ultimo acquisto. Pochi giorni = cliente attivo.
- **F – Frequency:** quanti ordini ha fatto in totale.
- **M – Monetary:** quanto ha speso in totale.

Poi trasformi ogni numero in un punteggio da 1 a 5 e combini i punteggi in segmenti con un nome, come "Campioni" o "A rischio".

**5.2 Calcolare R, F e M**

- [ ] Crea `notebooks/03_segmentazione_clienti.ipynb`.
- [ ] Usa solo gli ordini con stato `delivered`: un ordine cancellato non è un acquisto.
- [ ] Calcola la tabella RFM. Come "oggi" usa il giorno dopo l'ultimo ordine del dataset, perché i dati finiscono nel 2018:

```python
sales = query("""
    SELECT i.customer_unique_id, i.order_id, i.order_date,
           i.price + i.freight_value AS amount
    FROM dw.fact_order_items i
    WHERE i.order_status = 'delivered'
""")
sales["order_date"] = pd.to_datetime(sales["order_date"])
oggi = sales["order_date"].max() + pd.Timedelta(days=1)

rfm = sales.groupby("customer_unique_id").agg(
    recency=("order_date", lambda d: (oggi - d.max()).days),
    frequency=("order_id", "nunique"),
    monetary=("amount", "sum"),
)
rfm.describe()
```

- [ ] Guarda la distribuzione di `frequency`. Scoprirai che circa il 97% dei clienti ha comprato una volta sola. **Questo è già un insight importante per la direzione:** l'azienda quasi non ha clienti di ritorno. Scrivilo nel notebook.

**5.3 Punteggi e segmenti**

- [ ] Punteggio R e M da 1 a 5 con i quintili (`pd.qcut(..., 5, labels=...)`). Per R il punteggio va al contrario: pochi giorni = 5.
- [ ] Per F i quintili non funzionano, perché quasi tutti hanno 1. Usa tre fasce fisse: 1 ordine, 2 ordini, 3 o più.
- [ ] Definisci i segmenti con regole semplici e scrivile in una tabella Markdown nel notebook. Un esempio da cui partire:

| Segmento | Regola | Cosa significa |
| --- | --- | --- |
| Campioni | F ≥ 2 e R ≥ 4 | Comprano spesso e di recente |
| Fedeli | F ≥ 2 e R < 4 | Clienti di ritorno, ma non recenti |
| Nuovi ad alto valore | F = 1, R ≥ 4, M ≥ 4 | Primo acquisto recente e grande: da far tornare |
| Nuovi | F = 1 e R ≥ 4 | Primo acquisto recente |
| A rischio | F = 1, R = 2 o 3 | Un solo acquisto, mesi fa |
| Persi | F = 1 e R = 1 | Un solo acquisto, molto tempo fa |

- [ ] Per ogni segmento calcola numero di clienti, percentuale sul totale e fatturato totale. Fanne un grafico a barre.

**5.4 K-Means**

Il K-Means raggruppa i clienti in base alla somiglianza, senza regole scritte da te. Serve a vedere se emergono gruppi che l'RFM non mostra.

- [ ] Prepara i dati: applica il logaritmo a `monetary` (`np.log1p`), perché pochi clienti spendono moltissimo e schiaccerebbero tutti gli altri.
- [ ] Standardizza le colonne con `StandardScaler` di scikit-learn. Senza questo passo, la colonna con i numeri più grandi (i giorni di recency) conterebbe più delle altre.
- [ ] Prova k da 2 a 8 e per ognuno calcola inerzia (*metodo del gomito*) e *silhouette score*. Scegli k guardando entrambi i grafici, e scrivi perché.
- [ ] Per ogni cluster calcola la media di R, F e M nei valori originali (non standardizzati) e dagli un nome comprensibile.
- [ ] Confronta i cluster con i segmenti RFM: in cosa coincidono, in cosa differiscono? Due o tre frasi bastano.

**5.5 Salvare i risultati per Power BI**

- [ ] Salva una tabella con un cliente per riga, i suoi valori R, F, M, il segmento e il cluster:

```python
rfm.reset_index().to_sql("customer_segments", get_engine(), schema="dw",
                         if_exists="replace", index=False)
```

(ricordati `from src.db import get_engine`).

- [ ] Scrivi le conclusioni: quanti clienti per segmento, quanto fatturato fanno, e una proposta concreta (per esempio "un'email con sconto ai Nuovi ad alto valore entro 30 giorni dal primo acquisto").
- [ ] Commit: "Segmentazione clienti RFM e K-Means".

## Fase 6 – Previsione delle vendite

Rispondi alla domanda 5: quanto venderemo nei prossimi 3 mesi. La cosa che distingue un buon analista non è il modello più complicato, ma dimostrare che il modello funziona meglio di una regola semplice.

**6.1 Preparare la serie**

- [ ] Crea `notebooks/04_previsione_vendite.ipynb`.
- [ ] Calcola il fatturato **giornaliero** (ordini consegnati, da gennaio 2017 ad agosto 2018). Usi i giorni e non i mesi perché 20 mesi sono troppo pochi per un modello, mentre circa 600 giorni bastano.
- [ ] Controlla che non manchino giorni: se un giorno non ha vendite deve esserci con valore 0, non mancare. Usa `asfreq("D", fill_value=0)` dopo aver messo la data come indice.
- [ ] Fai il grafico della serie. Noterai il picco del Black Friday (24 novembre 2017) e la differenza tra giorni feriali e weekend.

**6.2 Dividere in training e test**

Per sapere se un modello prevede bene, lo addestri sui dati vecchi e lo provi su dati che non ha mai visto.

- [ ] **Training:** gennaio 2017 – maggio 2018. **Test:** giugno – agosto 2018 (gli ultimi 3 mesi).
- [ ] Non mescolare mai le righe a caso, come si fa in altri problemi di ML: con il tempo il test deve stare sempre *dopo* il training.

**6.3 I modelli di confronto (baseline)**

- [ ] **Baseline 1 – media:** prevedi per ogni giorno del test la media giornaliera degli ultimi 3 mesi di training.
- [ ] **Baseline 2 – stagionale settimanale:** ogni giorno del test vale come lo stesso giorno della settimana nell'ultima settimana di training.

**6.4 Il modello Prophet**

Prophet è una libreria di Meta pensata per serie aziendali: gestisce da sola tendenza, stagionalità settimanale e giorni speciali.

```python
from prophet import Prophet

train_df = train.reset_index().rename(columns={"order_date": "ds", "revenue": "y"})

black_friday = pd.DataFrame({
    "holiday": "black_friday",
    "ds": pd.to_datetime(["2017-11-24", "2018-11-23"]),
    "lower_window": -1,
    "upper_window": 3,   # l'effetto dura qualche giorno
})

model = Prophet(holidays=black_friday, weekly_seasonality=True, yearly_seasonality=False)
model.fit(train_df)

future = model.make_future_dataframe(periods=len(test))
forecast = model.predict(future)
```

- [ ] La stagionalità annuale è spenta perché con meno di due anni di dati il modello non può impararla bene. Scrivilo nel notebook: spiegare un limite è un punto a favore.
- [ ] Guarda i componenti con `model.plot_components(forecast)`: tendenza e andamento nella settimana.

**6.5 Valutare**

- [ ] Somma previsioni e valori reali per **mese** sul periodo di test e calcola per ogni modello:
  - **MAE** (*errore assoluto medio*): di quanti R$ sbaglia in media al mese.
  - **MAPE** (*errore percentuale medio*): di quanti punti percentuali sbaglia in media.
- [ ] Metti i risultati in una tabella: modello, MAE, MAPE. Se Prophet non batte le baseline, scrivilo onestamente e spiega perché potrebbe essere: è un risultato valido.
- [ ] Grafico finale: valori reali del test e previsioni dei tre modelli sullo stesso grafico.

**6.6 Previsione finale e salvataggio**

- [ ] Riaddestra il modello migliore su **tutti** i dati fino ad agosto 2018 e prevedi settembre – novembre 2018.
- [ ] Salva in `dw.sales_forecast` le colonne: data, previsione, limite inferiore e superiore (in Prophet: `yhat`, `yhat_lower`, `yhat_upper`). In Power BI le mostrerai come linea tratteggiata con una banda di incertezza.
- [ ] Commit: "Previsione vendite".

## Fase 7 – Ritardi di consegna e recensioni

Rispondi alla domanda 3: i ritardi peggiorano le recensioni, e di quanto? È l'analisi tipica da Business Analyst: un problema operativo (logistica) tradotto in un effetto sul cliente e poi in una proposta.

**7.1 Aggiungere i giorni di ritardo**

Sapere solo "in ritardo sì/no" non basta: un giorno di ritardo e due settimane non sono la stessa cosa.

- [ ] Torna a `sql/02_schema_stella.sql` e aggiungi a `fact_orders` una colonna `days_late` = data di consegna – data stimata (negativa se l'ordine è arrivato prima). Rilancia lo script. Tornare indietro a migliorare il modello dati è normale.

**7.2 Confronto semplice**

- [ ] Crea `notebooks/05_ritardi_recensioni.ipynb` e carica gli ordini consegnati con voto.
- [ ] Voto medio e percentuale di voti 1 per ordini puntuali e in ritardo. Mettili in una tabellina.
- [ ] Dividi gli ordini in fasce di ritardo: in anticipo, puntuale, 1–3 giorni, 4–7, 8–14, oltre 14. Calcola il voto medio per fascia e fanne un grafico a barre. Dovresti vedere il voto scendere a ogni fascia.

**7.3 È una differenza vera?**

Una differenza tra due medie potrebbe essere dovuta al caso. Un *test statistico* dice quanto è probabile.

- [ ] Usa il test di Mann-Whitney (`scipy.stats.mannwhitneyu`) tra voti puntuali e in ritardo. Si usa questo e non il t-test perché il voto va da 1 a 5 e non ha una distribuzione normale.
- [ ] Se il *p-value* è minore di 0,05, la differenza è statisticamente significativa. Con circa 95.000 ordini lo sarà quasi sicuramente: per questo conta soprattutto *quanto* è grande la differenza, non solo che esista.

**7.4 Regressione: tenere conto di altri fattori**

Gli ordini in ritardo potrebbero essere anche quelli più lontani o più costosi. La regressione stima l'effetto del ritardo *a parità* degli altri fattori.

- [ ] Con statsmodels:

```python
import statsmodels.formula.api as smf

modello = smf.ols("review_score ~ is_late + delivery_days + freight + n_items", data=df).fit()
print(modello.summary())
```

(`freight` e `n_items` li calcoli tu da `fact_order_items`, sommando per ordine).

- [ ] Leggi il coefficiente di `is_late`: è quante stelle in meno ha in media un ordine in ritardo, a parità delle altre variabili. Scrivilo in una frase.
- [ ] Aggiungi una nota: la regressione mostra un'associazione, non prova da sola la causa. Qui però la spiegazione causale è molto plausibile, e lo puoi dire.

**7.5 Dove intervenire**

- [ ] Percentuale di ritardi per stato del cliente: dove si concentrano?
- [ ] Percentuale di ritardi per venditore (solo venditori con almeno 50 ordini): ci sono venditori che causano molti ritardi?
- [ ] Scrivi una proposta con un numero, per esempio: "Se i ritardi scendessero dall'8% al 4%, il voto medio salirebbe di circa X stelle" (calcola X con il coefficiente della regressione).
- [ ] Commit: "Analisi ritardi e recensioni".

## Fase 8 – Power BI: dati, modello e misure DAX

Prima di disegnare qualsiasi grafico costruisci il *modello semantico*: tabelle, relazioni e misure. È la parte che distingue un BI Specialist da chi "sa fare grafici", ed è quella su cui fanno domande ai colloqui.

**8.1 Creare il file nel formato giusto**

- [ ] Apri Power BI Desktop. Vai su *File → Opzioni e impostazioni → Opzioni → Funzionalità in anteprima*: se trovi "Salvataggio come progetto Power BI (.pbip)" e "Formato TMDL", attivali e riavvia. Nelle versioni più recenti potrebbero essere già attivi di default.
- [ ] *File → Salva con nome* → scegli la cartella `powerbi/` del progetto → tipo **Progetto Power BI (\*.pbip)** → nome `olist_sales`. Power BI crea alcune cartelle di file di testo: sono quelle che vanno su GitHub, e mostrano le tue misure DAX riga per riga.

**8.2 Collegarsi a PostgreSQL**

- [ ] *Home → Recupera dati → Altro → Database PostgreSQL*.
- [ ] Server: `localhost`. Database: `olist`. Modalità: **Importa**. *Importa* copia i dati dentro Power BI ed è veloce; *DirectQuery* interroga il database a ogni clic, e serve solo per dati enormi o in tempo reale.
- [ ] Credenziali: scheda *Database*, utente `postgres` e la tua password. Se compare un avviso sulla crittografia, conferma con OK: è normale in locale.
- [ ] Nel navigatore seleziona tutte le tabelle dello schema `dw`: le quattro `dim_`, le due `fact_`, `customer_segments` e `sales_forecast`. Clicca **Trasforma dati** (non *Carica*): si apre Power Query.
- [ ] Se la connessione non funziona: esporta le tabelle `dw` in CSV con Python e caricale con *Recupera dati → Testo/CSV*. Il resto del piano non cambia.

**8.3 Power Query: sistemare tipi e nomi**

Power Query è l'editor che prepara i dati prima che entrino nel modello. Ogni operazione viene registrata in *Passaggi applicati* a destra, e si ripete da sola a ogni aggiornamento.

- [ ] Per ogni tabella controlla l'icona del tipo accanto al nome di ogni colonna: date come *Data*, importi come *Numero decimale fisso*, ID come *Testo*.
- [ ] Togli le colonne che non userai (tasto destro → *Rimuovi*). Un modello più leggero è più veloce.
- [ ] Porta il segmento dentro `dim_customer`: seleziona `dim_customer` → *Home → Unisci query* → tabella `customer_segments`, colonna `customer_unique_id` in entrambe → OK. Poi clicca l'icona con le frecce sulla nuova colonna e tieni solo `segment`, `cluster` e `frequency` (ti servirà nella Fase 9.5).
- [ ] Su `customer_segments`: tasto destro → deseleziona *Abilita caricamento*. I suoi dati ora vivono in `dim_customer`.
- [ ] *Home → Chiudi e applica*.

**8.4 Le relazioni**

- [ ] Vai nella *Vista modello* (terza icona a sinistra). Power BI potrebbe aver creato relazioni da solo: controllale tutte, eliminando quelle sbagliate.
- [ ] Crea queste relazioni trascinando la colonna da una tabella all'altra. Tutte devono essere **molti-a-uno** (dal fatto alla dimensione) con **direzione del filtro singola**:

| Da (molti) | A (uno) |
| --- | --- |
| `fact_order_items[product_id]` | `dim_product[product_id]` |
| `fact_order_items[seller_id]` | `dim_seller[seller_id]` |
| `fact_order_items[customer_unique_id]` | `dim_customer[customer_unique_id]` |
| `fact_order_items[order_date]` | `dim_date[date]` |
| `fact_orders[customer_unique_id]` | `dim_customer[customer_unique_id]` |
| `fact_orders[order_date]` | `dim_date[date]` |
| `sales_forecast[date]` | `dim_date[date]` |

- [ ] Non collegare direttamente `fact_orders` e `fact_order_items`: comunicano attraverso le dimensioni in comune (cliente e data). Collegare due tabelle dei fatti crea ambiguità e numeri sbagliati.
- [ ] Disponi le tabelle a stella: fatti al centro, dimensioni intorno. Fai uno screenshot di questa vista: andrà nel README.

**8.5 Tabella date e pulizia del modello**

- [ ] Seleziona `dim_date` → *Strumenti tabella → Contrassegna come tabella data* → colonna `date`. Senza questo passo le funzioni di *time intelligence* (anno precedente, da inizio anno) non funzionano correttamente.
- [ ] Nelle tabelle dei fatti nascondi le colonne chiave (tasto destro → *Nascondi nella visualizzazione report*): chi usa il report deve filtrare dalle dimensioni, non dagli ID.

**8.6 Le misure DAX**

Una *misura* è un calcolo che Power BI rifà ogni volta che cambi filtro. Usa sempre misure esplicite invece di trascinare colonne nei grafici: sono riutilizzabili e controllabili.

- [ ] Crea una tabella che contiene solo le misure: *Home → Immetti dati* → nome `_Misure` → *Carica*. Il trattino basso la mette in cima all'elenco.
- [ ] Selezionala e crea le misure con *Nuova misura*, una alla volta:

```
Fatturato =
CALCULATE ( SUM ( fact_order_items[price] ), fact_order_items[order_status] = "delivered" )

Ordini =
CALCULATE ( DISTINCTCOUNT ( fact_order_items[order_id] ), fact_order_items[order_status] = "delivered" )

Valore medio ordine = DIVIDE ( [Fatturato], [Ordini] )

Fatturato AP = CALCULATE ( [Fatturato], SAMEPERIODLASTYEAR ( dim_date[date] ) )

Crescita YoY % = DIVIDE ( [Fatturato] - [Fatturato AP], [Fatturato AP] )

Fatturato da inizio anno = TOTALYTD ( [Fatturato], dim_date[date] )

Clienti = DISTINCTCOUNT ( fact_order_items[customer_unique_id] )

% Ordini in ritardo =
DIVIDE (
    CALCULATE ( COUNTROWS ( fact_orders ), fact_orders[is_late] = 1 ),
    CALCULATE ( COUNTROWS ( fact_orders ), NOT ISBLANK ( fact_orders[is_late] ) )
)

Voto medio = AVERAGE ( fact_orders[review_score] )

Giorni medi di consegna = AVERAGE ( fact_orders[delivery_days] )

Previsione fatturato = SUM ( sales_forecast[yhat] )
```

- [ ] Cosa fanno le funzioni nuove: `CALCULATE` cambia il filtro di un calcolo; `DIVIDE` divide senza dare errore quando il denominatore è zero; `SAMEPERIODLASTYEAR` sposta il periodo indietro di un anno; `TOTALYTD` somma da inizio anno fino alla data corrente.
- [ ] Imposta il formato di ogni misura (scheda *Strumenti misura*): valuta per gli importi, percentuale per YoY e ritardi, una cifra decimale per voto e giorni.
- [ ] **Controllo obbligatorio:** metti `Fatturato` e `Ordini` in una tabella per anno e confrontali con una query SQL della Fase 3.6 con lo stesso filtro (solo `order_status = 'delivered'`). Devono coincidere. Se non coincidono, c'è un errore in una relazione o in un filtro.
- [ ] Salva e fai il commit: "Modello Power BI e misure DAX".

## Fase 9 – Power BI: le quattro pagine del report

Ora costruisci il report che la direzione aprirà. Ogni pagina risponde a una o due delle domande iniziali, e chi la guarda deve capire il messaggio principale in 5 secondi.

**9.1 Impostazioni comuni a tutte le pagine**

- [ ] Scegli un tema sobrio: *Visualizza → Temi*. Massimo 2–3 colori, più un colore di evidenza.
- [ ] Stessa struttura su ogni pagina: titolo in alto a sinistra, riga di schede KPI sotto il titolo, filtri (*filtri dei dati* o *slicer*) in una fascia in alto o a sinistra, grafici sotto.
- [ ] Rendi i filtri di anno e stato del cliente uguali su tutte le pagine: *Visualizza → Sincronizza filtri dei dati*.
- [ ] Allinea gli oggetti con *Formato → Allinea* e *Distribuisci*. Spazi regolari danno subito un aspetto professionale.

**9.2 Pagina 1 – Panoramica (domande 1 e 5)**

- [ ] Schede KPI: Fatturato, Ordini, Valore medio ordine, Crescita YoY %, Voto medio.
- [ ] Grafico a linee: asse X `dim_date[year_month]`, valori `Fatturato` e `Previsione fatturato`. Formatta la previsione come linea tratteggiata, così si distingue dai dati reali.
- [ ] Grafico a colonne del fatturato per giorno della settimana.
- [ ] Una casella di testo con una frase di sintesi, per esempio "Fatturato +X% nel 2018; picco a novembre 2017 per il Black Friday" (con i numeri veri).

**9.3 Pagina 2 – Prodotti e venditori (domanda 2)**

- [ ] Barre orizzontali: le 10 categorie con più fatturato. In *Filtri su questo oggetto visivo* usa il filtro *N superiori* = 10 per `Fatturato`.
- [ ] Matrice con categoria, Fatturato, Ordini, Valore medio ordine, Voto medio. Aggiungi la *formattazione condizionale* (barre di dati sul fatturato, colori sul voto).
- [ ] Grafico di Pareto sui venditori. Prima crea questa misura, che calcola la quota cumulata di fatturato:

```
% Cumulata fatturato =
VAR FatturatoCorrente = [Fatturato]
VAR Totale = CALCULATE ( [Fatturato], ALLSELECTED ( dim_seller ) )
VAR Cumulato =
    SUMX (
        FILTER ( ALLSELECTED ( dim_seller ), [Fatturato] >= FatturatoCorrente ),
        [Fatturato]
    )
RETURN DIVIDE ( Cumulato, Totale )
```

- [ ] Usa il *grafico a linee e istogramma*: venditori sull'asse X ordinati per fatturato, `Fatturato` come colonne, `% Cumulata fatturato` come linea. Aggiungi una linea costante all'80% dal riquadro *Analisi*.

**9.4 Pagina 3 – Logistica (domanda 3)**

- [ ] Schede KPI: % Ordini in ritardo, Giorni medi di consegna, Voto medio.
- [ ] Grafico a linee: `% Ordini in ritardo` per mese.
- [ ] Barre: voto medio per fascia di ritardo. Ti serve la colonna con la fascia: aggiungila in `fact_orders` nello script SQL (con un `CASE WHEN` su `days_late`, come nella Fase 7) e aggiorna i dati in Power BI con *Home → Aggiorna*.
- [ ] Ritardi per stato: barre ordinate per % in ritardo. Se vuoi una mappa, usa l'oggetto visivo *Azure Maps* con la categoria dati *Stato o provincia* e una colonna nel formato "SP, Brazil", altrimenti la mappa potrebbe confondere gli stati brasiliani con altri luoghi.

**9.5 Pagina 4 – Clienti (domanda 4)**

- [ ] Scheda: percentuale di clienti con più di un ordine (la crei tu come misura, con `CALCULATE` e un filtro su `frequency`).
- [ ] Barre: numero di clienti per segmento, ordinate dal più grande.
- [ ] Barre: fatturato per segmento. Messe accanto alle precedenti, mostrano quali segmenti valgono più di quanto pesano.
- [ ] Tabella con i segmenti e la regola che li definisce, così chi legge capisce cosa significa ogni nome.

**9.6 Rifiniture e controllo**

- [ ] Clicca su un elemento di ogni grafico e verifica che gli altri grafici si filtrino in modo sensato. Dove non serve, disattiva l'interazione: *Formato → Modifica interazioni*.
- [ ] Personalizza le *descrizioni comando* (i riquadri che compaiono passando col mouse) aggiungendo una misura utile, per esempio il voto medio sul grafico delle categorie.
- [ ] Rinomina gli assi e i titoli dei grafici in italiano o inglese (scegline una e usala ovunque), senza nomi tecnici come `dim_date[year_month]`.
- [ ] Ricontrolla 2–3 numeri a caso con SQL.
- [ ] Fai uno screenshot di ogni pagina e salvali in `images/` (per esempio `pbi_01_panoramica.png`).
- [ ] Registra una GIF di 15–20 secondi in cui usi i filtri, con un programma gratuito come ScreenToGif. Nel README fa più effetto di dieci screenshot.
- [ ] Commit: "Report Power BI completo".

## Fase 10 – README, pubblicazione e LinkedIn

Un recruiter dedica al tuo repo uno o due minuti, e legge quasi solo il README. In questa fase trasformi il lavoro fatto in qualcosa che si capisce in quel tempo.

**10.1 Scrivere il README principale**

- [ ] Sostituisci il `README.md` nella cartella principale. Scrivilo in inglese, oppure in inglese con una sezione in italiano. Usa questa struttura:

```markdown
# Olist Sales Analytics – SQL, Python, Power BI

![Dashboard](images/dashboard.gif)

## Business problem
Two or three sentences: who the company is and the five questions management asked.

## Key insights
- Revenue grew X% from 2017 to 2018, with a peak on Black Friday.
- The top 20% of sellers generate X% of revenue.
- Late orders score X stars lower on average.
- X% of customers never buy a second time.
- Forecast: R$ X for Sep–Nov 2018 (MAPE X%).

## Recommendations
Two or three concrete actions with the number that justifies them.

## Approach
The pipeline in short: Kaggle → PostgreSQL (star schema) → Python (EDA, RFM, K-Means, Prophet) → Power BI.

## Data model
![Star schema](images/data_model.png)

## Repository structure
(the folder tree, with one line per folder)

## How to reproduce
1. pip install -r requirements.txt
2. python src/download_data.py
3. python src/load_to_postgres.py
4. Run sql/02_schema_stella.sql
5. Run the notebooks in order
6. Open powerbi/olist_sales.pbip

## Tools
Python (pandas, scikit-learn, Prophet, statsmodels) · PostgreSQL · Power BI (DAX, Power Query)
```

- [ ] Gli insight sono la parte più importante: ognuno ha un numero vero, preso dai tuoi notebook.
- [ ] Controlla l'anteprima del README su GitHub: le immagini si vedono? I link funzionano?

**10.2 Pulizia finale del repo**

- [ ] Cancella i file `.gitkeep` dalle cartelle che ora contengono file.
- [ ] Rilancia ogni notebook con *Restart Kernel → Run All*.
- [ ] Crea un ambiente virtuale nuovo, installa da `requirements.txt` e verifica che tutto funzioni: è la prova che chiunque può riprodurre il progetto.
- [ ] Verifica che `.env` non sia mai finito su GitHub: cerca il file nella pagina del repo. Se c'è, cambia subito la password di PostgreSQL.
- [ ] Su GitHub, nella colonna destra del repo, clicca l'ingranaggio accanto ad *About* e aggiungi descrizione e *topics*: `data-analysis`, `power-bi`, `sql`, `python`, `machine-learning`.

**10.3 Il profilo GitHub**

- [ ] Crea un repository con lo stesso nome del tuo username: il suo README diventa la pagina iniziale del profilo. Scrivi 3–4 righe su di te, le competenze e il link a questo progetto.
- [ ] Fissa questo progetto in cima al profilo: *Customize your pins*.

**10.4 LinkedIn e CV**

- [ ] Scrivi un post breve: il problema in una frase, 2–3 risultati con numeri, la GIF della dashboard, il link al repo. Parla di cosa hai scoperto, non solo degli strumenti che hai usato.
- [ ] Aggiungi il progetto nella sezione *Progetti* di LinkedIn e nel CV, con una riga sola. Esempio: "Analisi end-to-end di 100.000 ordini e-commerce: schema a stella in PostgreSQL, segmentazione RFM e previsione vendite in Python, dashboard Power BI a 4 pagine."

**10.5 Prepararsi a parlarne**

Ai colloqui ti chiederanno di raccontare il progetto. Preparati a rispondere a voce, in due minuti, a queste domande:

- [ ] Perché hai usato due tabelle dei fatti invece di una?
- [ ] Che differenza c'è tra una misura e una colonna calcolata in Power BI?
- [ ] Come hai verificato che i numeri della dashboard fossero giusti?
- [ ] Perché hai confrontato Prophet con modelli semplici?
- [ ] Qual è il risultato più utile per l'azienda, e cosa le consiglieresti di fare?

## Checklist finale e glossario

A progetto finito, il repository contiene questi file. Usa la tabella come controllo prima di pubblicare il post.

| File | Fase | Cosa dimostra |
| --- | --- | --- |
| `README.md` | 10 | Saper comunicare risultati e raccomandazioni |
| `requirements.txt`, `.gitignore` | 1 | Progetto ordinato e riproducibile |
| `data/README.md` | 2 | Gestione corretta dei dati |
| `src/download_data.py`, `src/load_to_postgres.py`, `src/db.py` | 2–4 | Automazione del flusso dei dati |
| `sql/01_controlli_qualita.sql` | 3 | Controllo della qualità dei dati |
| `sql/02_schema_stella.sql` | 3 | Modellazione dati (schema a stella) |
| `sql/03_query_analisi.sql` | 3 | SQL analitico, *window function* |
| `notebooks/01_primo_sguardo.ipynb` | 2 | Esplorazione iniziale |
| `notebooks/02_analisi_esplorativa.ipynb` | 4 | EDA e visualizzazione |
| `notebooks/03_segmentazione_clienti.ipynb` | 5 | RFM e clustering |
| `notebooks/04_previsione_vendite.ipynb` | 6 | Serie temporali e valutazione dei modelli |
| `notebooks/05_ritardi_recensioni.ipynb` | 7 | Test statistici e regressione |
| `powerbi/olist_sales.pbip` (+ cartelle) | 8–9 | Modello semantico, DAX, report |
| `images/` | 4, 9 | Grafici, screenshot, GIF |

**Glossario**

| Termine | Significato |
| --- | --- |
| Baseline | Un modello semplicissimo usato come termine di confronto |
| Cardinalità | In Power BI, il tipo di relazione: uno-a-molti, uno-a-uno, molti-a-molti |
| Commit / push | Fotografia delle modifiche con un messaggio / invio dei commit su GitHub |
| DAX | Il linguaggio delle formule di Power BI |
| Dimensione | Tabella descrittiva con cui filtri e raggruppi (prodotto, cliente, data) |
| EDA | Analisi esplorativa: conoscere i dati con statistiche e grafici |
| Grana | Cosa rappresenta una riga di una tabella (un ordine, un prodotto in un ordine) |
| Insight | Un fatto utile per decidere, espresso con un numero |
| KPI | Indicatore chiave di prestazione: fatturato, ordini, % ritardi |
| MAE / MAPE | Errore medio di una previsione, in valore assoluto / in percentuale |
| Misura | Calcolo DAX che si aggiorna a ogni filtro |
| p-value | Probabilità di vedere una differenza così grande per puro caso |
| PBIP | Formato di salvataggio di Power BI come file di testo, adatto a Git |
| Power Query | L'editor di Power BI che prepara e trasforma i dati prima del modello |
| RFM | Recency, Frequency, Monetary: punteggio del valore di un cliente |
| Schema a stella | Tabelle dei fatti al centro, dimensioni intorno |
| Tabella dei fatti | Tabella degli eventi, con i numeri da sommare |
| Time intelligence | Funzioni DAX per confronti nel tempo: anno precedente, da inizio anno |
| Window function | Funzione SQL che calcola su un gruppo di righe senza raggrupparle, come il cumulato |
