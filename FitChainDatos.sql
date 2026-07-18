INSERT INTO Sucursal
(nombre, ciudad, direccion, metros_cuadrados, horario_operacion)
VALUES
('Sur','Concepcion','San Martin 200',950,'08:00-22:00'),
('Este','Banda del Rio Sali','Av. Independencia 500',870,'07:00-22:00'),
('Oeste','Famailla','Belgrano 350',910,'08:00-21:00'),
('Central II','San Miguel de Tucuman','Laprida 400',1200,'06:00-23:00'),
('Norte II','Tafi Viejo','Roca 120',850,'08:00-22:00'),
('Yerba Buena II','Yerba Buena','Aconquija 800',1300,'07:00-23:00'),
('Aguilares','Aguilares','Mitre 150',780,'08:00-21:00'),
('Monteros','Monteros','9 de Julio 450',830,'08:00-22:00'),
('Lules','Lules','San Juan 330',760,'08:00-20:00'),
('Burruyacu','Burruyacu','Av. Principal 50',700,'08:00-20:00'),
('Bella Vista','Bella Vista','Rivadavia 700',810,'08:00-21:00'),
('Alderetes','Alderetes','España 210',880,'07:00-22:00'),
('Famailla Norte','Famailla','Av. Alem 600',800,'07:00-22:00'),
('Simoca Centro','Simoca','Gomez 150',790,'08:00-21:00'),
('Norte Trancas','Trancas','HipolitoYrigoyen 100',720,'08:00-21:00');

INSERT INTO Socio
(dni,nombre,apellido,email,direccion,provincia,fecha_nacimiento,contacto_emergencia,fecha_alta,estado,id_sucursal,saldo)
VALUES
('40444555','Sofia','Ruiz','sofia1@gmail.com','Lavalle 120','Tucumán','1996-02-15','Laura Ruiz','2026-01-10','A',1,12000),
('40555666','Martin','Sosa','martin1@gmail.com','San Juan 245','Tucumán','1995-03-20','Carlos Sosa','2026-01-15','A',2,13000),
('40666777','Camila','Fernandez','camila1@gmail.com','Cordoba 450','Tucumán','1999-07-10','Pedro Fernandez','2026-01-22','A',3,18000),
('40777888','Diego','Torres','diego1@gmail.com','Mendoza 500','Tucumán','1994-11-02','Ana Torres','2026-01-28','A',4,25000),
('40888999','Lucia','Herrera','lucia1@gmail.com','Rivadavia 890','Tucumán','1998-06-18','Juan Herrera','2026-01-31','A',5,20000),

('40999000','Mateo','Castro','mateo1@gmail.com','Buenos Aires 350','Tucumán','1997-09-25','Marta Castro','2026-02-05','A',6,35000),
('41000111','Valentina','Silva','vale1@gmail.com','Belgrano 123','Tucumán','1998-12-10','Jose Silva','2026-02-10','A',7,30000),
('41111222','Franco','Molina','franco1@gmail.com','Italia 620','Tucumán','1996-01-22','Laura Molina','2026-02-14','A',8,38000),
('41222333','Julieta','Rojas','julieta1@gmail.com','Chile 780','Tucumán','1995-05-15','Luis Rojas','2026-02-20','A',9,32000),
('41333444','Tomas','Navarro','tomas1@gmail.com','Urquiza 900','Tucumán','1997-10-05','Rosa Navarro','2026-02-27','A',10,40000),

('41444555','Agustina','Acosta','agus1@gmail.com','Santa Fe 550','Tucumán','1999-02-28','Mario Acosta','2026-03-04','A',11,20000),
('41555666','Nicolas','Vega','nico1@gmail.com','Peru 610','Tucumán','1993-08-19','Elena Vega','2026-03-10','A',12,15000),
('41666777','Milagros','Paz','mili1@gmail.com','Sarmiento 710','Tucumán','1998-04-12','Jorge Paz','2026-03-16','A',13,42000),
('41777888','Facundo','Benitez','facu1@gmail.com','Entre Rios 430','Tucumán','1996-09-03','Claudia Benitez','2026-03-22','A',14,50000),
('41888999','Florencia','Suarez','flor1@gmail.com','Catamarca 220','Tucumán','1995-11-30','Oscar Suarez','2026-03-29','A',15,55000),

