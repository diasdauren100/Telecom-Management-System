-- Абоненттер
INSERT INTO subscribers
(full_name, phone, email, balance)
VALUES
('Алихан Серік', '77011111111', 'ali@example.com', 5000),
('Арман Болат', '77022222222', 'arman@example.com', 7000),
('Аружан Ерлан', '77033333333', 'aru@example.com', 3000),
('Данияр Асқар', '77044444444', 'dan@example.com', 10000),
('Айдана Марат', '77055555555', 'aida@example.com', 6000);

-- Тарифтер
INSERT INTO tariffs
(tariff_name, monthly_fee, minutes_limit, sms_limit, internet_gb)
VALUES
('Basic', 2990, 100, 50, 10),
('Standard', 4990, 200, 100, 25),
('Premium', 7990, 500, 300, 50);

-- SIM-карталар
INSERT INTO sim_cards (subscriber_id, iccid)
VALUES
(1, 'SIM001'),
(2, 'SIM002'),
(3, 'SIM003'),
(4, 'SIM004'),
(5, 'SIM005');

-- Жазылымдар
INSERT INTO subscriptions
(subscriber_id, tariff_id, remaining_minutes, remaining_sms, remaining_gb)
VALUES
(1, 1, 100, 50, 10),
(2, 2, 200, 100, 25),
(3, 1, 100, 50, 10),
(4, 3, 500, 300, 50),
(5, 2, 200, 100, 25);

-- Қызмет пакеттері
INSERT INTO service_packages
(package_name, package_type, amount, price)
VALUES
('Extra 5 GB', 'internet', 5, 990),
('Extra 100 minutes', 'minutes', 100, 790),
('Extra 50 SMS', 'sms', 50, 490);

-- Абонент пакеттері
INSERT INTO subscriber_packages
(subscriber_id, package_id, expires_at)
VALUES
(1, 1, CURRENT_DATE + 30),
(2, 2, CURRENT_DATE + 30);

-- Төлемдер
INSERT INTO payments
(subscriber_id, amount, payment_method)
VALUES
(1, 2990, 'Kaspi'),
(2, 4990, 'Kaspi'),
(3, 2990, 'Card'),
(4, 7990, 'Card'),
(5, 4990, 'Kaspi');

-- Филиалдар
INSERT INTO branches
(branch_name, city, address)
VALUES
('Орталық филиал', 'Алматы', 'Абай 150'),
('Астана филиалы', 'Астана', 'Тұран 25'),
('Шымкент филиалы', 'Шымкент', 'Тәуке хан 40');

-- Қызметкерлер
INSERT INTO employees
(branch_id, full_name, position, salary)
VALUES
(1, 'Асқар Ермек', 'Manager', 350000),
(1, 'Алина Серік', 'Operator', 250000),
(2, 'Марат Нұрлан', 'Engineer', 400000),
(3, 'Айжан Болат', 'Operator', 250000);

-- Шағымдар
INSERT INTO complaints
(subscriber_id, description)
VALUES
(1, 'Интернет жылдамдығы төмен'),
(3, 'Байланыс сапасы нашар');
