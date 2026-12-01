-- CASE 15: Telecommunication Management System

-- 1. Абоненттер
CREATE TABLE subscribers (
    subscriber_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100),
    balance NUMERIC(12,2) DEFAULT 0,
    created_at DATE DEFAULT CURRENT_DATE
);

-- 2. SIM-карталар
CREATE TABLE sim_cards (
    sim_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id),
    iccid VARCHAR(30) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'active',
    registered_at DATE DEFAULT CURRENT_DATE
);

-- 3. Тарифтер
CREATE TABLE tariffs (
    tariff_id SERIAL PRIMARY KEY,
    tariff_name VARCHAR(100) NOT NULL,
    monthly_fee NUMERIC(10,2),
    minutes_limit INT,
    sms_limit INT,
    internet_gb NUMERIC(10,2)
);

-- 4. Жазылымдар
CREATE TABLE subscriptions (
    subscription_id SERIAL PRIMARY KEY,
    subscriber_id INT UNIQUE REFERENCES subscribers(subscriber_id),
    tariff_id INT REFERENCES tariffs(tariff_id),
    start_date DATE DEFAULT CURRENT_DATE,
    remaining_minutes INT CHECK (remaining_minutes >= 0),
    remaining_sms INT CHECK (remaining_sms >= 0),
    remaining_gb NUMERIC(10,2) CHECK (remaining_gb >= 0),
    status VARCHAR(20) DEFAULT 'active'
);

-- 5. Тариф тарихы
CREATE TABLE tariff_history (
    history_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id),
    old_tariff_id INT REFERENCES tariffs(tariff_id),
    new_tariff_id INT REFERENCES tariffs(tariff_id),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. Қоңыраулар
CREATE TABLE calls (
    call_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id),
    receiver_phone VARCHAR(20),
    duration_minutes INT CHECK (duration_minutes > 0),
    call_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 7. SMS
CREATE TABLE sms_usage (
    sms_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id),
    sms_count INT CHECK (sms_count > 0),
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 8. Интернет трафигі
CREATE TABLE internet_usage (
    usage_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id),
    used_gb NUMERIC(10,2) CHECK (used_gb > 0),
    usage_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 9. Қызмет пакеттері
CREATE TABLE service_packages (
    package_id SERIAL PRIMARY KEY,
    package_name VARCHAR(100),
    package_type VARCHAR(30),
    amount NUMERIC(10,2),
    price NUMERIC(10,2)
);

-- 10. Абонент пакеттері
CREATE TABLE subscriber_packages (
    id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id),
    package_id INT REFERENCES service_packages(package_id),
    activated_at DATE DEFAULT CURRENT_DATE,
    expires_at DATE
);

-- 11. Төлемдер
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id),
    amount NUMERIC(12,2) CHECK (amount > 0),
    payment_method VARCHAR(50),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 12. Айлық шоттар
CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id),
    billing_month DATE NOT NULL,
    amount NUMERIC(12,2),
    status VARCHAR(20) DEFAULT 'unpaid',
    created_at DATE DEFAULT CURRENT_DATE,
    UNIQUE (subscriber_id, billing_month)
);

-- 13. Шағымдар
CREATE TABLE complaints (
    complaint_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id),
    description TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    created_at DATE DEFAULT CURRENT_DATE
);

-- 14. Филиалдар
CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(100),
    city VARCHAR(50),
    address VARCHAR(200)
);

-- 15. Қызметкерлер
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    branch_id INT REFERENCES branches(branch_id),
    full_name VARCHAR(100),
    position VARCHAR(50),
    salary NUMERIC(12,2),
    hire_date DATE DEFAULT CURRENT_DATE
);