('41999000','Benjamin','Luna','benja1@gmail.com','Maipu 125','Tucumán','1997-07-14','Patricia Luna','2026-04-03','A',1,50000),
('42000111','Emma','Medina','emma1@gmail.com','Las Heras 780','Tucumán','1998-03-08','Miguel Medina','2026-04-09','A',2,50000),
('42111222','Joaquin','Diaz','joaquin1@gmail.com','Lamadrid 555','Tucumán','1994-05-27','Silvia Diaz','2026-04-15','A',3,53000),
('42222333','Bianca','Romero','bianca1@gmail.com','San Lorenzo 210','Tucumán','1999-01-19','Daniel Romero','2026-04-22','A',4,60000),
('42333444','Thiago','Ortiz','thiago1@gmail.com','Avellaneda 330','Tucumán','1998-10-09','Marta Ortiz','2026-04-30','A',5,15000),

('42444555','Renata','Gutierrez','renata1@gmail.com','Salta 410','Tucumán','1996-12-20','Luis Gutierrez','2026-05-06','A',6,55000),
('42555666','Bruno','Aguilar','bruno1@gmail.com','Moreno 510','Tucumán','1995-06-13','Ana Aguilar','2026-05-12','A',7,40000),
('42666777','Victoria','Ponce','vicky1@gmail.com','Congreso 450','Tucumán','1997-02-11','Pedro Ponce','2026-05-18','A',8,40000),
('42777888','Santiago','Mendez','santi1@gmail.com','España 333','Tucumán','1996-04-04','Laura Mendez','2026-05-24','A',9,70000),
('42888999','Paula','Campos','paula1@gmail.com','Alem 620','Tucumán','1998-08-08','Carlos Campos','2026-05-30','A',10,75000),

('42999000','Ignacio','Ferreyra','ignacio1@gmail.com','French 740','Tucumán','1997-09-01','Norma Ferreyra','2026-06-05','A',11,56000),
('43000111','Martina','Nuñez','martina1@gmail.com','Balcarce 900','Tucumán','1999-11-11','Jose Nuñez','2026-06-11','A',12,85000),
('43111222','Carla','Sanchez','carla@gmail.com','25 de Mayo 123','Tucumán','1998-05-10','Luis Sanchez','2026-06-17','A',13,78000),
('43222333','Marcos','Flores','marcos@gmail.com','Mitre 456','Tucumán','1996-08-20','Ana Flores','2026-06-23','A',14,45000),
('43333444','Luciana','Reyes','luciana@gmail.com','Belgrano 789','Tucumán','1999-11-15','Pedro Reyes','2026-06-30','A',15,20000);

