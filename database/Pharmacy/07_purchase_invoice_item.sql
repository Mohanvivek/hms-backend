

-- ============================================================
-- 7. PURCHASE INVOICE ITEM
-- ============================================================

CREATE TABLE purchase_invoice_item (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    purchase_invoice_id BIGINT NOT NULL,

    medicine_id BIGINT NOT NULL,
    batch_id BIGINT NOT NULL,

    -- Quantities are in normalized inventory units.
    quantity INTEGER NOT NULL,
    free_quantity INTEGER NOT NULL DEFAULT 0,

    -- Purchase rate per inventory unit, GST-exclusive.
    purchase_rate NUMERIC(12,4) NOT NULL,

    -- Batch MRP snapshot per retail pack.
    mrp NUMERIC(12,2) NOT NULL,
    count INTEGER NOT NULL,

    -- Amount before discounts.
    gross_amount NUMERIC(14,2) NOT NULL,

    discount_type VARCHAR(10) NOT NULL DEFAULT 'FLAT',
    discount_value NUMERIC(12,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    -- Allocated share of invoice-level discount.
    invoice_discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    gst_rate NUMERIC(5,2) NOT NULL DEFAULT 0,

    taxable_value NUMERIC(14,2) NOT NULL DEFAULT 0,

    cgst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    sgst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    igst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    line_total NUMERIC(14,2) NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,
   
    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    CONSTRAINT fk_purchase_item_invoice
        FOREIGN KEY (purchase_invoice_id)
        REFERENCES purchase_invoice(id),

    CONSTRAINT fk_purchase_item_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicine(id),

    CONSTRAINT fk_purchase_item_batch_medicine
        FOREIGN KEY (batch_id, medicine_id)
        REFERENCES medicine_batch(id, medicine_id),

    CONSTRAINT chk_purchase_item_quantity
        CHECK (quantity > 0 AND free_quantity >= 0),

    CONSTRAINT chk_purchase_item_rate
        CHECK (purchase_rate >= 0),

    CONSTRAINT chk_purchase_item_count
        CHECK (count > 0),

    CONSTRAINT chk_purchase_item_discount_type
        CHECK (discount_type IN ('FLAT', 'PERCENT')),

    CONSTRAINT chk_purchase_item_discount_value
        CHECK (
            discount_value >= 0
            AND (discount_type <> 'PERCENT' OR discount_value <= 100)
        ),

    CONSTRAINT chk_purchase_item_gst
        CHECK (gst_rate BETWEEN 0 AND 100),

    CONSTRAINT chk_purchase_item_tax_split
        CHECK (
            tax_amount = cgst_amount + sgst_amount + igst_amount
        )
);

-- Indexes for purchase_invoice_item
CREATE INDEX idx_purchase_item_invoice ON purchase_invoice_item(purchase_invoice_id);
CREATE INDEX idx_purchase_item_batch ON purchase_invoice_item(batch_id);
CREATE INDEX idx_purchase_item_medicine ON purchase_invoice_item(medicine_id);
