# Olist Sales Analytics – SQL, Python, Power BI

End-to-end analysis of about 100,000 real orders from Olist, a Brazilian e-commerce marketplace: from raw CSV files to a PostgreSQL star schema, customer segmentation and a sales forecast.

> **Status: work in progress.** Database, exploratory analysis, customer segmentation and forecast are complete. The statistical analysis of delivery delays and the Power BI dashboard are next.

![Monthly revenue and orders](images/01_fatturato_mensile.png)

## Business problem

The project simulates the work of a data analyst at Olist. Management asked five questions:

| # | Question | Status |
| --- | --- | --- |
| 1 | Is revenue growing? Which months are strong or weak? | ✅ Answered |
| 2 | Which product categories and sellers generate the most revenue? | ✅ Answered |
| 3 | Do late deliveries lower review scores, and by how much? | 🔄 First comparison done |
| 4 | Who are the best customers, and how many are we at risk of losing? | ✅ Answered |
| 5 | How much will we sell in the next 3 months? | ✅ Answered |

## Key insights

- **Revenue grew 141%** (Jan–Aug 2018 vs Jan–Aug 2017), peaking on Black Friday in November 2017. In 2018 it levelled off at R$ 0.8–1 million per month.
- **Growth comes from more orders, not larger ones:** the average order value stays around R$ 138.
- **The top 20% of sellers generate 82% of revenue.** Categories are more balanced: the top one, health & beauty, makes about R$ 1.2 million.
- **97% of customers bought only once.** Recent, high-spending first-time buyers are 15.5% of customers but 29.3% of revenue.
- **Late orders get far worse reviews:** 54% receive 1 star, against 7% of on-time orders. They are 6.8% of orders but account for 37% of all 1-star reviews.
- **Forecast for Sep–Nov 2018: about R$ 2.67 million** (range R$ 2.16–3.19 million), excluding the Black Friday effect.

*Revenue is the sum of product prices for delivered orders, excluding freight. Unless stated otherwise, figures cover January 2017 – August 2018.*

## Recommendations

1. **Bring back high-value new customers** with a discount email within 30 days of their first purchase. If 10% of them bought again at a similar value, revenue would grow by about R$ 390,000. The 10% is an assumption, used to show the order of magnitude.
2. **Run a reactivation campaign for "At risk" customers**, who are 38.6% of the customer base, before they are lost.
3. **Plan the quarter on R$ 2.67 million as a cautious estimate**, budget Black Friday separately and update the forecast every month.

## Approach

```
Kaggle CSV files → PostgreSQL (raw → dw star schema) → Python analysis → Power BI (next)
```

Segments and forecast are written back to PostgreSQL, so Power BI will read everything from one place.

### 1. Data model

The original data is loaded unchanged into the `raw` schema, then reorganised into a star schema in `dw`:

| Table | Type | One row per |
| --- | --- | --- |
| `fact_orders` | Fact | order |
| `fact_order_items` | Fact | product within an order |
| `dim_customer` | Dimension | real customer (`customer_unique_id`) |
| `dim_product` | Dimension | product |
| `dim_seller` | Dimension | seller |
| `dim_date` | Dimension | day |
| `customer_segments` | Python output | customer with at least one delivered order |
| `sales_forecast` | Python output | forecast day |

- **Two fact tables:** reviews and delivery times belong to the order, prices to the single product. In one table, the review of a three-product order would count three times.
- **Real customers:** `customer_id` changes with every order, so customers are counted with `customer_unique_id`.
- **Data quality:** primary and foreign keys, plus SQL checks on duplicates, missing matches and totals between `raw` and `dw`.

<details>
<summary>Entity-relationship diagram of the source data</summary>

![ER model](data/ModelloER.png)

</details>

### 2. Customer segmentation (RFM)

Customers are scored on recency, frequency and monetary value, then grouped into six segments:

| Segment | Customers | % of customers | % of revenue |
| --- | ---: | ---: | ---: |
| At risk | 36,041 | 38.6% | 36.9% |
| New | 21,836 | 23.4% | 9.3% |
| Lost | 18,171 | 19.5% | 19.0% |
| New, high value | 14,509 | 15.5% | 29.3% |
| Loyal | 1,587 | 1.7% | 3.0% |
| Champions | 1,214 | 1.3% | 2.5% |

![Customer segments](images/segmenti_clienti.png)

I chose not to use K-Means: since 97% of customers have a single order, clusters would separate almost only on recency and spending, which RFM already shows.

### 3. Sales forecast

Three models were compared on data they had never seen (1 June – 15 August 2018):

| Model | MAE (R$/month) | MAPE |
| --- | ---: | ---: |
| **Average of the last 3 months** | **104,950** | **14.2%** |
| Prophet | 216,603 | 25.7% |
| Weekly seasonal baseline | 269,198 | 36.5% |

**The simplest model won.** Prophet extended the strong 2017 growth into a flatter 2018 and overestimated June and July. I therefore used the average for the final forecast.

![Final forecast](images/previsione_finale.png)

## Limitations

- The dataset is incomplete after mid-August 2018, so the forecast uses data up to 15 August.
- The forecast is flat: it ignores weekly patterns and Black Friday, so November is probably underestimated. Read it as monthly totals.
- The forecast range (±19.3%) is the largest monthly error seen in the test, not a statistical confidence interval.
- The link between delays and reviews is a simple comparison so far. It does not yet account for factors such as delivery time or freight cost.

## Repository structure

```
├── data/        Download script, instructions and ER diagram (CSV files not included)
├── sql/         Quality checks, star schema and analysis queries
├── src/         Loading into PostgreSQL and shared database connection
├── notebooks/   01 first look · 02 exploratory analysis · 03 segmentation · 04 forecast
├── images/      Charts exported from the notebooks
├── powerbi/     Power BI report (coming next)
└── requirements.txt
```

Notebooks and SQL comments are in Italian.

## How to reproduce

Requirements: Python (developed on 3.14) and PostgreSQL running on `localhost:5432` with the `postgres` user.

1. Clone the repository and install the libraries (Windows commands):

   ```bash
   git clone https://github.com/rolandgjopalaj/DataScienceProjectPowerBI.git
   cd DataScienceProjectPowerBI
   python -m venv .venv
   .venv\Scripts\activate
   pip install -r requirements.txt
   ```

2. Create an empty PostgreSQL database named `olist`.
3. Create a `.env` file in the main folder with your password: `PG_PASSWORD=your-password`
4. From the main folder, download the data and load it:

   ```bash
   python data/download.py
   python src/load_to_postgres.py
   ```

5. Run `sql/02_schema_stella.sql` to build the star schema, then `sql/01_controlli_qualita.sql` to check it. `sql/03_query_analisi.sql` contains the analysis queries.
6. Run the notebooks in order, from `01` to `04`.

## Next steps

- [ ] Measure the effect of delays on reviews with a statistical test and a regression
- [ ] Build the Power BI semantic model and DAX measures
- [ ] Build a four-page dashboard: overview, products and sellers, logistics, customers

## Tools

PostgreSQL · Python (pandas, Matplotlib, Prophet, SQLAlchemy) · Jupyter · Git · Power BI (next)

## Data source

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), published on Kaggle.