INSERT INTO Clase
(nombre, tipo, descripcion, fecha)
VALUES
('Pilates','Grupal','Ejercicios de fuerza y flexibilidad', '2026-07-20'),
('Zumba','Baile','Clase de baile aeróbico', '2026-07-20'),
('Funcional','Funcional','Entrenamiento funcional', '2026-07-21'),
('Boxeo','Combate','Entrenamiento de boxeo', '2026-07-21'),
('Kick Boxing','Combate','Entrenamiento de kick boxing', '2026-07-22'),
('Stretching','Flexibilidad','Ejercicios de estiramiento', '2026-07-22'),
('GAP','Musculacion','Glúteos, abdomen y piernas', '2026-07-23'),
('Body Pump','Musculacion','Entrenamiento con pesas', '2026-07-23'),
('Body Combat','Cardio','Entrenamiento cardiovascular', '2026-07-24'),
('Body Balance','Flexibilidad','Equilibrio y relajación', '2026-07-24'),
('HIIT','Cardio','Entrenamiento intervalado', '2026-07-25'),
('Indoor Bike','Cardio','Bicicleta fija', '2026-07-25'),
('Power Jump','Cardio','Ejercicios en mini trampolín', '2026-07-26'),
('TRX','Funcional','Entrenamiento con bandas', '2026-07-26'),
('Calistenia','Funcional','Ejercicios con peso corporal', '2026-07-27'),
('Running','Cardio','Entrenamiento de carrera', '2026-07-27'),
('Natacion','Acuatica','Clases de natación', '2026-07-28'),
('Aqua Gym','Acuatica','Gimnasia en el agua', '2026-07-28'),
('Musculacion Inicial','Musculacion','Rutinas para principiantes', '2026-07-29'),
('Musculacion Avanzada','Musculacion','Rutinas avanzadas', '2026-07-29'),
('Yoga Avanzado','Grupal','Yoga para nivel avanzado', '2026-07-30'),
('Pilates Avanzado','Grupal','Pilates avanzado', '2026-07-30'),
('Cross Training','Funcional','Circuitos funcionales', '2026-07-31'),
('Spinning Avanzado','Cardio','Spinning intenso', '2026-07-31'),
('Yoga Infantil','Grupal','Yoga para niños', '2026-08-01'),
('Pilates Reformer','Grupal','Pilates con máquinas', '2026-08-01'),
('Dance Fitness','Baile','Baile y fitness', '2026-08-02'),
('Ritmos Latinos','Baile','Clases de ritmos', '2026-08-02'),
('Aerobox','Combate','Boxeo aeróbico', '2026-08-03'),
('Defensa Personal','Combate','Técnicas básicas', '2026-08-03'),
('Power Fit','Funcional','Entrenamiento integral', '2026-08-04'),
('Circuito Funcional','Funcional','Circuitos de estaciones', '2026-08-04'),
('Abdominales','Musculacion','Trabajo abdominal', '2026-08-05'),
('Espalda Sana','Flexibilidad','Fortalecimiento lumbar', '2026-08-05'),
('Movilidad','Flexibilidad','Movilidad articular', '2026-08-06'),
('Senior Fit','Grupal','Actividad para adultos mayores', '2026-08-06'),
('Kids Fitness','Grupal','Actividad física infantil', '2026-08-07'),
('Cardio Express','Cardio','Cardio de 30 minutos', '2026-08-07'),
('Bootcamp','Funcional','Entrenamiento militar', '2026-08-08'),
('Strong Nation','Cardio','Entrenamiento con música', '2026-08-08'),
('Total Body','Musculacion','Trabajo corporal completo', '2026-08-09'),
('Fitness Mujer','Musculacion','Entrenamiento femenino', '2026-08-09'),
('Fitness Hombre','Musculacion','Entrenamiento masculino', '2026-08-10'),
('Yoga Terapéutico','Grupal','Yoga con fines terapéuticos', '2026-08-10'),
('Meditación','Bienestar','Relajación guiada', '2026-08-11'),
('Entrenamiento Personal','Personalizada','Sesión individual', '2026-08-11'),
('Preparación Física','Funcional','Preparación deportiva', '2026-08-12'),
('Yoga Prenatal','Grupal','Yoga para embarazadas','2026-08-12'),
('Core Training','Funcional','Fortalecimiento del core','2026-08-13'),
('Step Aeróbico','Cardio','Ejercicios con plataforma step','2026-08-13');

INSERT INTO Empleado
(dni, nombre, apellido, rol, fecha_ingreso, sueldo)
VALUES
('30444555','Pedro','Garcia','Profesor','2021-02-10', 45000.00),       
('30555666','Laura','Martinez','Profesor','2022-01-15', 45000.00),     
('30666777','Miguel','Romero','Profesor','2020-08-20', 48000.00),      
('30777888','Carolina','Ruiz','Recepcionista','2023-03-05', 38000.00),  
('30888999','Fernando','Sanchez','Profesor','2021-11-12', 45000.00),   
('30999000','Gabriela','Molina','Gerente','2019-07-18', 75000.00),      
('31000111','Andres','Silva','Profesor','2022-06-22', 43000.00),       
('31111222','Natalia','Paz','Recepcionista','2023-01-30', 38000.00),  
('31222333','Ricardo','Torres','Profesor','2020-10-14', 48000.00),     
('31333444','Patricia','Castro','Recepcionista','2021-04-11', 35000.00),
('31444555','Sebastian','Herrera','Profesor','2022-09-07', 43000.00),  
('31555666','Daniela','Acosta','Profesor','2023-02-28', 41000.00),     
('31666777','Esteban','Juarez','Profesor','2024-03-15', 42000.00),     
('31777888','Sofia','Alvarez','Administrador','2022-11-10', 50000.00),  
('31888999','Mateo','Gomez','Profesor','2023-08-05', 41000.00);         

INSERT INTO Membresia
(socio_dni, tipo, precio, fecha_inicio, fecha_fin, estado)
VALUES
('40444555','Basica',18000,'2026-01-01','2026-12-31','ACTIVA'),
('40555666','Basica',18000,'2026-01-15','2027-01-14','ACTIVA'),
('40666777','Basica',18000,'2026-02-01','2027-01-31','ACTIVA'),
('40777888','Basica',18000,'2026-02-15','2027-02-14','ACTIVA'),
('40888999','Basica',18000,'2026-03-01','2027-02-28','ACTIVA'),
('40999000','Basica',18000,'2026-03-15','2027-03-14','ACTIVA'),
('41000111','Basica',18000,'2026-04-01','2027-03-31','ACTIVA'),
('41111222','Basica',18000,'2026-04-15','2027-04-14','ACTIVA'),
('41222333','Basica',18000,'2026-05-01','2027-04-30','ACTIVA'),
('41333444','Basica',18000,'2026-05-15','2027-05-14','ACTIVA'),

