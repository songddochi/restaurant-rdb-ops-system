-- 3NF Relational Database Schema for Restaurant Operations & Demand Analytics

CREATE TABLE supplier (
    supplier_id      INT PRIMARY KEY,
    supplier_name    VARCHAR(100) NOT NULL,
    lead_time_days   INT NOT NULL CHECK (lead_time_days >= 0),
    contact_info     VARCHAR(100)
);

CREATE TABLE ingredient (
    ingredient_id    INT PRIMARY KEY,
    supplier_id      INT NOT NULL REFERENCES supplier(supplier_id),
    ingredient_name  VARCHAR(100) NOT NULL,
    unit             VARCHAR(20) NOT NULL,
    safety_stock_qty DECIMAL(10, 2) NOT NULL DEFAULT 0,
    current_stock    DECIMAL(10, 2) NOT NULL DEFAULT 0
);

CREATE TABLE menu (
    menu_id          INT PRIMARY KEY,
    menu_name        VARCHAR(120) NOT NULL,
    category         VARCHAR(50) NOT NULL,
    price            INT NOT NULL CHECK (price >= 0),
    is_active        BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE recipe_item (
    menu_id          INT NOT NULL REFERENCES menu(menu_id),
    ingredient_id    INT NOT NULL REFERENCES ingredient(ingredient_id),
    required_qty     DECIMAL(10, 3) NOT NULL CHECK (required_qty > 0),
    PRIMARY KEY (menu_id, ingredient_id)
);

CREATE TABLE external_context (
    context_date     DATE PRIMARY KEY,
    weather_type     VARCHAR(30) NOT NULL, -- e.g., CLEAR, RAIN, CLOUDY
    temp_celsius     DECIMAL(4, 1),
    is_local_event   BOOLEAN NOT NULL DEFAULT FALSE,
    event_name       VARCHAR(100)
);

CREATE TABLE visit (
    visit_id         BIGINT PRIMARY KEY,
    context_date     DATE NOT NULL REFERENCES external_context(context_date),
    party_size       INT NOT NULL CHECK (party_size > 0),
    visited_at       TIMESTAMP NOT NULL
);

CREATE TABLE order_line (
    order_line_id    BIGINT PRIMARY KEY,
    visit_id         BIGINT NOT NULL REFERENCES visit(visit_id),
    menu_id          INT NOT NULL REFERENCES menu(menu_id),
    quantity         INT NOT NULL CHECK (quantity > 0)
);

CREATE TABLE review (
    review_id        BIGINT PRIMARY KEY,
    visit_id         BIGINT NOT NULL REFERENCES visit(visit_id),
    rating           INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    reaction_count   INT NOT NULL DEFAULT 0,
    created_at       TIMESTAMP NOT NULL
);

CREATE INDEX idx_visit_date ON visit(context_date);
CREATE INDEX idx_order_menu ON order_line(menu_id);
