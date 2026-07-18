CREATE TABLE Sucursal (

    id_sucursal SERIAL PRIMARY KEY,

    nombre VARCHAR(50) NOT NULL,

    ciudad VARCHAR(40) NOT NULL,

    direccion VARCHAR(100) NOT NULL,

    metros_cuadrados NUMERIC(8,2) NOT NULL,

    horario_operacion VARCHAR(50),

    CHECK (metros_cuadrados > 0)

);
CREATE TABLE Socio (

    dni CHAR(8) PRIMARY KEY,

    nombre VARCHAR(30) NOT NULL,

    apellido VARCHAR(30) NOT NULL,

    email VARCHAR(80) UNIQUE NOT NULL,

    direccion VARCHAR(100),

    provincia VARCHAR(50) NOT NULL,

    fecha_nacimiento DATE NOT NULL,

    contacto_emergencia VARCHAR(50),

    fecha_alta DATE DEFAULT CURRENT_DATE,

    estado CHAR(1) NOT NULL DEFAULT 'A',

    id_sucursal INTEGER NOT NULL,

    CHECK (dni ~ '^[0-9]{8}$'),

    CHECK (email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),

    CHECK (estado IN ('A','I')),

    FOREIGN KEY (id_sucursal)
        REFERENCES Sucursal(id_sucursal)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

);
CREATE TABLE Clase (

    id_clase SERIAL PRIMARY KEY,

    nombre VARCHAR(40) NOT NULL,

    tipo VARCHAR(30) NOT NULL,

    descripcion TEXT,

    fecha DATE NOT NULL

);

CREATE TABLE Empleado (

    legajo SERIAL PRIMARY KEY,

    dni CHAR(8) UNIQUE NOT NULL,

    nombre VARCHAR(30) NOT NULL,

    apellido VARCHAR(30) NOT NULL,

    rol VARCHAR(20) NOT NULL,

    fecha_ingreso DATE NOT NULL,

    sueldo NUMERIC(10,2) NOT NULL,

    CHECK (dni ~ '^[0-9]{8}$'),

    CHECK (rol IN ('Profesor','Recepcionista','Administrador','Gerente')),

    CHECK (sueldo > 0)

);
CREATE TABLE Membresia (

    id_membresia SERIAL PRIMARY KEY,

    socio_dni CHAR(8) NOT NULL,

    tipo VARCHAR(20) NOT NULL,

    precio NUMERIC(10,2) NOT NULL,

    fecha_inicio DATE NOT NULL,

    fecha_fin DATE NOT NULL,

    estado VARCHAR(20) DEFAULT 'ACTIVA',

    FOREIGN KEY (socio_dni)
        REFERENCES Socio(dni)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (precio > 0),

    CHECK (fecha_fin > fecha_inicio),

    CHECK (tipo IN ('Basica','Premium','VIP'))

);
CREATE TABLE Trabaja_En (

    legajo INTEGER,

    id_sucursal INTEGER,

    PRIMARY KEY (legajo, id_sucursal),

    FOREIGN KEY (legajo)
        REFERENCES Empleado(legajo)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (id_sucursal)
        REFERENCES Sucursal(id_sucursal)
        ON DELETE CASCADE
        ON UPDATE CASCADE

);
CREATE TABLE Horario_Clase (

    id_horario SERIAL PRIMARY KEY,

    id_clase INTEGER NOT NULL,

    legajo INTEGER NOT NULL,

    id_sucursal INTEGER NOT NULL,

    dia VARCHAR(15) NOT NULL,

    hora_inicio TIME NOT NULL,

    hora_fin TIME NOT NULL,

    cupo_max INTEGER NOT NULL,

    FOREIGN KEY (id_clase)
        REFERENCES Clase(id_clase)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (legajo)
        REFERENCES Empleado(legajo)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    FOREIGN KEY (id_sucursal)
        REFERENCES Sucursal(id_sucursal)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CHECK (cupo_max > 0),

    CHECK (hora_fin > hora_inicio)

);
CREATE TABLE Sala (

    id_sucursal INTEGER,

    id_sala INTEGER,

    tipo VARCHAR(30) NOT NULL,

    capacidad INTEGER NOT NULL,

    PRIMARY KEY (id_sucursal, id_sala),

    FOREIGN KEY (id_sucursal)
        REFERENCES Sucursal(id_sucursal)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CHECK (capacidad > 0),

    CHECK (tipo IN ('Musculacion','Cardio','Funcional','Vestuarios','Recepcion'))

);
CREATE TABLE Factura (

    nro_factura SERIAL PRIMARY KEY,

    socio_dni CHAR(8) NOT NULL,

    id_sucursal INTEGER NOT NULL,

    fecha_emision DATE NOT NULL,

    monto_total NUMERIC(10,2) NOT NULL,

    estado VARCHAR(20) NOT NULL,

    fecha_vencimiento DATE NOT NULL,

    CHECK (monto_total > 0),

    CHECK (estado IN ('Pagada','Pendiente','Vencida')),

    FOREIGN KEY (socio_dni)
        REFERENCES Socio(dni)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    FOREIGN KEY (id_sucursal)
        REFERENCES Sucursal(id_sucursal)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

);
CREATE TABLE Equipo (

    id_equipo SERIAL PRIMARY KEY,

    id_sucursal INTEGER NOT NULL,

    id_sala INTEGER NOT NULL,

    tipo VARCHAR(30) NOT NULL,

    marca VARCHAR(30) NOT NULL,

    modelo VARCHAR(30) NOT NULL,

    fecha_adquisicion DATE NOT NULL,

    fecha_mantenimiento DATE NOT NULL,

    estado VARCHAR(20) NOT NULL,

    CHECK (estado IN ('Disponible','En Reparacion','Fuera de Servicio')),

    FOREIGN KEY (id_sucursal, id_sala)
        REFERENCES Sala(id_sucursal, id_sala)
        ON UPDATE CASCADE
        ON DELETE RESTRICT

);