('41444555','Premium',30000,'2026-01-01','2026-12-31','ACTIVA'),
('41555666','Premium',30000,'2026-01-15','2027-01-14','ACTIVA'),
('41666777','Premium',30000,'2026-02-01','2027-01-31','ACTIVA'),
('41777888','Premium',30000,'2026-02-15','2027-02-14','ACTIVA'),
('41888999','Premium',30000,'2026-03-01','2027-02-28','ACTIVA'),
('41999000','Premium',30000,'2026-03-15','2027-03-14','ACTIVA'),
('42000111','Premium',30000,'2026-04-01','2027-03-31','ACTIVA'),
('42111222','Premium',30000,'2026-04-15','2027-04-14','ACTIVA'),
('42222333','Premium',30000,'2026-05-01','2027-04-30','ACTIVA'),
('42333444','Premium',30000,'2026-05-15','2027-05-14','ACTIVA'),

('42444555','VIP',45000,'2026-01-01','2026-12-31','ACTIVA'),
('42555666','VIP',45000,'2026-01-15','2027-01-14','ACTIVA'),
('42666777','VIP',45000,'2026-02-01','2027-01-31','ACTIVA'),
('42777888','VIP',45000,'2026-02-15','2027-02-14','ACTIVA'),
('42888999','VIP',45000,'2026-03-01','2027-02-28','ACTIVA'),
('42999000','VIP',45000,'2026-03-15','2027-03-14','ACTIVA'),
('43000111','VIP',45000,'2026-04-01','2027-03-31','ACTIVA'),
('43111222','VIP',45000,'2026-04-15','2027-04-14','ACTIVA'),
('43222333','VIP',45000,'2026-05-01','2027-04-30','ACTIVA'),
('43333444','VIP',45000,'2026-05-15','2027-05-14','ACTIVA');

INSERT INTO Trabaja_En
(legajo, id_sucursal)
VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10),
(11,11),
(12,12),
(13,13),
(14,14),
(15,15);

INSERT INTO Horario_Clase
(id_clase, legajo, id_sucursal, dia, hora_inicio, hora_fin, cupo_max)
VALUES
(1,1,1,'Lunes','08:00','09:00',20),
(2,2,2,'Martes','09:00','10:00',20),
(3,3,3,'Miercoles','10:00','11:00',20),
(4,4,4,'Jueves','11:00','12:00',25),
(5,5,5,'Viernes','12:00','13:00',20),
(6,6,6,'Sabado','08:00','09:00',30),
(7,7,7,'Lunes','17:00','18:00',25),
(8,8,8,'Martes','18:00','19:00',20),
(9,9,9,'Miercoles','19:00','20:00',30),
(10,10,10,'Jueves','20:00','21:00',20),
(11,11,11,'Viernes','09:00','10:00',20),
(12,12,12,'Sabado','10:00','11:00',25),
(13,13,13,'Lunes','11:00','12:00',20),
(14,14,14,'Martes','15:00','16:00',25),
(15,15,15,'Miercoles','16:00','17:00',20);

INSERT INTO Inscripcion
(socio_dni, id_horario, fecha_inscripcion, estado, asistio)
SELECT
    s.dni,
    h.id_horario,
    DATE '2026-01-01' + ((h.id_horario % 180) * INTERVAL '1 day'),
    CASE
        WHEN h.id_horario % 5 = 0 THEN 'Lista_Espera'
        ELSE 'Inscripto'
    END,
    CASE
        WHEN h.id_horario % 2 = 0 THEN TRUE
        ELSE FALSE
    END
FROM Socio s
CROSS JOIN Horario_Clase h
LIMIT 200;

