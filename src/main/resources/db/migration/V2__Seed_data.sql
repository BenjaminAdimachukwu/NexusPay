INSERT INTO roles (name, description) VALUES
                                          ('ROLE_ADMIN', 'Administrative access'),
                                          ('ROLE_USER', 'Standard customer role');

-- Password: admin123 (you'll hash this properly later)
INSERT INTO users (id, username, email, password_hash, first_name, last_name, enabled)
VALUES ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'admin', 'admin@nexuspay.com', 'temp_hashed_password', 'System', 'Admin', true);

INSERT INTO user_roles (user_id, role_id)
VALUES ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', (SELECT id FROM roles WHERE name = 'ROLE_ADMIN'));