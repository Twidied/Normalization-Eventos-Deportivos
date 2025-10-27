CREATE DATABASE IF NOT EXISTS normalization_deportes;
USE normalization_deportes;

CREATE TABLE jugadores (
  id_jugador INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  apellido VARCHAR(100),
  fecha_nacimiento DATE,
  categoria VARCHAR(50),
  telefono VARCHAR(20),
  correo VARCHAR(100),
  direccion VARCHAR(150)
);

CREATE TABLE programas_entrenamiento (
  id_programa INT AUTO_INCREMENT PRIMARY KEY,
  nombre_programa VARCHAR(100),
  descripcion TEXT,
  objetivo TEXT,
  duracion_semanas INT,
  fecha_inicio DATE,
  fecha_fin DATE
);

CREATE TABLE jugadores_programas (
  id_jugador INT,
  id_programa INT,
  fecha_inscripcion DATE,
  PRIMARY KEY (id_jugador, id_programa),
  FOREIGN KEY (id_jugador) REFERENCES jugadores(id_jugador),
  FOREIGN KEY (id_programa) REFERENCES programas_entrenamiento(id_programa)
);

CREATE TABLE sesiones_entrenamiento (
  id_sesion INT AUTO_INCREMENT PRIMARY KEY,
  id_programa INT,
  fecha DATE,
  hora_inicio TIME,
  hora_fin TIME,
  sede VARCHAR(100),
  tipo_sesion VARCHAR(50),
  observaciones TEXT,
  FOREIGN KEY (id_programa) REFERENCES programas_entrenamiento(id_programa)
);

CREATE TABLE rendimiento_jugador (
  id_rendimiento INT AUTO_INCREMENT PRIMARY KEY,
  id_jugador INT,
  id_sesion INT,
  asistencia BOOLEAN,
  calificacion DECIMAL(3,1),
  comentarios TEXT,
  FOREIGN KEY (id_jugador) REFERENCES jugadores(id_jugador),
  FOREIGN KEY (id_sesion) REFERENCES sesiones_entrenamiento(id_sesion)
);

CREATE TABLE sedes (
  id_sede INT AUTO_INCREMENT PRIMARY KEY,
  nombre_sede VARCHAR(100),
  direccion VARCHAR(150),
  ciudad VARCHAR(100),
  tipo_campo VARCHAR(50),
  capacidad INT
);

CREATE TABLE eventos_deportivos (
  id_evento INT AUTO_INCREMENT PRIMARY KEY,
  nombre_evento VARCHAR(100),
  tipo_evento VARCHAR(50),
  fecha DATE,
  hora TIME,
  id_sede INT,
  estado VARCHAR(50),
  FOREIGN KEY (id_sede) REFERENCES sedes(id_sede)
);

CREATE TABLE participaciones_evento (
  id_participacion INT AUTO_INCREMENT PRIMARY KEY,
  id_evento INT,
  id_jugador INT,
  rol VARCHAR(50),
  resultado VARCHAR(50),
  FOREIGN KEY (id_evento) REFERENCES eventos_deportivos(id_evento),
  FOREIGN KEY (id_jugador) REFERENCES jugadores(id_jugador)
);

CREATE TABLE patrocinadores (
  id_patrocinador INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  empresa VARCHAR(100),
  contacto VARCHAR(100),
  telefono VARCHAR(20),
  correo VARCHAR(100)
);

CREATE TABLE eventos_patrocinadores (
  id_evento INT,
  id_patrocinador INT,
  monto_aporte DECIMAL(10,2),
  tipo_aporte VARCHAR(50),
  PRIMARY KEY (id_evento, id_patrocinador),
  FOREIGN KEY (id_evento) REFERENCES eventos_deportivos(id_evento),
  FOREIGN KEY (id_patrocinador) REFERENCES patrocinadores(id_patrocinador)
);

CREATE TABLE voluntarios (
  id_voluntario INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  apellido VARCHAR(100),
  rol VARCHAR(50),
  telefono VARCHAR(20),
  correo VARCHAR(100)
);

CREATE TABLE asignaciones_voluntarios (
  id_evento INT,
  id_voluntario INT,
  tarea VARCHAR(100),
  horario VARCHAR(50),
  PRIMARY KEY (id_evento, id_voluntario),
  FOREIGN KEY (id_evento) REFERENCES eventos_deportivos(id_evento),
  FOREIGN KEY (id_voluntario) REFERENCES voluntarios(id_voluntario)
);