INSERT INTO Sala
(id_sucursal,id_sala,tipo,capacidad)
VALUES
(1,1,'Musculacion',80),
(2,1,'Cardio',40),
(3,1,'Funcional',35),
(4,1,'Musculacion',70),
(5,1,'Cardio',45),
(6,1,'Funcional',30),
(7,1,'Musculacion',65),
(8,1,'Cardio',40),
(9,1,'Funcional',30),
(10,1,'Musculacion',75),
(11,1,'Cardio',35),
(12,1,'Funcional',25),
(13,1,'Musculacion',60),
(14,1,'Cardio',40),
(15,1,'Funcional',30);

INSERT INTO Equipo
(id_sucursal, id_sala, tipo, marca, modelo, fecha_adquisicion, fecha_mantenimiento, estado)
VALUES
(1,1,'Cinta','Technogym','Run500','2024-01-10','2024-06-10','Disponible'),
(2,1,'Bicicleta','LifeFitness','Bike300','2024-02-15','2024-07-15','Disponible'),
(3,1,'Eliptico','Technogym','E700','2024-03-12','2024-08-12','Disponible'),
(4,1,'Banco Plano','BodySolid','BP100','2024-01-18','2024-06-18','Disponible'),
(5,1,'Barra Olimpica','Rogue','R2025','2024-02-20','2024-07-20','Disponible'),
(6,1,'Mancuernas','Hex','20kg','2024-03-10','2024-08-10','Disponible'),
(7,1,'Remo','Concept2','ModelD','2024-02-11','2024-07-11','Disponible'),
(8,1,'Prensa','Matrix','PX200','2024-01-22','2024-06-22','Disponible'),
(9,1,'Polea','Technogym','CableX','2024-04-01','2024-09-01','Disponible'),
(10,1,'Escaladora','LifeFitness','Step500','2024-05-03','2024-10-03','Disponible'),
(11,1,'Banco Inclinado','BodySolid','BI300','2024-02-15','2024-07-15','Disponible'),
(12,1,'Rack','Rogue','RX100','2024-03-08','2024-08-08','Disponible'),
(13,1,'Smith','Technogym','Smith900','2024-03-20','2024-08-20','Disponible'),
(14,1,'Bicicleta','LifeFitness','Bike500','2024-04-18','2024-09-18','Disponible'),
(15,1,'Cinta','Technogym','Run700','2024-05-12','2024-10-12','Disponible');

INSERT INTO Factura
(socio_dni, id_sucursal, fecha_emision, monto_total, estado, fecha_vencimiento)
SELECT
    s.dni,
    s.id_sucursal,
    DATE '2026-01-01' + ((gs - 1) * INTERVAL '1 month'),
    m.precio + (gs * 500),
    CASE
        WHEN gs = 4 THEN 'Vencida'
        WHEN gs % 2 = 0 THEN 'Pagada'
        ELSE 'Pendiente'
    END,
    DATE '2026-01-31' + ((gs - 1) * INTERVAL '1 month')
FROM Socio s
JOIN Membresia m
    ON s.dni = m.socio_dni
CROSS JOIN generate_series(1,4) gs;

INSERT INTO Detalle_Factura
(nro_factura, nro_item, concepto, cantidad, precio_unitario, subtotal)
SELECT
    nro_factura,
    1,
    'Membresía Mensual',
    1,
    monto_total,
    monto_total
FROM Factura
ON CONFLICT (nro_factura, nro_item) 
DO UPDATE SET 
    concepto = EXCLUDED.concepto,
    cantidad = EXCLUDED.cantidad,
    precio_unitario = EXCLUDED.precio_unitario,
    subtotal = EXCLUDED.subtotal;

INSERT INTO Pago
(nro_factura, fecha_pago, monto, medio_pago)
SELECT
    nro_factura,
    fecha_emision + INTERVAL '2 day',
    monto_total,
    CASE
        WHEN nro_factura % 4 = 0 THEN 'Efectivo'
        WHEN nro_factura % 4 = 1 THEN 'Debito'
        WHEN nro_factura % 4 = 2 THEN 'Credito'
        ELSE 'Transferencia'
    END
FROM Factura
WHERE estado='Pagada';

INSERT INTO Certificacion
(legajo, nro_cert, tipo, institucion, fecha_vencimiento)
VALUES
(1,1,'Instructor de Yoga','UTN','2027-12-31'),
(2,1,'Atención al Cliente','Academia Fit','2028-06-30'),
(3,1,'Gestión Deportiva','Universidad Nacional','2029-05-15');

INSERT INTO Telefono_Socio
(dni, telefono)
VALUES
('40444555','3815551111'), 
('40444555','3815552222'),
('40555666','3814443333'),
('40666777','3816667777'); 



