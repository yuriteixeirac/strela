CREATE TABLE IF NOT EXISTS users (
	id SERIAL PRIMARY KEY,
	email VARCHAR(255) NOT NULL UNIQUE,
	password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS customers (
	id SERIAL PRIMARY KEY,
	name VARCHAR(255) NOT NULL,
	document VARCHAR(11) NOT NULL,
	phone VARCHAR(13) NOT NULL,
	registered_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS offers (
	id SERIAL PRIMARY KEY,
	name VARCHAR(255) NOT NULL UNIQUE,
	price DECIMAL(9, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS subscriptions ( -- idk how to name the table, but its meant to refer to a signature by a customer
	id SERIAL PRIMARY KEY,
	registered_at TIMESTAMP NOT NULL DEFAULT now(),
	customer_id INTEGER REFERENCES customers(id),
	offer_id INTEGER REFERENCES offers(id)
);

CREATE TYPE bill_status AS ENUM (
	'issued', 'paid', 'due'
);

CREATE TABLE IF NOT EXISTS bills (
	id SERIAL PRIMARY KEY,
	subscription_id INTEGER REFERENCES subscriptions(id),
	status bill_status NOT NULL DEFAULT 'issued',
	due_date TIMESTAMP NOT NULL,
	paid_at TIMESTAMP
);

