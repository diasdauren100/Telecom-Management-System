-- 1. SIM-карта тіркеу
CREATE OR REPLACE FUNCTION register_sim(
    p_subscriber_id INT,
    p_iccid VARCHAR
)
RETURNS VOID AS $$
BEGIN
    INSERT INTO sim_cards (subscriber_id, iccid)
    VALUES (p_subscriber_id, p_iccid);
END;
$$ LANGUAGE plpgsql;


-- 2. Тариф ауыстыру
CREATE OR REPLACE FUNCTION change_tariff(
    p_subscriber_id INT,
    p_new_tariff_id INT
)
RETURNS VOID AS $$
DECLARE
    v_old_tariff INT;
BEGIN
    SELECT tariff_id INTO STRICT v_old_tariff
    FROM subscriptions
    WHERE subscriber_id = p_subscriber_id
    FOR UPDATE;

    UPDATE subscriptions AS s
    SET tariff_id = t.tariff_id,
        remaining_minutes = t.minutes_limit,
        remaining_sms = t.sms_limit,
        remaining_gb = t.internet_gb,
        start_date = CURRENT_DATE
    FROM tariffs AS t
    WHERE s.subscriber_id = p_subscriber_id
      AND t.tariff_id = p_new_tariff_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Тариф табылмады!';
    END IF;

    INSERT INTO tariff_history
    (subscriber_id, old_tariff_id, new_tariff_id)
    VALUES
    (p_subscriber_id, v_old_tariff, p_new_tariff_id);
END;
$$ LANGUAGE plpgsql;


-- 3. Интернет трафигін шегеру
CREATE OR REPLACE FUNCTION use_internet(
    p_subscriber_id INT,
    p_gb NUMERIC
)
RETURNS VOID AS $$
BEGIN
    IF p_gb IS NULL OR p_gb <= 0 THEN
        RAISE EXCEPTION 'Трафик көлемі қате!';
    END IF;

    UPDATE subscriptions
    SET remaining_gb = remaining_gb - p_gb
    WHERE subscriber_id = p_subscriber_id
      AND status = 'active'
      AND remaining_gb >= p_gb;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Интернет жеткіліксіз!';
    END IF;

    INSERT INTO internet_usage
    (subscriber_id, used_gb)
    VALUES (p_subscriber_id, p_gb);
END;
$$ LANGUAGE plpgsql;


-- 4. Қоңырау минуттарын шегеру
CREATE OR REPLACE FUNCTION make_call(
    p_subscriber_id INT,
    p_phone VARCHAR,
    p_minutes INT
)
RETURNS VOID AS $$
BEGIN
    IF p_minutes IS NULL OR p_minutes <= 0 THEN
        RAISE EXCEPTION 'Минут саны қате!';
    END IF;

    UPDATE subscriptions
    SET remaining_minutes = remaining_minutes - p_minutes
    WHERE subscriber_id = p_subscriber_id
      AND status = 'active'
      AND remaining_minutes >= p_minutes;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Минуттар жеткіліксіз!';
    END IF;

    INSERT INTO calls
    (subscriber_id, receiver_phone, duration_minutes)
    VALUES
    (p_subscriber_id, p_phone, p_minutes);
END;
$$ LANGUAGE plpgsql;


-- 5. SMS шегеру
CREATE OR REPLACE FUNCTION send_sms(
    p_subscriber_id INT,
    p_count INT
)
RETURNS VOID AS $$
BEGIN
    IF p_count IS NULL OR p_count <= 0 THEN
        RAISE EXCEPTION 'SMS саны қате!';
    END IF;

    UPDATE subscriptions
    SET remaining_sms = remaining_sms - p_count
    WHERE subscriber_id = p_subscriber_id
      AND status = 'active'
      AND remaining_sms >= p_count;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'SMS жеткіліксіз!';
    END IF;

    INSERT INTO sms_usage
    (subscriber_id, sms_count)
    VALUES (p_subscriber_id, p_count);
END;
$$ LANGUAGE plpgsql;


-- 6. Айлық шот қалыптастыру
CREATE OR REPLACE FUNCTION generate_billing()
RETURNS VOID AS $$
BEGIN
    INSERT INTO invoices
    (subscriber_id, billing_month, amount)
    SELECT
        s.subscriber_id,
        DATE_TRUNC('month', CURRENT_DATE)::DATE,
        t.monthly_fee
    FROM subscriptions s
    JOIN tariffs t
        ON s.tariff_id = t.tariff_id
    WHERE s.status = 'active'
    ON CONFLICT (subscriber_id, billing_month)
    DO NOTHING;
END;
$$ LANGUAGE plpgsql;
