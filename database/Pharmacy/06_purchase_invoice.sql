-- ============================================================
-- 6. PURCHASE INVOICE
-- ============================================================

CREATE TABLE purchase_invoice (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    pharmacy_id BIGINT NOT NULL,
    supplier_id BIGINT NOT NULL,

    invoice_no VARCHAR(50) NOT NULL,
    invoice_date DATE NOT NULL,

    -- Total before discounts and GST.
    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,

    -- Sum of purchase item-level discounts.
    line_discount_total NUMERIC(14,2) NOT NULL DEFAULT 0,

    -- Header-level discount.
    discount_type VARCHAR(10) NOT NULL DEFAULT 'FLAT',
    discount_value NUMERIC(12,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    taxable_value NUMERIC(14,2) NOT NULL DEFAULT 0,

    cgst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    sgst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    igst_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,

    rounding_adjustment NUMERIC(12,2) NOT NULL DEFAULT 0,

    -- Application-calculated invoice total.
    calculated_total NUMERIC(14,2) NOT NULL DEFAULT 0,

    -- Total printed on supplier invoice.
    supplier_invoice_total NUMERIC(14,2) NOT NULL,

    status VARCHAR(15) NOT NULL DEFAULT 'DRAFT',

    version INTEGER NOT NULL DEFAULT 0,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_by BIGINT,

    updated_at TIMESTAMPTZ,
    updated_by BIGINT,

    CONSTRAINT fk_purchase_pharmacy
        FOREIGN KEY (pharmacy_id)
        REFERENCES pharmacy(id),

    CONSTRAINT fk_purchase_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES supplier(id),

    CONSTRAINT uq_supplier_invoice
        UNIQUE (pharmacy_id, supplier_id, invoice_no),

    CONSTRAINT chk_purchase_discount_type
        CHECK (discount_type IN ('FLAT', 'PERCENT')),

    CONSTRAINT chk_purchase_discount_value
        CHECK (
            discount_value >= 0
            AND (discount_type <> 'PERCENT' OR discount_value <= 100)
        ),

   
    CONSTRAINT chk_purchase_amounts
        CHECK (
            subtotal >= 0
            AND line_discount_total >= 0
            AND discount_amount >= 0
            AND taxable_value >= 0
            AND tax_amount >= 0
            AND calculated_total >= 0
            AND supplier_invoice_total >= 0
        ),

    CONSTRAINT chk_purchase_tax_split
        CHECK (
            tax_amount = cgst_amount + sgst_amount + igst_amount
        )
);

-- Indexes for purchase_invoice
CREATE INDEX idx_purchase_invoice_date ON purchase_invoice(pharmacy_id, invoice_date);
CREATE INDEX idx_purchase_invoice_supplier ON purchase_invoice(supplier_id);
