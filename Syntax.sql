CREATE OR REPLACE TABLE
`rakamin-kf-analytics-486009.kf_analytics.kf_analisa1` AS

WITH kf_ft_laba AS (
    SELECT
        ft.*,

        CASE
            WHEN p.price <= 50000 THEN 0.10
            WHEN p.price > 50000 AND p.price <= 100000 THEN 0.15
            WHEN p.price > 100000 AND p.price <= 300000 THEN 0.20
            WHEN p.price > 300000 AND p.price <= 500000 THEN 0.25
            ELSE 0.30
        END AS persentase_gross_laba,

        p.price * (1 - ft.discount_percentage) AS nett_sales

    FROM `rakamin-kf-analytics-486009.KimiaFarma_FinalTransaction.kf_final_transaction` ft
    JOIN `rakamin-kf-analytics-486009.KimiaFarma_Products.kf_product` p
        ON ft.product_id = p.product_id
)

SELECT
    ft.transaction_id,
    ft.date,
    ft.branch_id,
    kc.branch_name,
    kc.kota,
    kc.provinsi,
    kc.rating AS rating_cabang,
    ft.customer_name,
    ft.product_id,
    p.product_name,
    p.price AS actual_price,
    ft.discount_percentage,
    ft.persentase_gross_laba,
    ft.nett_sales,
    ft.nett_sales * ft.persentase_gross_laba AS nett_profit,
    ft.rating AS rating_transaksi

FROM kf_ft_laba ft
JOIN `rakamin-kf-analytics-486009.KimiaFarma_KantorCabang.kf_kantor_cabang` kc
    ON ft.branch_id = kc.branch_id
JOIN `rakamin-kf-analytics-486009.KimiaFarma_Products.kf_product` p
    ON ft.product_id = p.product_id;
