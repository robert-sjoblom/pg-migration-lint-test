-- +goose Up
ALTER TABLE orders ADD COLUMN notes TEXT NOT NULL;

CREATE INDEX idx_orders_status ON orders (status);

CREATE INDEX CONCURRENTLY idx_orders_created_at ON orders (created_at);

-- +goose Down
DROP INDEX idx_orders_created_at;
DROP INDEX idx_orders_status;
ALTER TABLE orders DROP COLUMN notes;
