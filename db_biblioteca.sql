CREATE DATABASE IF NOT EXISTS db_biblioteca;
USE db_biblioteca;

CREATE TABLE libros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    descripcion TEXT,
    imagen_url VARCHAR(255) NOT NULL
);

-- Desactivar modo seguro temporalmente
SET SQL_SAFE_UPDATES = 0;

-- Actualizar la imagen de "El Señor de los Anillos"
UPDATE libros 
SET imagen_url = 'https://www.planetadelibros.com/usuaris/libros/thumbs/24fb5128-9aaf-4802-8222-047db4b93ef3/d_1200_1200/portada_el-senor-de-los-anillos_j-r-r-tolkien_201601252224.webp'
WHERE titulo = 'El Señor de los Anillos';

-- Actualizar la imagen de "1984"
UPDATE libros 
SET imagen_url = 'https://www.planetadelibros.com/usuaris/libros/fotos/330/original/portada_1984_george-orwell_202102151044.jpg'
WHERE titulo = '1984';

-- Volver a activar modo seguro
SET SQL_SAFE_UPDATES = 1;