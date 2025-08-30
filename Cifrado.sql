create database GestionDB;
use GestionDB;

CREATE TABLE Clientes (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100),
    Clave TEXT
);

DELIMITER //
CREATE PROCEDURE cifrado(
    IN clave VARCHAR(255), 
    IN llave VARCHAR(255),
    OUT clave_E TEXT
)
BEGIN
    SET clave_E = TO_BASE64(AES_ENCRYPT(clave, llave));
END //
DELIMITER ;

CALL cifrado('ArbolPerroPlanoMente', 'Mech00', @clave_cifrada);
SELECT @clave_cifrada;

INSERT INTO Clientes (Nombre,Clave)
VALUES ('Rigoberto',@clave_cifrada);

SELECT 
	CAST(AES_DECRYPT(FROM_BASE64(Clave), 'Mech00') AS CHAR) AS clave_original
FROM Clientes
WHERE Nombre = 'Rigoberto';