CREATE TABLE orders (
    id bigint PRIMARY KEY,
    customer_id bigint,
    total_cents bigint NOT NULL,
    status text
);
CREATE INDEX orders_by_customer ON orders(customer_id);
