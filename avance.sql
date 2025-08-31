-- Crear base de datos
CREATE DATABASE cineapp;
USE cineapp;

-- Tabla de Usuarios
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    ap_paterno VARCHAR(50) NOT NULL,
    ap_materno VARCHAR(50),
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15),
    password VARCHAR(255) NOT NULL,
    rol ENUM('cliente', 'admin') DEFAULT 'cliente',
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de Géneros (normalización)
CREATE TABLE generos (
    id_genero INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

-- Tabla de Películas
CREATE TABLE peliculas (
    id_pelicula INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    id_genero INT NOT NULL,
    duracion INT NOT NULL, -- en minutos
    clasificacion VARCHAR(10) NOT NULL, -- Ej: B, C, PG-13
    idioma VARCHAR(30) NOT NULL,
    fecha_estreno DATE NOT NULL,
    director VARCHAR(100),
    actores_principales TEXT,
    descripcion TEXT,
    FOREIGN KEY (id_genero) REFERENCES generos(id_genero)
);

-- Tabla de Salas
CREATE TABLE salas (
    id_sala INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    capacidad INT NOT NULL,
    tipo ENUM('2D','3D','IMAX','VIP') NOT NULL
);

-- Tabla de Funciones
CREATE TABLE funciones (
    id_funcion INT AUTO_INCREMENT PRIMARY KEY,
    id_pelicula INT NOT NULL,
    id_sala INT NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    precio DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (id_pelicula) REFERENCES peliculas(id_pelicula),
    FOREIGN KEY (id_sala) REFERENCES salas(id_sala)
);

-- Tabla de Asientos
CREATE TABLE asientos (
    id_asiento INT AUTO_INCREMENT PRIMARY KEY,
    id_sala INT NOT NULL,
    fila CHAR(1) NOT NULL,
    numero INT NOT NULL,
    UNIQUE (id_sala, fila, numero),
    FOREIGN KEY (id_sala) REFERENCES salas(id_sala)
);

-- Tabla de Boletos
CREATE TABLE boletos (
    id_boleto INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_funcion INT NOT NULL,
    id_asiento INT NOT NULL,
    estado ENUM('reservado','pagado','cancelado') DEFAULT 'reservado',
    fecha_compra TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_funcion) REFERENCES funciones(id_funcion),
    FOREIGN KEY (id_asiento) REFERENCES asientos(id_asiento)
);

-- Tabla de Pagos
CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_boleto INT NOT NULL,
    metodo_pago ENUM('tarjeta','paypal','efectivo') NOT NULL,
    monto DECIMAL(8,2) NOT NULL,
    fecha_pago TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_boleto) REFERENCES boletos(id_boleto)
);

-- Tabla de Reseñas
CREATE TABLE resenas (
    id_resena INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_pelicula INT NOT NULL,
    calificacion INT CHECK (calificacion BETWEEN 1 AND 5),
    comentario TEXT,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_pelicula) REFERENCES peliculas(id_pelicula)
);

---------------------------------------------------
-- Insertar datos de ejemplo
---------------------------------------------------

-- Géneros
INSERT INTO generos (nombre) VALUES
('Acción'),
('Comedia'),
('Drama'),
('Animación'),
('Ciencia Ficción');

-- Usuarios
INSERT INTO usuarios (nombre, ap_paterno, ap_materno, email, telefono, password, rol) VALUES
('Ana', 'Pérez', 'López', 'ana@example.com', '5551234567', '1234', 'cliente'),
('Luis', 'Martínez', 'Ramírez', 'luis@example.com', '5559876543', 'abcd', 'cliente'),
('María', 'González', 'Hernández', 'maria@example.com', '5555555555', 'pass', 'cliente'),
('Carlos', 'Fernández', 'Torres', 'carlos@example.com', '5556667777', 'qwerty', 'admin'),
('Sofía', 'Jiménez', 'Ruiz', 'sofia@example.com', '5558889999', 'admin', 'cliente');

-- Películas
INSERT INTO peliculas (titulo, id_genero, duracion, clasificacion, idioma, fecha_estreno, director, actores_principales, descripcion) VALUES
('Avengers: Endgame', 1, 181, 'B', 'Inglés', '2019-04-26', 'Anthony y Joe Russo', 'Robert Downey Jr., Chris Evans', 'Los Vengadores luchan contra Thanos.'),
('Toy Story 4', 4, 100, 'A', 'Español', '2019-06-21', 'Josh Cooley', 'Tom Hanks, Tim Allen', 'Woody y Buzz viven una nueva aventura.'),
('Joker', 3, 122, 'C', 'Inglés', '2019-10-04', 'Todd Phillips', 'Joaquin Phoenix', 'Historia de origen del Joker.'),
('Spider-Man: No Way Home', 1, 148, 'B', 'Inglés', '2021-12-17', 'Jon Watts', 'Tom Holland, Zendaya', 'Spider-Man enfrenta el multiverso.'),
('Coco', 4, 105, 'A', 'Español', '2017-10-27', 'Lee Unkrich', 'Anthony Gonzalez, Gael García Bernal', 'Miguel viaja al mundo de los muertos.');

-- Salas
INSERT INTO salas (nombre, capacidad, tipo) VALUES
('Sala 1', 50, '2D'),
('Sala 2', 80, '3D'),
('Sala 3', 100, 'IMAX'),
('Sala 4', 60, '2D'),
('Sala VIP', 30, 'VIP');

-- Funciones
INSERT INTO funciones (id_pelicula, id_sala, fecha, hora, precio) VALUES
(1, 1, '2025-09-01', '18:00:00', 120.00),
(2, 2, '2025-09-01', '16:00:00', 90.00),
(3, 3, '2025-09-01', '20:30:00', 150.00),
(4, 4, '2025-09-02', '19:00:00', 110.00),
(5, 5, '2025-09-02', '15:00:00', 200.00);

-- Asientos (ejemplo solo sala 1, normalmente se generarían todos con un procedimiento)
INSERT INTO asientos (id_sala, fila, numero) VALUES
(1, 'A', 1), (1, 'A', 2), (1, 'A', 3), (1, 'A', 4), (1, 'A', 5),
(1, 'B', 1), (1, 'B', 2), (1, 'B', 3), (1, 'B', 4), (1, 'B', 5);

-- Boletos
INSERT INTO boletos (id_usuario, id_funcion, id_asiento, estado) VALUES
(1, 1, 1, 'pagado'),
(2, 1, 2, 'reservado'),
(3, 2, 3, 'pagado'),
(4, 3, 4, 'cancelado'),
(5, 4, 5, 'pagado');

-- Pagos
INSERT INTO pagos (id_boleto, metodo_pago, monto) VALUES
(1, 'tarjeta', 120.00),
(3, 'paypal', 90.00),
(5, 'efectivo', 110.00);

-- Reseñas
INSERT INTO resenas (id_usuario, id_pelicula, calificacion, comentario) VALUES
(1, 1, 5, 'Excelente película, muy emocionante.'),
(2, 2, 4, 'Divertida para toda la familia.'),
(3, 3, 5, 'Increíble actuación de Joaquin Phoenix.'),
(4, 4, 4, 'Muy buena, aunque algo larga.'),
(5, 5, 5, 'Hermosa película, me hizo llorar.');
