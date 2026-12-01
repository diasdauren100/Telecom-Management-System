-- 1. ARPU: орташа абоненттік табыс
SELECT ROUND(
    COALESCE(SUM(amount), 0) /
    NULLIF(
        (SELECT COUNT(*)
         FROM subscriptions
         WHERE status = 'active'), 0
    ), 2
) AS arpu
FROM payments
WHERE payment_date >= DATE_TRUNC('month', CURRENT_DATE)
AND payment_date < DATE_TRUNC('month', CURRENT_DATE)
                   + INTERVAL '1 month';


-- 2. Ең танымал тарифтер
SELECT
    t.tariff_name,
    COUNT(s.subscriber_id) AS subscriber_count
FROM tariffs t
LEFT JOIN subscriptions s
    ON t.tariff_id = s.tariff_id
    AND s.status = 'active'
GROUP BY t.tariff_id, t.tariff_name
ORDER BY subscriber_count DESC;


-- 3. Интернетті ең көп тұтынатын абоненттер
SELECT
    s.full_name,
    SUM(i.used_gb) AS total_gb
FROM subscribers s
JOIN internet_usage i
    ON s.subscriber_id = i.subscriber_id
GROUP BY s.subscriber_id, s.full_name
ORDER BY total_gb DESC
LIMIT 5;


-- 4. Абоненттердің қалған ресурстары
SELECT
    s.full_name,
    s.phone,
    t.tariff_name,
    sub.remaining_minutes,
    sub.remaining_sms,
    sub.remaining_gb
FROM subscribers s
JOIN subscriptions sub
    ON s.subscriber_id = sub.subscriber_id
JOIN tariffs t
    ON sub.tariff_id = t.tariff_id;


-- 5. Жалпы табыс
SELECT SUM(amount) AS total_revenue
FROM payments;


-- 6. Филиалдардағы қызметкерлер саны
SELECT
    b.branch_name,
    COUNT(e.employee_id) AS employee_count
FROM branches b
LEFT JOIN employees e
    ON b.branch_id = e.branch_id
GROUP BY b.branch_id, b.branch_name;


-- 7. Абоненттердің шағымдары
SELECT
    s.full_name,
    c.description,
    c.status
FROM complaints c
JOIN subscribers s
    ON c.subscriber_id = s.subscriber_id;
