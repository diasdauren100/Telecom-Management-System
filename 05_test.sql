-- SIM-карта тіркеу
SELECT register_sim(1, 'SIM006');

-- Тариф ауыстыру
SELECT change_tariff(1, 3);

-- Интернет пайдалану
SELECT use_internet(1, 3.5);
SELECT use_internet(2, 5);
SELECT use_internet(3, 2);
SELECT use_internet(4, 15);
SELECT use_internet(5, 8);

-- Қоңыраулар
SELECT make_call(1, '77022222222', 15);
SELECT make_call(2, '77033333333', 20);

-- SMS жіберу
SELECT send_sms(1, 5);
SELECT send_sms(2, 10);

-- Айлық шот қалыптастыру
SELECT generate_billing();

-- Кестелерді тексеру
SELECT * FROM subscribers;
SELECT * FROM sim_cards;
SELECT * FROM tariffs;
SELECT * FROM subscriptions;
SELECT * FROM tariff_history;
SELECT * FROM calls;
SELECT * FROM sms_usage;
SELECT * FROM internet_usage;
SELECT * FROM service_packages;
SELECT * FROM subscriber_packages;
SELECT * FROM payments;
SELECT * FROM invoices;
SELECT * FROM complaints;
SELECT * FROM branches;
SELECT * FROM employees;
