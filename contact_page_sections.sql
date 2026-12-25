CREATE TABLE IF NOT EXISTS contact_page_sections (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    section_type ENUM('text','image','contact','callout','map','link') NOT NULL DEFAULT 'text',
    title VARCHAR(255) NOT NULL DEFAULT '',
    body MEDIUMTEXT NULL,
    image_path VARCHAR(500) NULL,
    image_alt VARCHAR(255) NULL,
    link_label VARCHAR(120) NULL,
    link_url VARCHAR(1000) NULL,
    sort_order INT NOT NULL DEFAULT 0,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_contact_page_active_order (is_active, sort_order, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
