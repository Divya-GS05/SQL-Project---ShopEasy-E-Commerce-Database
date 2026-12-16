CREATE USER 'shop_admin'@'localhost'
IDENTIFIED BY 'Admin@12345';

GRANT ALL PRIVILEGES ON shopeasy.*
TO 'shop_admin'@'localhost';

CREATE USER 'shop_app'@'localhost'
IDENTIFIED BY 'App@12345';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.*
TO 'shop_app'@'localhost';