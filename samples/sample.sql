CREATE TABLE customers (
    customer_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name text NOT NULL CHECK (btrim(full_name) <> ''),
    email text NOT NULL UNIQUE CHECK (position('@' IN email) > 1),
    registered_on date NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE genres (
    genre_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE CHECK (btrim(name) <> '')
);

INSERT INTO orders (customer_id, created_at, status)
SELECT CASE WHEN n % 5 = 0 THEN 1 + (n / 5) % 20
            ELSE 1 + (n * 191 + n / 1200) % 1200 END,
       TIMESTAMPTZ '2025-01-01 00:00:00+00' + n * INTERVAL '3 minutes',
       CASE n % 13
           WHEN 0 THEN 'cancelled'
           WHEN 1 THEN 'created'
           WHEN 2 THEN 'paid'
           ELSE 'fulfilled'
       END
FROM generate_series(1, 100000) AS series(n)
ORDER BY n;
