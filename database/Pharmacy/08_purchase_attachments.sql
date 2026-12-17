CREATE TABLE purchase_attachments (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    purchase_invoice_id BIGINT NOT NULL,

    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,

    uploaded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    uploaded_by BIGINT

);