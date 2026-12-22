USE KoraStarter;
/* ================================================================
0. VALIDATION
Expected: 6,001 orders; 219 cancelled orders; 15,491 order lines;
          all-order net value = NGN 17,713,266,033.00
================================================================ */

-- 01. Order-level controls
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM orders;

-- 02. Order-line controls
SELECT
    COUNT(*) AS total_order_lines,
    ROUND(SUM(net_order_value_ngn), 2) AS all_order_net_value_ngn
FROM order_lines;

/* =============================================================
1. QUESTION 1: How many orders were placed each month? Show all order value, cancelled order value 
			and non-cancelled order value separately.
 ================================================================ */
SELECT
    DATE_FORMAT(o.order_date, '%b-%Y') AS order_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(ol.net_order_value_ngn), 2) AS all_order_value_ngn,
    ROUND(SUM(        
		CASE WHEN o.status = 'Cancelled'
            THEN ol.net_order_value_ngn
            ELSE 0  END), 2) AS cancelled_order_value_ngn,
    ROUND(SUM(CASE WHEN o.status <> 'Cancelled'
            THEN ol.net_order_value_ngn
            ELSE 0 END), 2) AS non_cancelled_order_value_ngn
FROM orders o
LEFT JOIN order_lines ol
    ON o.order_id = ol.order_id
GROUP BY
    DATE_FORMAT(o.order_date, '%b-%Y')
ORDER BY
    MIN(o.order_date) ASC;

/* ================================================================
2. QUESTION 2: Rank categories by non-cancelled order value to 
identify the 3 categories generating highest cancelled order value
Alternatively, rank by requested quantity: -- ORDER BY total_units_requested DESC;
================================================================ */
SELECT
    category,
    non_cancelled_order_value_ngn,
    total_units_requested,
    RANK() OVER (
        ORDER BY non_cancelled_order_value_ngn DESC
    ) AS value_rank,
    RANK() OVER (
        ORDER BY total_units_requested DESC
    ) AS quantity_rank
FROM (
    SELECT
        p.category,
        ROUND(
            SUM(ol.net_order_value_ngn), 2
        ) AS non_cancelled_order_value_ngn,
        SUM(ol.ordered_quantity) AS total_units_requested
    FROM orders o
    JOIN order_lines ol
        ON o.order_id = ol.order_id
    JOIN products p
        ON ol.product_id = p.product_id
    WHERE o.status <> 'Cancelled'
    GROUP BY p.category
) AS category_summary
ORDER BY value_rank;

-- Alternative ranking for requested quantity:
-- ORDER BY total_units_requested DESC;

-- 2B. Supporting check: units of measure by category
SELECT
    category,
    unit_of_measure,
    COUNT(*) AS number_of_products
FROM products
GROUP BY category, unit_of_measure
ORDER BY category, unit_of_measure;

/* ================================================================
3. QUESTION 3: Which branches have the highest cancellation rate
================================================================ */
SELECT
    b.branch_id,
    b.branch_name,
    COUNT(o.order_id) AS total_orders,
    SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(o.order_id) * 100,
        2) AS cancellation_rate_percentage
FROM branches b
LEFT JOIN orders o
    ON b.branch_id = o.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY cancellation_rate_percentage DESC;

/* ================================================================
4. QUESTION 4: What is the weighted discount rate for each product category on non-cancelled orders?
================================================================ */
SELECT
    p.category,
    ROUND(SUM(ol.gross_order_value_ngn), 2) AS total_gross_order_value_ngn,
    ROUND(SUM(ol.discount_value_ngn), 2) AS total_discount_value_ngn,
    ROUND(SUM(ol.discount_value_ngn) / NULLIF(SUM(ol.gross_order_value_ngn), 0) * 100, 2
    ) AS weighted_discount_rate_percentage
FROM orders o
INNER JOIN order_lines ol
    ON o.order_id = ol.order_id
INNER JOIN products p
    ON ol.product_id = p.product_id
WHERE o.status <> 'Cancelled'
GROUP BY p.category
ORDER BY weighted_discount_rate_percentage DESC;

-- 4B. Discount percentage distribution by category
SELECT
    p.category,
    ol.discount_percent,
    COUNT(*) AS number_of_order_lines
FROM orders o
INNER JOIN order_lines ol
    ON o.order_id = ol.order_id
INNER JOIN products p
    ON ol.product_id = p.product_id
WHERE o.status <> 'Cancelled'
GROUP BY
    p.category,
    ol.discount_percent
ORDER BY
    p.category,
    ol.discount_percent;

/* ================================================================
5. QUESTION 5: Distinguish customer location from the fulfilling branch. Does this have business implications?
-- Customer region versus fulfilling branch region
The regions table is joined twice because customer and branch
geography are separate roles. 
================================================================ */

SELECT
    customer_region.region_name AS customer_region,
    branch_region.region_name AS fulfilling_branch_region,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS total_customers, 
    COUNT(DISTINCT CASE WHEN o.status = 'Cancelled' THEN o.order_id END) AS cancelled_orders,
    ROUND(SUM(ol.net_order_value_ngn), 2) AS total_order_value_ngn
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN branches b
    ON o.branch_id = b.branch_id
INNER JOIN regions customer_region  -- joining region twice because both customers and branches have region_id
    ON c.region_id = customer_region.region_id
INNER JOIN regions branch_region
    ON b.region_id = branch_region.region_id
INNER JOIN order_lines ol
    ON o.order_id = ol.order_id
GROUP BY customer_region.region_name, -- grouping by 2 regions to see which branch region fulfil orders for customers in each region
    branch_region.region_name
ORDER BY total_order_value_ngn DESC;

-- 5B. How many orders are fulfilled outside the customer's region?

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT CASE WHEN c.region_id = b.region_id
        THEN o.order_id END) AS same_region_orders,
    COUNT(DISTINCT CASE WHEN c.region_id <> b.region_id
        THEN o.order_id END) AS cross_region_orders,
    ROUND(COUNT(DISTINCT CASE WHEN c.region_id <> b.region_id
            THEN o.order_id END) / COUNT(DISTINCT o.order_id) * 100, 2) AS cross_region_order_percentage
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN branches b
    ON o.branch_id = b.branch_id;

/* ================================================================
6. QUESTION 6: RECOMMENDATIONS AND LIMITATIONS

Investigation priorities supported by the analysis:
- Review discounting practices in high-discount categories.
- Investigate cancellation patterns at Enugu and Lagos.
- Evaluate the South West region's cross-region fulfilment role.

Limitations:
- No invoices, returns, payments, cost of goods or inventory quantities.
- Do not describe order value as recognised revenue, cash or profit.
- The dataset does not establish the causes of cancellations,
  discount differences or cross-region fulfilment.
*/

