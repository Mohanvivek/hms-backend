CREATE TABLE sales_invoice_item (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    sales_invoice_id BIGINT NOT NULL,

    medicine_id BIGINT NOT NULL,
    batch_id BIGINT NOT NULL,

    quantity INTEGER NOT NULL,

    -- MRP snapshot per retail pack.
    mrp NUMERIC(12,2) NOT NULL,
    count INTEGER NOT NULL,

    -- Actual selling price per inventory unit.
    -- MRP-based selling price is GST-inclusive.
    unit_price NUMERIC(12,4) NOT NULL,

    gross_amount NUMERIC(14,2) NOT NULL,

    discount_type VARCHAR(10) NOT NULL DEFAULT 'FLAT',
    discount_value NUMERIC(12,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    -- Allocated invoice discount.
    invoice_discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    gst_rate NUMERIC(5,2) NOT NULL DEFAULT 0,

    -- GST-exclusive amount after all discounts.
    taxable_value NUMERIC(14,2) NOT NULL DEFAULT 0,

    cgst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    sgst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    igst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    -- Final amount including GST.
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    CONSTRAINT fk_sales_item_invoice
        FOREIGN KEY (sales_invoice_id)
        REFERENCES sales_invoice(id),

    CONSTRAINT fk_sales_item_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicine(id),

    CONSTRAINT fk_sales_item_batch_medicine
        FOREIGN KEY (batch_id, medicine_id)
        REFERENCES medicine_batch(id, medicine_id),

    CONSTRAINT chk_sales_item_quantity
        CHECK (quantity > 0),

    CONSTRAINT chk_sales_item_count
        CHECK (count > 0),

    CONSTRAINT chk_sales_item_price
        CHECK (unit_price >= 0 AND mrp >= 0),

    CONSTRAINT chk_sales_item_discount_type
        CHECK (discount_type IN ('FLAT', 'PERCENT')),

    CONSTRAINT chk_sales_item_discount_value
        CHECK (
            discount_value >= 0
            AND (discount_type <> 'PERCENT' OR discount_value <= 100)
        ),

    CONSTRAINT chk_sales_item_gst
        CHECK (gst_rate BETWEEN 0 AND 100),

    CONSTRAINT chk_sales_item_tax_split
        CHECK (
            tax_amount = cgst_amount + sgst_amount + igst_amount
        )
);

-- Indexes for sales_invoice_item
CREATE INDEX idx_sales_item_invoice ON sales_invoice_item(sales_invoice_id);
CREATE INDEX idx_sales_item_batch ON sales_invoice_item(batch_id);
CREATE INDEX idx_sales_item_medicine ON sales_invoice_item(medicine_id);
