PRAGMA foreign_keys = ON;

CREATE TABLE usuario (
    id_usuario      INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre          TEXT NOT NULL UNIQUE,
    contrasena      TEXT NOT NULL CHECK (length(contrasena) = 64)
);

CREATE TABLE equipo (
    id_equipo      INTEGER PRIMARY KEY AUTOINCREMENT,
    tipo           TEXT NOT NULL CHECK (tipo IN ('PC','Portátil','Monitor','Impresora','Tablet','Armario de carga','Pantalla táctil')),
    marca          TEXT NOT NULL,
    modelo         TEXT NOT NULL,
    numero_serie   TEXT NOT NULL UNIQUE,
    ubicacion      TEXT NOT NULL,
    estado         TEXT NOT NULL DEFAULT 'Operativo' CHECK (estado IN ('Operativo','En reparación','De baja')),
    fecha_alta     TEXT NOT NULL DEFAULT (date('now')),
    fecha_baja     TEXT,
    procesador     TEXT,
    memoria_ram    TEXT,
    almacenamiento TEXT,
    CHECK ((estado = 'De baja' AND fecha_baja IS NOT NULL) OR (estado <> 'De baja' AND fecha_baja IS NULL)),
    CHECK (tipo IN ('PC','Portátil') OR (procesador IS NULL AND memoria_ram IS NULL AND almacenamiento IS NULL))
);

CREATE TABLE arrendatario (
    id_arrendatario INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre          TEXT NOT NULL,
    correo          TEXT NOT NULL UNIQUE
);

CREATE TABLE profesor (
    id_arrendatario INTEGER PRIMARY KEY,
    departamento    TEXT NOT NULL,
    FOREIGN KEY (id_arrendatario) REFERENCES arrendatario(id_arrendatario) ON DELETE CASCADE
);

CREATE TABLE alumno (
    id_arrendatario INTEGER PRIMARY KEY,
    grupo           TEXT NOT NULL,
    FOREIGN KEY (id_arrendatario) REFERENCES arrendatario(id_arrendatario) ON DELETE CASCADE
);

CREATE TRIGGER trg_profesor_no_alumno
BEFORE INSERT ON profesor
WHEN EXISTS (SELECT 1 FROM alumno WHERE id_arrendatario = NEW.id_arrendatario)
BEGIN
    SELECT RAISE(ABORT, 'Esta persona ya es alumno');
END;

CREATE TRIGGER trg_alumno_no_profesor
BEFORE INSERT ON alumno
WHEN EXISTS (SELECT 1 FROM profesor WHERE id_arrendatario = NEW.id_arrendatario)
BEGIN
    SELECT RAISE(ABORT, 'Esta persona ya es profesor');
END;

CREATE TABLE prestamo (
    id_prestamo       INTEGER PRIMARY KEY AUTOINCREMENT,
    id_equipo         INTEGER NOT NULL,
    id_arrendatario   INTEGER NOT NULL,
    fecha_prestamo    TEXT NOT NULL,
    fecha_limite      TEXT NOT NULL,
    fecha_devolucion  TEXT,
    FOREIGN KEY (id_equipo)       REFERENCES equipo(id_equipo),
    FOREIGN KEY (id_arrendatario) REFERENCES arrendatario(id_arrendatario),
    CHECK (fecha_limite >= fecha_prestamo),
    CHECK (fecha_devolucion IS NULL OR fecha_devolucion >= fecha_prestamo)
);

CREATE UNIQUE INDEX ux_prestamo_activo ON prestamo(id_equipo) WHERE fecha_devolucion IS NULL;

CREATE TRIGGER trg_prestamo_solo_prestables
BEFORE INSERT ON prestamo
WHEN (SELECT tipo FROM equipo WHERE id_equipo = NEW.id_equipo) NOT IN ('Portátil','Tablet')
BEGIN
    SELECT RAISE(ABORT, 'Solo se pueden prestar portátiles y tablets');
END;

CREATE TABLE incidencia (
    id_incidencia   INTEGER PRIMARY KEY AUTOINCREMENT,
    id_equipo       INTEGER NOT NULL,
    id_arrendatario INTEGER NOT NULL,
    descripcion     TEXT NOT NULL,
    estado          TEXT NOT NULL DEFAULT 'Nueva' CHECK (estado IN ('Nueva','Siendo atendida','Cerrada')),
    fecha_apertura  TEXT NOT NULL DEFAULT (date('now')),
    fecha_cierre    TEXT,
    solucion        TEXT,
    FOREIGN KEY (id_equipo)       REFERENCES equipo(id_equipo),
    FOREIGN KEY (id_arrendatario) REFERENCES arrendatario(id_arrendatario),
    CHECK ((estado = 'Cerrada' AND fecha_cierre IS NOT NULL AND solucion IS NOT NULL)
        OR (estado <> 'Cerrada' AND fecha_cierre IS NULL AND solucion IS NULL)),
    CHECK (fecha_cierre IS NULL OR fecha_cierre >= fecha_apertura)
);

CREATE INDEX ix_prestamo_arrendatario ON prestamo(id_arrendatario);
CREATE INDEX ix_incidencia_equipo ON incidencia(id_equipo);
CREATE INDEX ix_incidencia_estado ON incidencia(estado);