CREATE TABLE Detalle_Factura (

    nro_factura INTEGER,

    nro_item INTEGER,

    concepto VARCHAR(100) NOT NULL,

    cantidad INTEGER NOT NULL,

    precio_unitario NUMERIC(10,2) NOT NULL,

    subtotal NUMERIC(10,2) NOT NULL,

    PRIMARY KEY (nro_factura, nro_item),

    FOREIGN KEY (nro_factura)
        REFERENCES Factura(nro_factura)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CHECK (cantidad > 0),

    CHECK (precio_unitario > 0),

    CHECK (subtotal > 0)

);
CREATE TABLE Pago (

    id_pago SERIAL PRIMARY KEY,

    nro_factura INTEGER NOT NULL,

    fecha_pago DATE DEFAULT CURRENT_DATE,

    monto NUMERIC(10,2) NOT NULL,

    medio_pago VARCHAR(20) NOT NULL,

    FOREIGN KEY (nro_factura)
        REFERENCES Factura(nro_factura)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CHECK (monto > 0),

    CHECK (medio_pago IN ('Efectivo','Debito','Credito','Transferencia'))

);
CREATE TABLE Certificacion (

    legajo INTEGER,

    nro_cert INTEGER,

    tipo VARCHAR(40) NOT NULL,

    institucion VARCHAR(60) NOT NULL,

    fecha_vencimiento DATE NOT NULL,

    PRIMARY KEY (legajo, nro_cert),

    FOREIGN KEY (legajo)
        REFERENCES Empleado(legajo)
        ON DELETE CASCADE
        ON UPDATE CASCADE

);
CREATE TABLE Inscripcion (

    socio_dni CHAR(8),

    id_horario INTEGER,

    fecha_inscripcion DATE DEFAULT CURRENT_DATE,

    estado VARCHAR(20),

    asistio BOOLEAN DEFAULT FALSE,

    PRIMARY KEY (socio_dni, id_horario),

    FOREIGN KEY (socio_dni)
        REFERENCES Socio(dni)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (id_horario)
        REFERENCES Horario_Clase(id_horario)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CHECK (estado IN ('Inscripto','Lista_Espera'))

);
CREATE TABLE Telefono_Socio (

    dni CHAR(8),

    telefono VARCHAR(20),

    PRIMARY KEY (dni, telefono),

    FOREIGN KEY (dni)
        REFERENCES Socio(dni)
        ON DELETE CASCADE
        ON UPDATE CASCADE

);
CREATE INDEX idx_socio_email
ON Socio(email);

CREATE INDEX idx_factura_fecha
ON Factura(fecha_emision);

CREATE INDEX idx_horario_sucursal_dia
ON Horario_Clase(id_sucursal, dia, hora_inicio
);



