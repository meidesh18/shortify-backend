CREATE TABLE IF NOT EXISTS users (
    id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(255),
    PRIMARY KEY (id),
    CONSTRAINT uk_users_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS urls (
    id BIGINT NOT NULL AUTO_INCREMENT,
    original_url TEXT NOT NULL,
    short_code VARCHAR(255) NOT NULL,
    click_count BIGINT DEFAULT 0,
    created_at DATETIME(6),
    user_id BIGINT,
    PRIMARY KEY (id),
    CONSTRAINT uk_urls_short_code UNIQUE (short_code),
    CONSTRAINT fk_urls_user FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;
