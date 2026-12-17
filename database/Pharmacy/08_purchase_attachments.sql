CREATE TABLE purchase_attachments (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    purchase_invoice_id BIGINT NOT NULL,

    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,

    uploaded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    uploaded_by BIGINT,

    CONSTRAINT fk_purchase_attachment_invoice
        FOREIGN KEY (purchase_invoice_id)
        REFERENCES purchase_invoice(id)
);

-- Indexes for purchase_attachments
CREATE INDEX idx_attachment_invoice ON purchase_attachments(purchase_invoice_id);
	