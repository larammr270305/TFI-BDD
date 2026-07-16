--
-- PostgreSQL database dump
--

\restrict u0gSpg81jV6CIfbZFCZleUG0pC5mGzyMD4Gv9YqUiYRPaSz5JJAY2nhcXMrUK4T

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-07-16 15:52:16

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 232 (class 1259 OID 24996)
-- Name: certificacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.certificacion (
    legajo integer NOT NULL,
    nro_cert integer NOT NULL,
    tipo character varying(40) NOT NULL,
    institucion character varying(60) NOT NULL,
    fecha_vencimiento date NOT NULL
);


ALTER TABLE public.certificacion OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 24901)
-- Name: clase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clase (
    id_clase integer NOT NULL,
    nombre character varying(40) NOT NULL,
    tipo character varying(30) NOT NULL,
    descripcion text,
    fecha date NOT NULL
);


ALTER TABLE public.clase OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 24900)
-- Name: clase_id_clase_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clase_id_clase_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clase_id_clase_seq OWNER TO postgres;

--
-- TOC entry 5083 (class 0 OID 0)
-- Dependencies: 223
-- Name: clase_id_clase_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clase_id_clase_seq OWNED BY public.clase.id_clase;


--
-- TOC entry 229 (class 1259 OID 24958)
-- Name: detalle_factura; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.detalle_factura (
    nro_factura integer NOT NULL,
    nro_item integer NOT NULL,
    concepto character varying(100) NOT NULL,
    cantidad integer NOT NULL,
    precio_unitario numeric(10,2) NOT NULL,
    subtotal numeric(10,2) NOT NULL,
    CONSTRAINT detalle_factura_cantidad_check CHECK ((cantidad > 0)),
    CONSTRAINT detalle_factura_precio_unitario_check CHECK ((precio_unitario > (0)::numeric)),
    CONSTRAINT detalle_factura_subtotal_check CHECK ((subtotal > (0)::numeric))
);


ALTER TABLE public.detalle_factura OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 24914)
-- Name: empleado; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.empleado (
    legajo integer NOT NULL,
    dni character(8) NOT NULL,
    nombre character varying(30) NOT NULL,
    apellido character varying(30) NOT NULL,
    rol character varying(20) NOT NULL,
    fecha_ingreso date NOT NULL,
    sueldo numeric(10,2) NOT NULL,
    CONSTRAINT empleado_dni_check CHECK ((dni ~ '^[0-9]{8}$'::text)),
    CONSTRAINT empleado_rol_check CHECK (((rol)::text = ANY ((ARRAY['Profesor'::character varying, 'Recepcionista'::character varying, 'Administrador'::character varying, 'Gerente'::character varying])::text[]))),
    CONSTRAINT empleado_sueldo_check CHECK ((sueldo > (0)::numeric))
);


ALTER TABLE public.empleado OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 24913)
-- Name: empleado_legajo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.empleado_legajo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.empleado_legajo_seq OWNER TO postgres;

--
-- TOC entry 5084 (class 0 OID 0)
-- Dependencies: 225
-- Name: empleado_legajo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.empleado_legajo_seq OWNED BY public.empleado.legajo;


--
-- TOC entry 241 (class 1259 OID 25154)
-- Name: equipo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.equipo (
    id_equipo integer NOT NULL,
    id_sucursal integer NOT NULL,
    id_sala integer NOT NULL,
    tipo character varying(30) NOT NULL,
    marca character varying(30) NOT NULL,
    modelo character varying(30) NOT NULL,
    fecha_adquisicion date NOT NULL,
    fecha_mantenimiento date NOT NULL,
    estado character varying(20) NOT NULL,
    CONSTRAINT equipo_estado_check CHECK (((estado)::text = ANY ((ARRAY['Disponible'::character varying, 'En Reparacion'::character varying, 'Fuera de Servicio'::character varying])::text[])))
);


ALTER TABLE public.equipo OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 25153)
-- Name: equipo_id_equipo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.equipo_id_equipo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.equipo_id_equipo_seq OWNER TO postgres;

--
-- TOC entry 5085 (class 0 OID 0)
-- Dependencies: 240
-- Name: equipo_id_equipo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.equipo_id_equipo_seq OWNED BY public.equipo.id_equipo;


--
-- TOC entry 228 (class 1259 OID 24933)
-- Name: factura; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.factura (
    nro_factura integer NOT NULL,
    socio_dni character(8) NOT NULL,
    id_sucursal integer NOT NULL,
    fecha_emision date NOT NULL,
    monto_total numeric(10,2) NOT NULL,
    estado character varying(20) NOT NULL,
    fecha_vencimiento date NOT NULL,
    CONSTRAINT factura_estado_check CHECK (((estado)::text = ANY ((ARRAY['Pagada'::character varying, 'Pendiente'::character varying, 'Vencida'::character varying])::text[]))),
    CONSTRAINT factura_monto_total_check CHECK ((monto_total > (0)::numeric))
);


ALTER TABLE public.factura OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 24932)
-- Name: factura_nro_factura_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.factura_nro_factura_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.factura_nro_factura_seq OWNER TO postgres;

--
-- TOC entry 5086 (class 0 OID 0)
-- Dependencies: 227
-- Name: factura_nro_factura_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.factura_nro_factura_seq OWNED BY public.factura.nro_factura;


--
-- TOC entry 238 (class 1259 OID 25101)
-- Name: horario_clase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.horario_clase (
    id_horario integer NOT NULL,
    id_clase integer NOT NULL,
    legajo integer NOT NULL,
    id_sucursal integer NOT NULL,
    dia character varying(15) NOT NULL,
    hora_inicio time without time zone NOT NULL,
    hora_fin time without time zone NOT NULL,
    cupo_max integer NOT NULL,
    CONSTRAINT horario_clase_check CHECK ((hora_fin > hora_inicio)),
    CONSTRAINT horario_clase_cupo_max_check CHECK ((cupo_max > 0))
);


ALTER TABLE public.horario_clase OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 25100)
-- Name: horario_clase_id_horario_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.horario_clase_id_horario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.horario_clase_id_horario_seq OWNER TO postgres;

--
-- TOC entry 5087 (class 0 OID 0)
-- Dependencies: 237
-- Name: horario_clase_id_horario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.horario_clase_id_horario_seq OWNED BY public.horario_clase.id_horario;


--
-- TOC entry 239 (class 1259 OID 25132)
-- Name: inscripcion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inscripcion (
    socio_dni character(8) NOT NULL,
    id_horario integer NOT NULL,
    fecha_inscripcion date DEFAULT CURRENT_DATE,
    estado character varying(20),
    asistio boolean DEFAULT false,
    CONSTRAINT inscripcion_estado_check CHECK (((estado)::text = ANY ((ARRAY['Inscripto'::character varying, 'Lista_Espera'::character varying])::text[])))
);


ALTER TABLE public.inscripcion OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 25062)
-- Name: membresia; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.membresia (
    id_membresia integer NOT NULL,
    socio_dni character(8) NOT NULL,
    tipo character varying(20) NOT NULL,
    precio numeric(10,2) NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    estado character varying(20) DEFAULT 'ACTIVA'::character varying,
    CONSTRAINT membresia_check CHECK ((fecha_fin > fecha_inicio)),
    CONSTRAINT membresia_precio_check CHECK ((precio > (0)::numeric)),
    CONSTRAINT membresia_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['Basica'::character varying, 'Premium'::character varying, 'VIP'::character varying])::text[])))
);


ALTER TABLE public.membresia OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 25061)
-- Name: membresia_id_membresia_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.membresia_id_membresia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.membresia_id_membresia_seq OWNER TO postgres;

--
-- TOC entry 5088 (class 0 OID 0)
-- Dependencies: 234
-- Name: membresia_id_membresia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.membresia_id_membresia_seq OWNED BY public.membresia.id_membresia;


--
-- TOC entry 231 (class 1259 OID 24978)
-- Name: pago; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pago (
    id_pago integer NOT NULL,
    nro_factura integer NOT NULL,
    fecha_pago date DEFAULT CURRENT_DATE,
    monto numeric(10,2) NOT NULL,
    medio_pago character varying(20) NOT NULL,
    CONSTRAINT pago_medio_pago_check CHECK (((medio_pago)::text = ANY ((ARRAY['Efectivo'::character varying, 'Debito'::character varying, 'Credito'::character varying, 'Transferencia'::character varying])::text[]))),
    CONSTRAINT pago_monto_check CHECK ((monto > (0)::numeric))
);


ALTER TABLE public.pago OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 24977)
-- Name: pago_id_pago_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pago_id_pago_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pago_id_pago_seq OWNER TO postgres;

--
-- TOC entry 5089 (class 0 OID 0)
-- Dependencies: 230
-- Name: pago_id_pago_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pago_id_pago_seq OWNED BY public.pago.id_pago;


--
-- TOC entry 233 (class 1259 OID 25045)
-- Name: sala; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sala (
    id_sucursal integer NOT NULL,
    id_sala integer NOT NULL,
    tipo character varying(30) NOT NULL,
    capacidad integer NOT NULL,
    CONSTRAINT sala_capacidad_check CHECK ((capacidad > 0)),
    CONSTRAINT sala_tipo_check CHECK (((tipo)::text = ANY ((ARRAY['Musculacion'::character varying, 'Cardio'::character varying, 'Funcional'::character varying, 'Vestuarios'::character varying, 'Recepcion'::character varying])::text[])))
);


ALTER TABLE public.sala OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 24863)
-- Name: socio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.socio (
    dni character(8) NOT NULL,
    nombre character varying(30) NOT NULL,
    apellido character varying(30) NOT NULL,
    email character varying(80) NOT NULL,
    direccion character varying(100),
    provincia character varying(50) NOT NULL,
    fecha_nacimiento date NOT NULL,
    contacto_emergencia character varying(50),
    fecha_alta date DEFAULT CURRENT_DATE,
    estado character(1) DEFAULT 'A'::bpchar NOT NULL,
    id_sucursal integer NOT NULL,
    CONSTRAINT socio_dni_check CHECK ((dni ~ '^[0-9]{8}$'::text)),
    CONSTRAINT socio_email_check CHECK (((email)::text ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'::text)),
    CONSTRAINT socio_estado_check CHECK ((estado = ANY (ARRAY['A'::bpchar, 'I'::bpchar])))
);


ALTER TABLE public.socio OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 24851)
-- Name: sucursal; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sucursal (
    id_sucursal integer NOT NULL,
    nombre character varying(50) NOT NULL,
    ciudad character varying(40) NOT NULL,
    direccion character varying(100) NOT NULL,
    metros_cuadrados numeric(8,2) NOT NULL,
    horario_operacion character varying(50),
    CONSTRAINT sucursal_metros_cuadrados_check CHECK ((metros_cuadrados > (0)::numeric))
);


ALTER TABLE public.sucursal OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 24850)
-- Name: sucursal_id_sucursal_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sucursal_id_sucursal_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sucursal_id_sucursal_seq OWNER TO postgres;

--
-- TOC entry 5090 (class 0 OID 0)
-- Dependencies: 220
-- Name: sucursal_id_sucursal_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sucursal_id_sucursal_seq OWNED BY public.sucursal.id_sucursal;


--
-- TOC entry 219 (class 1259 OID 24831)
-- Name: telefono_socio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.telefono_socio (
    dni character(8) NOT NULL,
    telefono character varying(20) NOT NULL
);


ALTER TABLE public.telefono_socio OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 25083)
-- Name: trabaja_en; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trabaja_en (
    legajo integer NOT NULL,
    id_sucursal integer NOT NULL
);


ALTER TABLE public.trabaja_en OWNER TO postgres;

--
-- TOC entry 4821 (class 2604 OID 24904)
-- Name: clase id_clase; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clase ALTER COLUMN id_clase SET DEFAULT nextval('public.clase_id_clase_seq'::regclass);


--
-- TOC entry 4822 (class 2604 OID 24917)
-- Name: empleado legajo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empleado ALTER COLUMN legajo SET DEFAULT nextval('public.empleado_legajo_seq'::regclass);


--
-- TOC entry 4831 (class 2604 OID 25157)
-- Name: equipo id_equipo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipo ALTER COLUMN id_equipo SET DEFAULT nextval('public.equipo_id_equipo_seq'::regclass);


--
-- TOC entry 4823 (class 2604 OID 24936)
-- Name: factura nro_factura; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.factura ALTER COLUMN nro_factura SET DEFAULT nextval('public.factura_nro_factura_seq'::regclass);


--
-- TOC entry 4828 (class 2604 OID 25104)
-- Name: horario_clase id_horario; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.horario_clase ALTER COLUMN id_horario SET DEFAULT nextval('public.horario_clase_id_horario_seq'::regclass);


--
-- TOC entry 4826 (class 2604 OID 25065)
-- Name: membresia id_membresia; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membresia ALTER COLUMN id_membresia SET DEFAULT nextval('public.membresia_id_membresia_seq'::regclass);


--
-- TOC entry 4824 (class 2604 OID 24981)
-- Name: pago id_pago; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pago ALTER COLUMN id_pago SET DEFAULT nextval('public.pago_id_pago_seq'::regclass);


--
-- TOC entry 4818 (class 2604 OID 24854)
-- Name: sucursal id_sucursal; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sucursal ALTER COLUMN id_sucursal SET DEFAULT nextval('public.sucursal_id_sucursal_seq'::regclass);


--
-- TOC entry 5068 (class 0 OID 24996)
-- Dependencies: 232
-- Data for Name: certificacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.certificacion (legajo, nro_cert, tipo, institucion, fecha_vencimiento) FROM stdin;
1	1	Instructor de Yoga	UTN	2027-12-31
2	1	Atención al Cliente	Academia Fit	2028-06-30
3	1	Gestión Deportiva	Universidad Nacional	2029-05-15
\.


--
-- TOC entry 5060 (class 0 OID 24901)
-- Dependencies: 224
-- Data for Name: clase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clase (id_clase, nombre, tipo, descripcion, fecha) FROM stdin;
1	Pilates	Grupal	Ejercicios de fuerza y flexibilidad	2026-07-20
2	Zumba	Baile	Clase de baile aeróbico	2026-07-20
3	Funcional	Funcional	Entrenamiento funcional	2026-07-21
4	Boxeo	Combate	Entrenamiento de boxeo	2026-07-21
5	Kick Boxing	Combate	Entrenamiento de kick boxing	2026-07-22
6	Stretching	Flexibilidad	Ejercicios de estiramiento	2026-07-22
7	GAP	Musculacion	Glúteos, abdomen y piernas	2026-07-23
8	Body Pump	Musculacion	Entrenamiento con pesas	2026-07-23
9	Body Combat	Cardio	Entrenamiento cardiovascular	2026-07-24
10	Body Balance	Flexibilidad	Equilibrio y relajación	2026-07-24
11	HIIT	Cardio	Entrenamiento intervalado	2026-07-25
12	Indoor Bike	Cardio	Bicicleta fija	2026-07-25
13	Power Jump	Cardio	Ejercicios en mini trampolín	2026-07-26
14	TRX	Funcional	Entrenamiento con bandas	2026-07-26
15	Calistenia	Funcional	Ejercicios con peso corporal	2026-07-27
16	Running	Cardio	Entrenamiento de carrera	2026-07-27
17	Natacion	Acuatica	Clases de natación	2026-07-28
18	Aqua Gym	Acuatica	Gimnasia en el agua	2026-07-28
19	Musculacion Inicial	Musculacion	Rutinas para principiantes	2026-07-29
20	Musculacion Avanzada	Musculacion	Rutinas avanzadas	2026-07-29
21	Yoga Avanzado	Grupal	Yoga para nivel avanzado	2026-07-30
22	Pilates Avanzado	Grupal	Pilates avanzado	2026-07-30
23	Cross Training	Funcional	Circuitos funcionales	2026-07-31
24	Spinning Avanzado	Cardio	Spinning intenso	2026-07-31
25	Yoga Infantil	Grupal	Yoga para niños	2026-08-01
26	Pilates Reformer	Grupal	Pilates con máquinas	2026-08-01
27	Dance Fitness	Baile	Baile y fitness	2026-08-02
28	Ritmos Latinos	Baile	Clases de ritmos	2026-08-02
29	Aerobox	Combate	Boxeo aeróbico	2026-08-03
30	Defensa Personal	Combate	Técnicas básicas	2026-08-03
31	Power Fit	Funcional	Entrenamiento integral	2026-08-04
32	Circuito Funcional	Funcional	Circuitos de estaciones	2026-08-04
33	Abdominales	Musculacion	Trabajo abdominal	2026-08-05
34	Espalda Sana	Flexibilidad	Fortalecimiento lumbar	2026-08-05
35	Movilidad	Flexibilidad	Movilidad articular	2026-08-06
36	Senior Fit	Grupal	Actividad para adultos mayores	2026-08-06
37	Kids Fitness	Grupal	Actividad física infantil	2026-08-07
38	Cardio Express	Cardio	Cardio de 30 minutos	2026-08-07
39	Bootcamp	Funcional	Entrenamiento militar	2026-08-08
40	Strong Nation	Cardio	Entrenamiento con música	2026-08-08
41	Total Body	Musculacion	Trabajo corporal completo	2026-08-09
42	Fitness Mujer	Musculacion	Entrenamiento femenino	2026-08-09
43	Fitness Hombre	Musculacion	Entrenamiento masculino	2026-08-10
44	Yoga Terapéutico	Grupal	Yoga con fines terapéuticos	2026-08-10
45	Meditación	Bienestar	Relajación guiada	2026-08-11
46	Entrenamiento Personal	Personalizada	Sesión individual	2026-08-11
47	Preparación Física	Funcional	Preparación deportiva	2026-08-12
\.


--
-- TOC entry 5065 (class 0 OID 24958)
-- Dependencies: 229
-- Data for Name: detalle_factura; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.detalle_factura (nro_factura, nro_item, concepto, cantidad, precio_unitario, subtotal) FROM stdin;
1	1	Membresía Mensual	1	18500.00	18500.00
2	1	Membresía Mensual	1	18500.00	18500.00
3	1	Membresía Mensual	1	18500.00	18500.00
4	1	Membresía Mensual	1	18500.00	18500.00
5	1	Membresía Mensual	1	18500.00	18500.00
6	1	Membresía Mensual	1	18500.00	18500.00
7	1	Membresía Mensual	1	18500.00	18500.00
8	1	Membresía Mensual	1	18500.00	18500.00
9	1	Membresía Mensual	1	18500.00	18500.00
10	1	Membresía Mensual	1	18500.00	18500.00
11	1	Membresía Mensual	1	18500.00	18500.00
12	1	Membresía Mensual	1	18500.00	18500.00
13	1	Membresía Mensual	1	18500.00	18500.00
14	1	Membresía Mensual	1	18500.00	18500.00
15	1	Membresía Mensual	1	18500.00	18500.00
16	1	Membresía Mensual	1	18500.00	18500.00
17	1	Membresía Mensual	1	18500.00	18500.00
18	1	Membresía Mensual	1	18500.00	18500.00
19	1	Membresía Mensual	1	18500.00	18500.00
20	1	Membresía Mensual	1	18500.00	18500.00
21	1	Membresía Mensual	1	18500.00	18500.00
22	1	Membresía Mensual	1	18500.00	18500.00
23	1	Membresía Mensual	1	18500.00	18500.00
24	1	Membresía Mensual	1	18500.00	18500.00
25	1	Membresía Mensual	1	18500.00	18500.00
26	1	Membresía Mensual	1	18500.00	18500.00
27	1	Membresía Mensual	1	18500.00	18500.00
28	1	Membresía Mensual	1	19000.00	19000.00
29	1	Membresía Mensual	1	19000.00	19000.00
30	1	Membresía Mensual	1	19000.00	19000.00
31	1	Membresía Mensual	1	19000.00	19000.00
32	1	Membresía Mensual	1	19000.00	19000.00
33	1	Membresía Mensual	1	19000.00	19000.00
34	1	Membresía Mensual	1	19000.00	19000.00
35	1	Membresía Mensual	1	19000.00	19000.00
36	1	Membresía Mensual	1	19000.00	19000.00
37	1	Membresía Mensual	1	19000.00	19000.00
38	1	Membresía Mensual	1	19000.00	19000.00
39	1	Membresía Mensual	1	19000.00	19000.00
40	1	Membresía Mensual	1	19000.00	19000.00
41	1	Membresía Mensual	1	19000.00	19000.00
42	1	Membresía Mensual	1	19000.00	19000.00
43	1	Membresía Mensual	1	19000.00	19000.00
44	1	Membresía Mensual	1	19000.00	19000.00
45	1	Membresía Mensual	1	19000.00	19000.00
46	1	Membresía Mensual	1	19000.00	19000.00
47	1	Membresía Mensual	1	19000.00	19000.00
48	1	Membresía Mensual	1	19000.00	19000.00
49	1	Membresía Mensual	1	19000.00	19000.00
50	1	Membresía Mensual	1	19000.00	19000.00
51	1	Membresía Mensual	1	19000.00	19000.00
52	1	Membresía Mensual	1	19000.00	19000.00
53	1	Membresía Mensual	1	19000.00	19000.00
54	1	Membresía Mensual	1	19000.00	19000.00
55	1	Membresía Mensual	1	19500.00	19500.00
56	1	Membresía Mensual	1	19500.00	19500.00
57	1	Membresía Mensual	1	19500.00	19500.00
58	1	Membresía Mensual	1	19500.00	19500.00
59	1	Membresía Mensual	1	19500.00	19500.00
60	1	Membresía Mensual	1	19500.00	19500.00
61	1	Membresía Mensual	1	19500.00	19500.00
62	1	Membresía Mensual	1	19500.00	19500.00
63	1	Membresía Mensual	1	19500.00	19500.00
64	1	Membresía Mensual	1	19500.00	19500.00
65	1	Membresía Mensual	1	19500.00	19500.00
66	1	Membresía Mensual	1	19500.00	19500.00
67	1	Membresía Mensual	1	19500.00	19500.00
68	1	Membresía Mensual	1	19500.00	19500.00
69	1	Membresía Mensual	1	19500.00	19500.00
70	1	Membresía Mensual	1	19500.00	19500.00
71	1	Membresía Mensual	1	19500.00	19500.00
72	1	Membresía Mensual	1	19500.00	19500.00
73	1	Membresía Mensual	1	19500.00	19500.00
74	1	Membresía Mensual	1	19500.00	19500.00
75	1	Membresía Mensual	1	19500.00	19500.00
76	1	Membresía Mensual	1	19500.00	19500.00
77	1	Membresía Mensual	1	19500.00	19500.00
78	1	Membresía Mensual	1	19500.00	19500.00
79	1	Membresía Mensual	1	19500.00	19500.00
80	1	Membresía Mensual	1	19500.00	19500.00
81	1	Membresía Mensual	1	19500.00	19500.00
82	1	Membresía Mensual	1	20000.00	20000.00
83	1	Membresía Mensual	1	20000.00	20000.00
84	1	Membresía Mensual	1	20000.00	20000.00
85	1	Membresía Mensual	1	20000.00	20000.00
86	1	Membresía Mensual	1	20000.00	20000.00
87	1	Membresía Mensual	1	20000.00	20000.00
88	1	Membresía Mensual	1	20000.00	20000.00
89	1	Membresía Mensual	1	20000.00	20000.00
90	1	Membresía Mensual	1	20000.00	20000.00
91	1	Membresía Mensual	1	20000.00	20000.00
92	1	Membresía Mensual	1	20000.00	20000.00
93	1	Membresía Mensual	1	20000.00	20000.00
94	1	Membresía Mensual	1	20000.00	20000.00
95	1	Membresía Mensual	1	20000.00	20000.00
96	1	Membresía Mensual	1	20000.00	20000.00
97	1	Membresía Mensual	1	20000.00	20000.00
98	1	Membresía Mensual	1	20000.00	20000.00
99	1	Membresía Mensual	1	20000.00	20000.00
100	1	Membresía Mensual	1	20000.00	20000.00
101	1	Membresía Mensual	1	18500.00	18500.00
102	1	Membresía Mensual	1	18500.00	18500.00
103	1	Membresía Mensual	1	18500.00	18500.00
104	1	Membresía Mensual	1	18500.00	18500.00
105	1	Membresía Mensual	1	18500.00	18500.00
106	1	Membresía Mensual	1	18500.00	18500.00
107	1	Membresía Mensual	1	18500.00	18500.00
108	1	Membresía Mensual	1	18500.00	18500.00
109	1	Membresía Mensual	1	18500.00	18500.00
110	1	Membresía Mensual	1	18500.00	18500.00
111	1	Membresía Mensual	1	18500.00	18500.00
112	1	Membresía Mensual	1	18500.00	18500.00
113	1	Membresía Mensual	1	18500.00	18500.00
114	1	Membresía Mensual	1	18500.00	18500.00
115	1	Membresía Mensual	1	18500.00	18500.00
116	1	Membresía Mensual	1	18500.00	18500.00
117	1	Membresía Mensual	1	18500.00	18500.00
118	1	Membresía Mensual	1	18500.00	18500.00
119	1	Membresía Mensual	1	18500.00	18500.00
120	1	Membresía Mensual	1	18500.00	18500.00
121	1	Membresía Mensual	1	18500.00	18500.00
122	1	Membresía Mensual	1	18500.00	18500.00
123	1	Membresía Mensual	1	18500.00	18500.00
124	1	Membresía Mensual	1	18500.00	18500.00
125	1	Membresía Mensual	1	18500.00	18500.00
126	1	Membresía Mensual	1	18500.00	18500.00
127	1	Membresía Mensual	1	18500.00	18500.00
128	1	Membresía Mensual	1	19000.00	19000.00
129	1	Membresía Mensual	1	19000.00	19000.00
130	1	Membresía Mensual	1	19000.00	19000.00
131	1	Membresía Mensual	1	19000.00	19000.00
132	1	Membresía Mensual	1	19000.00	19000.00
133	1	Membresía Mensual	1	19000.00	19000.00
134	1	Membresía Mensual	1	19000.00	19000.00
135	1	Membresía Mensual	1	19000.00	19000.00
136	1	Membresía Mensual	1	19000.00	19000.00
137	1	Membresía Mensual	1	19000.00	19000.00
138	1	Membresía Mensual	1	19000.00	19000.00
139	1	Membresía Mensual	1	19000.00	19000.00
140	1	Membresía Mensual	1	19000.00	19000.00
141	1	Membresía Mensual	1	19000.00	19000.00
142	1	Membresía Mensual	1	19000.00	19000.00
143	1	Membresía Mensual	1	19000.00	19000.00
144	1	Membresía Mensual	1	19000.00	19000.00
145	1	Membresía Mensual	1	19000.00	19000.00
146	1	Membresía Mensual	1	19000.00	19000.00
147	1	Membresía Mensual	1	19000.00	19000.00
148	1	Membresía Mensual	1	19000.00	19000.00
149	1	Membresía Mensual	1	19000.00	19000.00
150	1	Membresía Mensual	1	19000.00	19000.00
151	1	Membresía Mensual	1	19000.00	19000.00
152	1	Membresía Mensual	1	19000.00	19000.00
153	1	Membresía Mensual	1	19000.00	19000.00
154	1	Membresía Mensual	1	19000.00	19000.00
155	1	Membresía Mensual	1	19500.00	19500.00
156	1	Membresía Mensual	1	19500.00	19500.00
157	1	Membresía Mensual	1	19500.00	19500.00
158	1	Membresía Mensual	1	19500.00	19500.00
159	1	Membresía Mensual	1	19500.00	19500.00
160	1	Membresía Mensual	1	19500.00	19500.00
161	1	Membresía Mensual	1	19500.00	19500.00
162	1	Membresía Mensual	1	19500.00	19500.00
163	1	Membresía Mensual	1	19500.00	19500.00
164	1	Membresía Mensual	1	19500.00	19500.00
165	1	Membresía Mensual	1	19500.00	19500.00
166	1	Membresía Mensual	1	19500.00	19500.00
167	1	Membresía Mensual	1	19500.00	19500.00
168	1	Membresía Mensual	1	19500.00	19500.00
169	1	Membresía Mensual	1	19500.00	19500.00
170	1	Membresía Mensual	1	19500.00	19500.00
171	1	Membresía Mensual	1	19500.00	19500.00
172	1	Membresía Mensual	1	19500.00	19500.00
173	1	Membresía Mensual	1	19500.00	19500.00
174	1	Membresía Mensual	1	19500.00	19500.00
175	1	Membresía Mensual	1	19500.00	19500.00
176	1	Membresía Mensual	1	19500.00	19500.00
177	1	Membresía Mensual	1	19500.00	19500.00
178	1	Membresía Mensual	1	19500.00	19500.00
179	1	Membresía Mensual	1	19500.00	19500.00
180	1	Membresía Mensual	1	19500.00	19500.00
181	1	Membresía Mensual	1	19500.00	19500.00
182	1	Membresía Mensual	1	20000.00	20000.00
183	1	Membresía Mensual	1	20000.00	20000.00
184	1	Membresía Mensual	1	20000.00	20000.00
185	1	Membresía Mensual	1	20000.00	20000.00
186	1	Membresía Mensual	1	20000.00	20000.00
187	1	Membresía Mensual	1	20000.00	20000.00
188	1	Membresía Mensual	1	20000.00	20000.00
189	1	Membresía Mensual	1	20000.00	20000.00
190	1	Membresía Mensual	1	20000.00	20000.00
191	1	Membresía Mensual	1	20000.00	20000.00
192	1	Membresía Mensual	1	20000.00	20000.00
193	1	Membresía Mensual	1	20000.00	20000.00
194	1	Membresía Mensual	1	20000.00	20000.00
195	1	Membresía Mensual	1	20000.00	20000.00
196	1	Membresía Mensual	1	20000.00	20000.00
197	1	Membresía Mensual	1	20000.00	20000.00
198	1	Membresía Mensual	1	20000.00	20000.00
199	1	Membresía Mensual	1	20000.00	20000.00
200	1	Membresía Mensual	1	20000.00	20000.00
\.


--
-- TOC entry 5062 (class 0 OID 24914)
-- Dependencies: 226
-- Data for Name: empleado; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.empleado (legajo, dni, nombre, apellido, rol, fecha_ingreso, sueldo) FROM stdin;
1	30444555	Pedro	Garcia	Profesor	2021-02-10	450000.00
2	30555666	Laura	Martinez	Profesor	2022-01-15	450000.00
3	30666777	Miguel	Romero	Profesor	2020-08-20	480000.00
4	30777888	Carolina	Ruiz	Recepcionista	2023-03-05	380000.00
5	30888999	Fernando	Sanchez	Profesor	2021-11-12	450000.00
6	30999000	Gabriela	Molina	Gerente	2019-07-18	750000.00
7	31000111	Andres	Silva	Profesor	2022-06-22	430000.00
8	31111222	Natalia	Paz	Recepcionista	2023-01-30	380000.00
9	31222333	Ricardo	Torres	Profesor	2020-10-14	480000.00
10	31333444	Patricia	Castro	Recepcionista	2021-04-11	350000.00
11	31444555	Sebastian	Herrera	Profesor	2022-09-07	430000.00
12	31555666	Daniela	Acosta	Profesor	2023-02-28	410000.00
13	31666777	Esteban	Juarez	Profesor	2024-03-15	420000.00
14	31777888	Sofia	Alvarez	Administrador	2022-11-10	500000.00
15	31888999	Mateo	Gomez	Profesor	2023-08-05	410000.00
\.


--
-- TOC entry 5077 (class 0 OID 25154)
-- Dependencies: 241
-- Data for Name: equipo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.equipo (id_equipo, id_sucursal, id_sala, tipo, marca, modelo, fecha_adquisicion, fecha_mantenimiento, estado) FROM stdin;
1	1	1	Cinta	Technogym	Run500	2024-01-10	2024-06-10	Disponible
2	2	1	Bicicleta	LifeFitness	Bike300	2024-02-15	2024-07-15	Disponible
3	3	1	Eliptico	Technogym	E700	2024-03-12	2024-08-12	Disponible
4	4	1	Banco Plano	BodySolid	BP100	2024-01-18	2024-06-18	Disponible
5	5	1	Barra Olimpica	Rogue	R2025	2024-02-20	2024-07-20	Disponible
6	6	1	Mancuernas	Hex	20kg	2024-03-10	2024-08-10	Disponible
7	7	1	Remo	Concept2	ModelD	2024-02-11	2024-07-11	Disponible
8	8	1	Prensa	Matrix	PX200	2024-01-22	2024-06-22	Disponible
9	9	1	Polea	Technogym	CableX	2024-04-01	2024-09-01	Disponible
10	10	1	Escaladora	LifeFitness	Step500	2024-05-03	2024-10-03	Disponible
11	11	1	Banco Inclinado	BodySolid	BI300	2024-02-15	2024-07-15	Disponible
12	12	1	Rack	Rogue	RX100	2024-03-08	2024-08-08	Disponible
13	13	1	Smith	Technogym	Smith900	2024-03-20	2024-08-20	Disponible
14	14	1	Bicicleta	LifeFitness	Bike500	2024-04-18	2024-09-18	Disponible
15	15	1	Cinta	Technogym	Run700	2024-05-12	2024-10-12	Disponible
\.


--
-- TOC entry 5064 (class 0 OID 24933)
-- Dependencies: 228
-- Data for Name: factura; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.factura (nro_factura, socio_dni, id_sucursal, fecha_emision, monto_total, estado, fecha_vencimiento) FROM stdin;
1	40444555	1	2026-07-15	18500.00	Pendiente	2026-08-15
2	40555666	2	2026-07-15	18500.00	Pendiente	2026-08-15
3	40666777	3	2026-07-15	18500.00	Pendiente	2026-08-15
4	40777888	4	2026-07-15	18500.00	Pendiente	2026-08-15
5	40888999	5	2026-07-15	18500.00	Pendiente	2026-08-15
6	40999000	6	2026-07-15	18500.00	Pendiente	2026-08-15
7	41000111	7	2026-07-15	18500.00	Pendiente	2026-08-15
8	41111222	8	2026-07-15	18500.00	Pendiente	2026-08-15
9	41222333	9	2026-07-15	18500.00	Pendiente	2026-08-15
10	41333444	10	2026-07-15	18500.00	Pendiente	2026-08-15
11	41444555	11	2026-07-15	18500.00	Pendiente	2026-08-15
12	41555666	12	2026-07-15	18500.00	Pendiente	2026-08-15
13	41666777	13	2026-07-15	18500.00	Pendiente	2026-08-15
14	41777888	14	2026-07-15	18500.00	Pendiente	2026-08-15
15	41888999	15	2026-07-15	18500.00	Pendiente	2026-08-15
16	41999000	1	2026-07-15	18500.00	Pendiente	2026-08-15
17	42000111	2	2026-07-15	18500.00	Pendiente	2026-08-15
18	42111222	3	2026-07-15	18500.00	Pendiente	2026-08-15
19	42222333	4	2026-07-15	18500.00	Pendiente	2026-08-15
20	42333444	5	2026-07-15	18500.00	Pendiente	2026-08-15
21	42444555	6	2026-07-15	18500.00	Pendiente	2026-08-15
22	42555666	7	2026-07-15	18500.00	Pendiente	2026-08-15
23	42666777	8	2026-07-15	18500.00	Pendiente	2026-08-15
24	42777888	9	2026-07-15	18500.00	Pendiente	2026-08-15
25	42888999	10	2026-07-15	18500.00	Pendiente	2026-08-15
26	42999000	11	2026-07-15	18500.00	Pendiente	2026-08-15
27	43000111	12	2026-07-15	18500.00	Pendiente	2026-08-15
28	40444555	1	2026-07-14	19000.00	Pagada	2026-08-15
29	40555666	2	2026-07-14	19000.00	Pagada	2026-08-15
30	40666777	3	2026-07-14	19000.00	Pagada	2026-08-15
31	40777888	4	2026-07-14	19000.00	Pagada	2026-08-15
32	40888999	5	2026-07-14	19000.00	Pagada	2026-08-15
33	40999000	6	2026-07-14	19000.00	Pagada	2026-08-15
34	41000111	7	2026-07-14	19000.00	Pagada	2026-08-15
35	41111222	8	2026-07-14	19000.00	Pagada	2026-08-15
36	41222333	9	2026-07-14	19000.00	Pagada	2026-08-15
37	41333444	10	2026-07-14	19000.00	Pagada	2026-08-15
38	41444555	11	2026-07-14	19000.00	Pagada	2026-08-15
39	41555666	12	2026-07-14	19000.00	Pagada	2026-08-15
40	41666777	13	2026-07-14	19000.00	Pagada	2026-08-15
41	41777888	14	2026-07-14	19000.00	Pagada	2026-08-15
42	41888999	15	2026-07-14	19000.00	Pagada	2026-08-15
43	41999000	1	2026-07-14	19000.00	Pagada	2026-08-15
44	42000111	2	2026-07-14	19000.00	Pagada	2026-08-15
45	42111222	3	2026-07-14	19000.00	Pagada	2026-08-15
46	42222333	4	2026-07-14	19000.00	Pagada	2026-08-15
47	42333444	5	2026-07-14	19000.00	Pagada	2026-08-15
48	42444555	6	2026-07-14	19000.00	Pagada	2026-08-15
49	42555666	7	2026-07-14	19000.00	Pagada	2026-08-15
50	42666777	8	2026-07-14	19000.00	Pagada	2026-08-15
51	42777888	9	2026-07-14	19000.00	Pagada	2026-08-15
52	42888999	10	2026-07-14	19000.00	Pagada	2026-08-15
53	42999000	11	2026-07-14	19000.00	Pagada	2026-08-15
54	43000111	12	2026-07-14	19000.00	Pagada	2026-08-15
55	40444555	1	2026-07-13	19500.00	Pendiente	2026-08-15
56	40555666	2	2026-07-13	19500.00	Pendiente	2026-08-15
57	40666777	3	2026-07-13	19500.00	Pendiente	2026-08-15
58	40777888	4	2026-07-13	19500.00	Pendiente	2026-08-15
59	40888999	5	2026-07-13	19500.00	Pendiente	2026-08-15
60	40999000	6	2026-07-13	19500.00	Pendiente	2026-08-15
61	41000111	7	2026-07-13	19500.00	Pendiente	2026-08-15
62	41111222	8	2026-07-13	19500.00	Pendiente	2026-08-15
63	41222333	9	2026-07-13	19500.00	Pendiente	2026-08-15
64	41333444	10	2026-07-13	19500.00	Pendiente	2026-08-15
65	41444555	11	2026-07-13	19500.00	Pendiente	2026-08-15
66	41555666	12	2026-07-13	19500.00	Pendiente	2026-08-15
67	41666777	13	2026-07-13	19500.00	Pendiente	2026-08-15
68	41777888	14	2026-07-13	19500.00	Pendiente	2026-08-15
69	41888999	15	2026-07-13	19500.00	Pendiente	2026-08-15
70	41999000	1	2026-07-13	19500.00	Pendiente	2026-08-15
71	42000111	2	2026-07-13	19500.00	Pendiente	2026-08-15
72	42111222	3	2026-07-13	19500.00	Pendiente	2026-08-15
73	42222333	4	2026-07-13	19500.00	Pendiente	2026-08-15
74	42333444	5	2026-07-13	19500.00	Pendiente	2026-08-15
75	42444555	6	2026-07-13	19500.00	Pendiente	2026-08-15
76	42555666	7	2026-07-13	19500.00	Pendiente	2026-08-15
77	42666777	8	2026-07-13	19500.00	Pendiente	2026-08-15
78	42777888	9	2026-07-13	19500.00	Pendiente	2026-08-15
79	42888999	10	2026-07-13	19500.00	Pendiente	2026-08-15
80	42999000	11	2026-07-13	19500.00	Pendiente	2026-08-15
81	43000111	12	2026-07-13	19500.00	Pendiente	2026-08-15
82	40444555	1	2026-07-12	20000.00	Pagada	2026-08-15
83	40555666	2	2026-07-12	20000.00	Pagada	2026-08-15
84	40666777	3	2026-07-12	20000.00	Pagada	2026-08-15
85	40777888	4	2026-07-12	20000.00	Pagada	2026-08-15
86	40888999	5	2026-07-12	20000.00	Pagada	2026-08-15
87	40999000	6	2026-07-12	20000.00	Pagada	2026-08-15
88	41000111	7	2026-07-12	20000.00	Pagada	2026-08-15
89	41111222	8	2026-07-12	20000.00	Pagada	2026-08-15
90	41222333	9	2026-07-12	20000.00	Pagada	2026-08-15
91	41333444	10	2026-07-12	20000.00	Pagada	2026-08-15
92	41444555	11	2026-07-12	20000.00	Pagada	2026-08-15
93	41555666	12	2026-07-12	20000.00	Pagada	2026-08-15
94	41666777	13	2026-07-12	20000.00	Pagada	2026-08-15
95	41777888	14	2026-07-12	20000.00	Pagada	2026-08-15
96	41888999	15	2026-07-12	20000.00	Pagada	2026-08-15
97	41999000	1	2026-07-12	20000.00	Pagada	2026-08-15
98	42000111	2	2026-07-12	20000.00	Pagada	2026-08-15
99	42111222	3	2026-07-12	20000.00	Pagada	2026-08-15
100	42222333	4	2026-07-12	20000.00	Pagada	2026-08-15
101	40444555	1	2026-07-15	18500.00	Pendiente	2026-08-15
102	40555666	2	2026-07-15	18500.00	Pendiente	2026-08-15
103	40666777	3	2026-07-15	18500.00	Pendiente	2026-08-15
104	40777888	4	2026-07-15	18500.00	Pendiente	2026-08-15
105	40888999	5	2026-07-15	18500.00	Pendiente	2026-08-15
106	40999000	6	2026-07-15	18500.00	Pendiente	2026-08-15
107	41000111	7	2026-07-15	18500.00	Pendiente	2026-08-15
108	41111222	8	2026-07-15	18500.00	Pendiente	2026-08-15
109	41222333	9	2026-07-15	18500.00	Pendiente	2026-08-15
110	41333444	10	2026-07-15	18500.00	Pendiente	2026-08-15
111	41444555	11	2026-07-15	18500.00	Pendiente	2026-08-15
112	41555666	12	2026-07-15	18500.00	Pendiente	2026-08-15
113	41666777	13	2026-07-15	18500.00	Pendiente	2026-08-15
114	41777888	14	2026-07-15	18500.00	Pendiente	2026-08-15
115	41888999	15	2026-07-15	18500.00	Pendiente	2026-08-15
116	41999000	1	2026-07-15	18500.00	Pendiente	2026-08-15
117	42000111	2	2026-07-15	18500.00	Pendiente	2026-08-15
118	42111222	3	2026-07-15	18500.00	Pendiente	2026-08-15
119	42222333	4	2026-07-15	18500.00	Pendiente	2026-08-15
120	42333444	5	2026-07-15	18500.00	Pendiente	2026-08-15
121	42444555	6	2026-07-15	18500.00	Pendiente	2026-08-15
122	42555666	7	2026-07-15	18500.00	Pendiente	2026-08-15
123	42666777	8	2026-07-15	18500.00	Pendiente	2026-08-15
124	42777888	9	2026-07-15	18500.00	Pendiente	2026-08-15
125	42888999	10	2026-07-15	18500.00	Pendiente	2026-08-15
126	42999000	11	2026-07-15	18500.00	Pendiente	2026-08-15
127	43000111	12	2026-07-15	18500.00	Pendiente	2026-08-15
128	40444555	1	2026-07-14	19000.00	Pagada	2026-08-15
129	40555666	2	2026-07-14	19000.00	Pagada	2026-08-15
130	40666777	3	2026-07-14	19000.00	Pagada	2026-08-15
131	40777888	4	2026-07-14	19000.00	Pagada	2026-08-15
132	40888999	5	2026-07-14	19000.00	Pagada	2026-08-15
133	40999000	6	2026-07-14	19000.00	Pagada	2026-08-15
134	41000111	7	2026-07-14	19000.00	Pagada	2026-08-15
135	41111222	8	2026-07-14	19000.00	Pagada	2026-08-15
136	41222333	9	2026-07-14	19000.00	Pagada	2026-08-15
137	41333444	10	2026-07-14	19000.00	Pagada	2026-08-15
138	41444555	11	2026-07-14	19000.00	Pagada	2026-08-15
139	41555666	12	2026-07-14	19000.00	Pagada	2026-08-15
140	41666777	13	2026-07-14	19000.00	Pagada	2026-08-15
141	41777888	14	2026-07-14	19000.00	Pagada	2026-08-15
142	41888999	15	2026-07-14	19000.00	Pagada	2026-08-15
143	41999000	1	2026-07-14	19000.00	Pagada	2026-08-15
144	42000111	2	2026-07-14	19000.00	Pagada	2026-08-15
145	42111222	3	2026-07-14	19000.00	Pagada	2026-08-15
146	42222333	4	2026-07-14	19000.00	Pagada	2026-08-15
147	42333444	5	2026-07-14	19000.00	Pagada	2026-08-15
148	42444555	6	2026-07-14	19000.00	Pagada	2026-08-15
149	42555666	7	2026-07-14	19000.00	Pagada	2026-08-15
150	42666777	8	2026-07-14	19000.00	Pagada	2026-08-15
151	42777888	9	2026-07-14	19000.00	Pagada	2026-08-15
152	42888999	10	2026-07-14	19000.00	Pagada	2026-08-15
153	42999000	11	2026-07-14	19000.00	Pagada	2026-08-15
154	43000111	12	2026-07-14	19000.00	Pagada	2026-08-15
155	40444555	1	2026-07-13	19500.00	Pendiente	2026-08-15
156	40555666	2	2026-07-13	19500.00	Pendiente	2026-08-15
157	40666777	3	2026-07-13	19500.00	Pendiente	2026-08-15
158	40777888	4	2026-07-13	19500.00	Pendiente	2026-08-15
159	40888999	5	2026-07-13	19500.00	Pendiente	2026-08-15
160	40999000	6	2026-07-13	19500.00	Pendiente	2026-08-15
161	41000111	7	2026-07-13	19500.00	Pendiente	2026-08-15
162	41111222	8	2026-07-13	19500.00	Pendiente	2026-08-15
163	41222333	9	2026-07-13	19500.00	Pendiente	2026-08-15
164	41333444	10	2026-07-13	19500.00	Pendiente	2026-08-15
165	41444555	11	2026-07-13	19500.00	Pendiente	2026-08-15
166	41555666	12	2026-07-13	19500.00	Pendiente	2026-08-15
167	41666777	13	2026-07-13	19500.00	Pendiente	2026-08-15
168	41777888	14	2026-07-13	19500.00	Pendiente	2026-08-15
169	41888999	15	2026-07-13	19500.00	Pendiente	2026-08-15
170	41999000	1	2026-07-13	19500.00	Pendiente	2026-08-15
171	42000111	2	2026-07-13	19500.00	Pendiente	2026-08-15
172	42111222	3	2026-07-13	19500.00	Pendiente	2026-08-15
173	42222333	4	2026-07-13	19500.00	Pendiente	2026-08-15
174	42333444	5	2026-07-13	19500.00	Pendiente	2026-08-15
175	42444555	6	2026-07-13	19500.00	Pendiente	2026-08-15
176	42555666	7	2026-07-13	19500.00	Pendiente	2026-08-15
177	42666777	8	2026-07-13	19500.00	Pendiente	2026-08-15
178	42777888	9	2026-07-13	19500.00	Pendiente	2026-08-15
179	42888999	10	2026-07-13	19500.00	Pendiente	2026-08-15
180	42999000	11	2026-07-13	19500.00	Pendiente	2026-08-15
181	43000111	12	2026-07-13	19500.00	Pendiente	2026-08-15
182	40444555	1	2026-07-12	20000.00	Pagada	2026-08-15
183	40555666	2	2026-07-12	20000.00	Pagada	2026-08-15
184	40666777	3	2026-07-12	20000.00	Pagada	2026-08-15
185	40777888	4	2026-07-12	20000.00	Pagada	2026-08-15
186	40888999	5	2026-07-12	20000.00	Pagada	2026-08-15
187	40999000	6	2026-07-12	20000.00	Pagada	2026-08-15
188	41000111	7	2026-07-12	20000.00	Pagada	2026-08-15
189	41111222	8	2026-07-12	20000.00	Pagada	2026-08-15
190	41222333	9	2026-07-12	20000.00	Pagada	2026-08-15
191	41333444	10	2026-07-12	20000.00	Pagada	2026-08-15
192	41444555	11	2026-07-12	20000.00	Pagada	2026-08-15
193	41555666	12	2026-07-12	20000.00	Pagada	2026-08-15
194	41666777	13	2026-07-12	20000.00	Pagada	2026-08-15
195	41777888	14	2026-07-12	20000.00	Pagada	2026-08-15
196	41888999	15	2026-07-12	20000.00	Pagada	2026-08-15
197	41999000	1	2026-07-12	20000.00	Pagada	2026-08-15
198	42000111	2	2026-07-12	20000.00	Pagada	2026-08-15
199	42111222	3	2026-07-12	20000.00	Pagada	2026-08-15
200	42222333	4	2026-07-12	20000.00	Pagada	2026-08-15
\.


--
-- TOC entry 5074 (class 0 OID 25101)
-- Dependencies: 238
-- Data for Name: horario_clase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.horario_clase (id_horario, id_clase, legajo, id_sucursal, dia, hora_inicio, hora_fin, cupo_max) FROM stdin;
1	1	1	1	Lunes	08:00:00	09:00:00	20
2	2	2	2	Martes	09:00:00	10:00:00	20
3	3	3	3	Miercoles	10:00:00	11:00:00	20
4	4	4	4	Jueves	11:00:00	12:00:00	25
5	5	5	5	Viernes	12:00:00	13:00:00	20
6	6	6	6	Sabado	08:00:00	09:00:00	30
7	7	7	7	Lunes	17:00:00	18:00:00	25
8	8	8	8	Martes	18:00:00	19:00:00	20
9	9	9	9	Miercoles	19:00:00	20:00:00	30
10	10	10	10	Jueves	20:00:00	21:00:00	20
11	11	11	11	Viernes	09:00:00	10:00:00	20
12	12	12	12	Sabado	10:00:00	11:00:00	25
13	13	13	13	Lunes	11:00:00	12:00:00	20
14	14	14	14	Martes	15:00:00	16:00:00	25
15	15	15	15	Miercoles	16:00:00	17:00:00	20
\.


--
-- TOC entry 5075 (class 0 OID 25132)
-- Dependencies: 239
-- Data for Name: inscripcion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inscripcion (socio_dni, id_horario, fecha_inscripcion, estado, asistio) FROM stdin;
40444555	1	2026-07-15	Inscripto	f
40555666	1	2026-07-15	Inscripto	f
40666777	1	2026-07-15	Inscripto	f
40777888	1	2026-07-15	Inscripto	f
40888999	1	2026-07-15	Inscripto	f
40999000	1	2026-07-15	Inscripto	f
41000111	1	2026-07-15	Inscripto	f
41111222	1	2026-07-15	Inscripto	f
41222333	1	2026-07-15	Inscripto	f
41333444	1	2026-07-15	Inscripto	f
41444555	1	2026-07-15	Inscripto	f
41555666	1	2026-07-15	Inscripto	f
41666777	1	2026-07-15	Inscripto	f
41777888	1	2026-07-15	Inscripto	f
41888999	1	2026-07-15	Inscripto	f
41999000	1	2026-07-15	Inscripto	f
42000111	1	2026-07-15	Inscripto	f
42111222	1	2026-07-15	Inscripto	f
42222333	1	2026-07-15	Inscripto	f
42333444	1	2026-07-15	Inscripto	f
42444555	1	2026-07-15	Inscripto	f
42555666	1	2026-07-15	Inscripto	f
42666777	1	2026-07-15	Inscripto	f
42777888	1	2026-07-15	Inscripto	f
42888999	1	2026-07-15	Inscripto	f
42999000	1	2026-07-15	Inscripto	f
43000111	1	2026-07-15	Inscripto	f
40444555	2	2026-07-14	Inscripto	t
40555666	2	2026-07-14	Inscripto	t
40666777	2	2026-07-14	Inscripto	t
40777888	2	2026-07-14	Inscripto	t
40888999	2	2026-07-14	Inscripto	t
40999000	2	2026-07-14	Inscripto	t
41000111	2	2026-07-14	Inscripto	t
41111222	2	2026-07-14	Inscripto	t
41222333	2	2026-07-14	Inscripto	t
41333444	2	2026-07-14	Inscripto	t
41444555	2	2026-07-14	Inscripto	t
41555666	2	2026-07-14	Inscripto	t
41666777	2	2026-07-14	Inscripto	t
41777888	2	2026-07-14	Inscripto	t
41888999	2	2026-07-14	Inscripto	t
41999000	2	2026-07-14	Inscripto	t
42000111	2	2026-07-14	Inscripto	t
42111222	2	2026-07-14	Inscripto	t
42222333	2	2026-07-14	Inscripto	t
42333444	2	2026-07-14	Inscripto	t
42444555	2	2026-07-14	Inscripto	t
42555666	2	2026-07-14	Inscripto	t
42666777	2	2026-07-14	Inscripto	t
42777888	2	2026-07-14	Inscripto	t
42888999	2	2026-07-14	Inscripto	t
42999000	2	2026-07-14	Inscripto	t
43000111	2	2026-07-14	Inscripto	t
40444555	3	2026-07-13	Inscripto	f
40555666	3	2026-07-13	Inscripto	f
40666777	3	2026-07-13	Inscripto	f
40777888	3	2026-07-13	Inscripto	f
40888999	3	2026-07-13	Inscripto	f
40999000	3	2026-07-13	Inscripto	f
41000111	3	2026-07-13	Inscripto	f
41111222	3	2026-07-13	Inscripto	f
41222333	3	2026-07-13	Inscripto	f
41333444	3	2026-07-13	Inscripto	f
41444555	3	2026-07-13	Inscripto	f
41555666	3	2026-07-13	Inscripto	f
41666777	3	2026-07-13	Inscripto	f
41777888	3	2026-07-13	Inscripto	f
41888999	3	2026-07-13	Inscripto	f
41999000	3	2026-07-13	Inscripto	f
42000111	3	2026-07-13	Inscripto	f
42111222	3	2026-07-13	Inscripto	f
42222333	3	2026-07-13	Inscripto	f
42333444	3	2026-07-13	Inscripto	f
42444555	3	2026-07-13	Inscripto	f
42555666	3	2026-07-13	Inscripto	f
42666777	3	2026-07-13	Inscripto	f
42777888	3	2026-07-13	Inscripto	f
42888999	3	2026-07-13	Inscripto	f
42999000	3	2026-07-13	Inscripto	f
43000111	3	2026-07-13	Inscripto	f
40444555	4	2026-07-12	Inscripto	t
40555666	4	2026-07-12	Inscripto	t
40666777	4	2026-07-12	Inscripto	t
40777888	4	2026-07-12	Inscripto	t
40888999	4	2026-07-12	Inscripto	t
40999000	4	2026-07-12	Inscripto	t
41000111	4	2026-07-12	Inscripto	t
41111222	4	2026-07-12	Inscripto	t
41222333	4	2026-07-12	Inscripto	t
41333444	4	2026-07-12	Inscripto	t
41444555	4	2026-07-12	Inscripto	t
41555666	4	2026-07-12	Inscripto	t
41666777	4	2026-07-12	Inscripto	t
41777888	4	2026-07-12	Inscripto	t
41888999	4	2026-07-12	Inscripto	t
41999000	4	2026-07-12	Inscripto	t
42000111	4	2026-07-12	Inscripto	t
42111222	4	2026-07-12	Inscripto	t
42222333	4	2026-07-12	Inscripto	t
42333444	4	2026-07-12	Inscripto	t
42444555	4	2026-07-12	Inscripto	t
42555666	4	2026-07-12	Inscripto	t
42666777	4	2026-07-12	Inscripto	t
42777888	4	2026-07-12	Inscripto	t
42888999	4	2026-07-12	Inscripto	t
42999000	4	2026-07-12	Inscripto	t
43000111	4	2026-07-12	Inscripto	t
40444555	5	2026-07-11	Lista_Espera	f
40555666	5	2026-07-11	Lista_Espera	f
40666777	5	2026-07-11	Lista_Espera	f
40777888	5	2026-07-11	Lista_Espera	f
40888999	5	2026-07-11	Lista_Espera	f
40999000	5	2026-07-11	Lista_Espera	f
41000111	5	2026-07-11	Lista_Espera	f
41111222	5	2026-07-11	Lista_Espera	f
41222333	5	2026-07-11	Lista_Espera	f
41333444	5	2026-07-11	Lista_Espera	f
41444555	5	2026-07-11	Lista_Espera	f
41555666	5	2026-07-11	Lista_Espera	f
41666777	5	2026-07-11	Lista_Espera	f
41777888	5	2026-07-11	Lista_Espera	f
41888999	5	2026-07-11	Lista_Espera	f
41999000	5	2026-07-11	Lista_Espera	f
42000111	5	2026-07-11	Lista_Espera	f
42111222	5	2026-07-11	Lista_Espera	f
42222333	5	2026-07-11	Lista_Espera	f
42333444	5	2026-07-11	Lista_Espera	f
42444555	5	2026-07-11	Lista_Espera	f
42555666	5	2026-07-11	Lista_Espera	f
42666777	5	2026-07-11	Lista_Espera	f
42777888	5	2026-07-11	Lista_Espera	f
42888999	5	2026-07-11	Lista_Espera	f
42999000	5	2026-07-11	Lista_Espera	f
43000111	5	2026-07-11	Lista_Espera	f
40444555	6	2026-07-10	Inscripto	t
40555666	6	2026-07-10	Inscripto	t
40666777	6	2026-07-10	Inscripto	t
40777888	6	2026-07-10	Inscripto	t
40888999	6	2026-07-10	Inscripto	t
40999000	6	2026-07-10	Inscripto	t
41000111	6	2026-07-10	Inscripto	t
41111222	6	2026-07-10	Inscripto	t
41222333	6	2026-07-10	Inscripto	t
41333444	6	2026-07-10	Inscripto	t
41444555	6	2026-07-10	Inscripto	t
41555666	6	2026-07-10	Inscripto	t
41666777	6	2026-07-10	Inscripto	t
41777888	6	2026-07-10	Inscripto	t
41888999	6	2026-07-10	Inscripto	t
41999000	6	2026-07-10	Inscripto	t
42000111	6	2026-07-10	Inscripto	t
42111222	6	2026-07-10	Inscripto	t
42222333	6	2026-07-10	Inscripto	t
42333444	6	2026-07-10	Inscripto	t
42444555	6	2026-07-10	Inscripto	t
42555666	6	2026-07-10	Inscripto	t
42666777	6	2026-07-10	Inscripto	t
42777888	6	2026-07-10	Inscripto	t
42888999	6	2026-07-10	Inscripto	t
42999000	6	2026-07-10	Inscripto	t
43000111	6	2026-07-10	Inscripto	t
40444555	7	2026-07-09	Inscripto	f
40555666	7	2026-07-09	Inscripto	f
40666777	7	2026-07-09	Inscripto	f
40777888	7	2026-07-09	Inscripto	f
40888999	7	2026-07-09	Inscripto	f
40999000	7	2026-07-09	Inscripto	f
41000111	7	2026-07-09	Inscripto	f
41111222	7	2026-07-09	Inscripto	f
41222333	7	2026-07-09	Inscripto	f
41333444	7	2026-07-09	Inscripto	f
41444555	7	2026-07-09	Inscripto	f
41555666	7	2026-07-09	Inscripto	f
41666777	7	2026-07-09	Inscripto	f
41777888	7	2026-07-09	Inscripto	f
41888999	7	2026-07-09	Inscripto	f
41999000	7	2026-07-09	Inscripto	f
42000111	7	2026-07-09	Inscripto	f
42111222	7	2026-07-09	Inscripto	f
42222333	7	2026-07-09	Inscripto	f
42333444	7	2026-07-09	Inscripto	f
42444555	7	2026-07-09	Inscripto	f
42555666	7	2026-07-09	Inscripto	f
42666777	7	2026-07-09	Inscripto	f
42777888	7	2026-07-09	Inscripto	f
42888999	7	2026-07-09	Inscripto	f
42999000	7	2026-07-09	Inscripto	f
43000111	7	2026-07-09	Inscripto	f
40444555	8	2026-07-08	Inscripto	t
40555666	8	2026-07-08	Inscripto	t
40666777	8	2026-07-08	Inscripto	t
40777888	8	2026-07-08	Inscripto	t
40888999	8	2026-07-08	Inscripto	t
40999000	8	2026-07-08	Inscripto	t
41000111	8	2026-07-08	Inscripto	t
41111222	8	2026-07-08	Inscripto	t
41222333	8	2026-07-08	Inscripto	t
41333444	8	2026-07-08	Inscripto	t
41444555	8	2026-07-08	Inscripto	t
\.


--
-- TOC entry 5071 (class 0 OID 25062)
-- Dependencies: 235
-- Data for Name: membresia; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.membresia (id_membresia, socio_dni, tipo, precio, fecha_inicio, fecha_fin, estado) FROM stdin;
4	40444555	Premium	25000.00	2026-01-01	2026-12-31	ACTIVA
5	40555666	VIP	35000.00	2026-02-01	2027-01-31	ACTIVA
6	40666777	Basica	18000.00	2026-03-01	2027-02-28	ACTIVA
\.


--
-- TOC entry 5067 (class 0 OID 24978)
-- Dependencies: 231
-- Data for Name: pago; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pago (id_pago, nro_factura, fecha_pago, monto, medio_pago) FROM stdin;
1	28	2026-07-16	19000.00	Efectivo
2	29	2026-07-16	19000.00	Debito
3	30	2026-07-16	19000.00	Credito
4	31	2026-07-16	19000.00	Transferencia
5	32	2026-07-16	19000.00	Efectivo
6	33	2026-07-16	19000.00	Debito
7	34	2026-07-16	19000.00	Credito
8	35	2026-07-16	19000.00	Transferencia
9	36	2026-07-16	19000.00	Efectivo
10	37	2026-07-16	19000.00	Debito
11	38	2026-07-16	19000.00	Credito
12	39	2026-07-16	19000.00	Transferencia
13	40	2026-07-16	19000.00	Efectivo
14	41	2026-07-16	19000.00	Debito
15	42	2026-07-16	19000.00	Credito
16	43	2026-07-16	19000.00	Transferencia
17	44	2026-07-16	19000.00	Efectivo
18	45	2026-07-16	19000.00	Debito
19	46	2026-07-16	19000.00	Credito
20	47	2026-07-16	19000.00	Transferencia
21	48	2026-07-16	19000.00	Efectivo
22	49	2026-07-16	19000.00	Debito
23	50	2026-07-16	19000.00	Credito
24	51	2026-07-16	19000.00	Transferencia
25	52	2026-07-16	19000.00	Efectivo
26	53	2026-07-16	19000.00	Debito
27	54	2026-07-16	19000.00	Credito
28	82	2026-07-14	20000.00	Credito
29	83	2026-07-14	20000.00	Transferencia
30	84	2026-07-14	20000.00	Efectivo
31	85	2026-07-14	20000.00	Debito
32	86	2026-07-14	20000.00	Credito
33	87	2026-07-14	20000.00	Transferencia
34	88	2026-07-14	20000.00	Efectivo
35	89	2026-07-14	20000.00	Debito
36	90	2026-07-14	20000.00	Credito
37	91	2026-07-14	20000.00	Transferencia
38	92	2026-07-14	20000.00	Efectivo
39	93	2026-07-14	20000.00	Debito
40	94	2026-07-14	20000.00	Credito
41	95	2026-07-14	20000.00	Transferencia
42	96	2026-07-14	20000.00	Efectivo
43	97	2026-07-14	20000.00	Debito
44	98	2026-07-14	20000.00	Credito
45	99	2026-07-14	20000.00	Transferencia
46	100	2026-07-14	20000.00	Efectivo
47	28	2026-07-16	19000.00	Efectivo
48	29	2026-07-16	19000.00	Debito
49	30	2026-07-16	19000.00	Credito
50	31	2026-07-16	19000.00	Transferencia
51	32	2026-07-16	19000.00	Efectivo
52	33	2026-07-16	19000.00	Debito
53	34	2026-07-16	19000.00	Credito
54	35	2026-07-16	19000.00	Transferencia
55	36	2026-07-16	19000.00	Efectivo
56	37	2026-07-16	19000.00	Debito
57	38	2026-07-16	19000.00	Credito
58	39	2026-07-16	19000.00	Transferencia
59	40	2026-07-16	19000.00	Efectivo
60	41	2026-07-16	19000.00	Debito
61	42	2026-07-16	19000.00	Credito
62	43	2026-07-16	19000.00	Transferencia
63	44	2026-07-16	19000.00	Efectivo
64	45	2026-07-16	19000.00	Debito
65	46	2026-07-16	19000.00	Credito
66	47	2026-07-16	19000.00	Transferencia
67	48	2026-07-16	19000.00	Efectivo
68	49	2026-07-16	19000.00	Debito
69	50	2026-07-16	19000.00	Credito
70	51	2026-07-16	19000.00	Transferencia
71	52	2026-07-16	19000.00	Efectivo
72	53	2026-07-16	19000.00	Debito
73	54	2026-07-16	19000.00	Credito
74	82	2026-07-14	20000.00	Credito
75	83	2026-07-14	20000.00	Transferencia
76	84	2026-07-14	20000.00	Efectivo
77	85	2026-07-14	20000.00	Debito
78	86	2026-07-14	20000.00	Credito
79	87	2026-07-14	20000.00	Transferencia
80	88	2026-07-14	20000.00	Efectivo
81	89	2026-07-14	20000.00	Debito
82	90	2026-07-14	20000.00	Credito
83	91	2026-07-14	20000.00	Transferencia
84	92	2026-07-14	20000.00	Efectivo
85	93	2026-07-14	20000.00	Debito
86	94	2026-07-14	20000.00	Credito
87	95	2026-07-14	20000.00	Transferencia
88	96	2026-07-14	20000.00	Efectivo
89	97	2026-07-14	20000.00	Debito
90	98	2026-07-14	20000.00	Credito
91	99	2026-07-14	20000.00	Transferencia
92	100	2026-07-14	20000.00	Efectivo
93	128	2026-07-16	19000.00	Efectivo
94	129	2026-07-16	19000.00	Debito
95	130	2026-07-16	19000.00	Credito
96	131	2026-07-16	19000.00	Transferencia
97	132	2026-07-16	19000.00	Efectivo
98	133	2026-07-16	19000.00	Debito
99	134	2026-07-16	19000.00	Credito
100	135	2026-07-16	19000.00	Transferencia
101	136	2026-07-16	19000.00	Efectivo
102	137	2026-07-16	19000.00	Debito
103	138	2026-07-16	19000.00	Credito
104	139	2026-07-16	19000.00	Transferencia
105	140	2026-07-16	19000.00	Efectivo
106	141	2026-07-16	19000.00	Debito
107	142	2026-07-16	19000.00	Credito
108	143	2026-07-16	19000.00	Transferencia
109	144	2026-07-16	19000.00	Efectivo
110	145	2026-07-16	19000.00	Debito
111	146	2026-07-16	19000.00	Credito
112	147	2026-07-16	19000.00	Transferencia
113	148	2026-07-16	19000.00	Efectivo
114	149	2026-07-16	19000.00	Debito
115	150	2026-07-16	19000.00	Credito
116	151	2026-07-16	19000.00	Transferencia
117	152	2026-07-16	19000.00	Efectivo
118	153	2026-07-16	19000.00	Debito
119	154	2026-07-16	19000.00	Credito
120	182	2026-07-14	20000.00	Credito
121	183	2026-07-14	20000.00	Transferencia
122	184	2026-07-14	20000.00	Efectivo
123	185	2026-07-14	20000.00	Debito
124	186	2026-07-14	20000.00	Credito
125	187	2026-07-14	20000.00	Transferencia
126	188	2026-07-14	20000.00	Efectivo
127	189	2026-07-14	20000.00	Debito
128	190	2026-07-14	20000.00	Credito
129	191	2026-07-14	20000.00	Transferencia
130	192	2026-07-14	20000.00	Efectivo
131	193	2026-07-14	20000.00	Debito
132	194	2026-07-14	20000.00	Credito
133	195	2026-07-14	20000.00	Transferencia
134	196	2026-07-14	20000.00	Efectivo
135	197	2026-07-14	20000.00	Debito
136	198	2026-07-14	20000.00	Credito
137	199	2026-07-14	20000.00	Transferencia
138	200	2026-07-14	20000.00	Efectivo
\.


--
-- TOC entry 5069 (class 0 OID 25045)
-- Dependencies: 233
-- Data for Name: sala; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sala (id_sucursal, id_sala, tipo, capacidad) FROM stdin;
1	1	Musculacion	80
2	1	Cardio	40
3	1	Funcional	35
4	1	Musculacion	70
5	1	Cardio	45
6	1	Funcional	30
7	1	Musculacion	65
8	1	Cardio	40
9	1	Funcional	30
10	1	Musculacion	75
11	1	Cardio	35
12	1	Funcional	25
13	1	Musculacion	60
14	1	Cardio	40
15	1	Funcional	30
\.


--
-- TOC entry 5058 (class 0 OID 24863)
-- Dependencies: 222
-- Data for Name: socio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.socio (dni, nombre, apellido, email, direccion, provincia, fecha_nacimiento, contacto_emergencia, fecha_alta, estado, id_sucursal) FROM stdin;
40444555	Sofia	Ruiz	sofia1@gmail.com	Lavalle 120	Tucumán	1996-02-15	Laura Ruiz	2026-07-16	A	1
40555666	Martin	Sosa	martin1@gmail.com	San Juan 245	Tucumán	1995-03-20	Carlos Sosa	2026-07-16	A	2
40666777	Camila	Fernandez	camila1@gmail.com	Cordoba 450	Tucumán	1999-07-10	Pedro Fernandez	2026-07-16	A	3
40777888	Diego	Torres	diego1@gmail.com	Mendoza 500	Tucumán	1994-11-02	Ana Torres	2026-07-16	A	4
40888999	Lucia	Herrera	lucia1@gmail.com	Rivadavia 890	Tucumán	1998-06-18	Juan Herrera	2026-07-16	A	5
40999000	Mateo	Castro	mateo1@gmail.com	Buenos Aires 350	Tucumán	1997-09-25	Marta Castro	2026-07-16	A	6
41000111	Valentina	Silva	vale1@gmail.com	Belgrano 123	Tucumán	1998-12-10	Jose Silva	2026-07-16	A	7
41111222	Franco	Molina	franco1@gmail.com	Italia 620	Tucumán	1996-01-22	Laura Molina	2026-07-16	A	8
41222333	Julieta	Rojas	julieta1@gmail.com	Chile 780	Tucumán	1995-05-15	Luis Rojas	2026-07-16	A	9
41333444	Tomas	Navarro	tomas1@gmail.com	Urquiza 900	Tucumán	1997-10-05	Rosa Navarro	2026-07-16	A	10
41444555	Agustina	Acosta	agus1@gmail.com	Santa Fe 550	Tucumán	1999-02-28	Mario Acosta	2026-07-16	A	11
41555666	Nicolas	Vega	nico1@gmail.com	Peru 610	Tucumán	1993-08-19	Elena Vega	2026-07-16	A	12
41666777	Milagros	Paz	mili1@gmail.com	Sarmiento 710	Tucumán	1998-04-12	Jorge Paz	2026-07-16	A	13
41777888	Facundo	Benitez	facu1@gmail.com	Entre Rios 430	Tucumán	1996-09-03	Claudia Benitez	2026-07-16	A	14
41888999	Florencia	Suarez	flor1@gmail.com	Catamarca 220	Tucumán	1995-11-30	Oscar Suarez	2026-07-16	A	15
41999000	Benjamin	Luna	benja1@gmail.com	Maipu 125	Tucumán	1997-07-14	Patricia Luna	2026-07-16	A	1
42000111	Emma	Medina	emma1@gmail.com	Las Heras 780	Tucumán	1998-03-08	Miguel Medina	2026-07-16	A	2
42111222	Joaquin	Diaz	joaquin1@gmail.com	Lamadrid 555	Tucumán	1994-05-27	Silvia Diaz	2026-07-16	A	3
42222333	Bianca	Romero	bianca1@gmail.com	San Lorenzo 210	Tucumán	1999-01-19	Daniel Romero	2026-07-16	A	4
42333444	Thiago	Ortiz	thiago1@gmail.com	Avellaneda 330	Tucumán	1998-10-09	Marta Ortiz	2026-07-16	A	5
42444555	Renata	Gutierrez	renata1@gmail.com	Salta 410	Tucumán	1996-12-20	Luis Gutierrez	2026-07-16	A	6
42555666	Bruno	Aguilar	bruno1@gmail.com	Moreno 510	Tucumán	1995-06-13	Ana Aguilar	2026-07-16	A	7
42666777	Victoria	Ponce	vicky1@gmail.com	Congreso 450	Tucumán	1997-02-11	Pedro Ponce	2026-07-16	A	8
42777888	Santiago	Mendez	santi1@gmail.com	España 333	Tucumán	1996-04-04	Laura Mendez	2026-07-16	A	9
42888999	Paula	Campos	paula1@gmail.com	Alem 620	Tucumán	1998-08-08	Carlos Campos	2026-07-16	A	10
42999000	Ignacio	Ferreyra	ignacio1@gmail.com	French 740	Tucumán	1997-09-01	Norma Ferreyra	2026-07-16	A	11
43000111	Martina	Nuñez	martina1@gmail.com	Balcarce 900	Tucumán	1999-11-11	Jose Nuñez	2026-07-16	A	12
\.


--
-- TOC entry 5057 (class 0 OID 24851)
-- Dependencies: 221
-- Data for Name: sucursal; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sucursal (id_sucursal, nombre, ciudad, direccion, metros_cuadrados, horario_operacion) FROM stdin;
1	Sur	Concepcion	San Martin 200	950.00	08:00-22:00
2	Este	Banda del Rio Sali	Av. Independencia 500	870.00	07:00-22:00
3	Oeste	Famailla	Belgrano 350	910.00	08:00-21:00
4	Central II	San Miguel de Tucuman	Laprida 400	1200.00	06:00-23:00
5	Norte II	Tafi Viejo	Roca 120	850.00	08:00-22:00
6	Yerba Buena II	Yerba Buena	Aconquija 800	1300.00	07:00-23:00
7	Aguilares	Aguilares	Mitre 150	780.00	08:00-21:00
8	Monteros	Monteros	9 de Julio 450	830.00	08:00-22:00
9	Lules	Lules	San Juan 330	760.00	08:00-20:00
10	Burruyacu	Burruyacu	Av. Principal 50	700.00	08:00-20:00
11	Bella Vista	Bella Vista	Rivadavia 700	810.00	08:00-21:00
12	Alderetes	Alderetes	España 210	880.00	07:00-22:00
13	Famailla Norte	Famailla	Av. Alem 600	800.00	07:00-22:00
14	Simoca Centro	Simoca	Gomez 150	790.00	08:00-21:00
15	Norte Trancas	Trancas	HipolitoYrigoyen 100	720.00	08:00-21:00
\.


--
-- TOC entry 5055 (class 0 OID 24831)
-- Dependencies: 219
-- Data for Name: telefono_socio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.telefono_socio (dni, telefono) FROM stdin;
40444555	3815551111
40444555	3815552222
40555666	3814443333
40666777	3816667777
\.


--
-- TOC entry 5072 (class 0 OID 25083)
-- Dependencies: 236
-- Data for Name: trabaja_en; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.trabaja_en (legajo, id_sucursal) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
11	11
12	12
13	13
14	14
15	15
\.


--
-- TOC entry 5091 (class 0 OID 0)
-- Dependencies: 223
-- Name: clase_id_clase_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clase_id_clase_seq', 47, true);


--
-- TOC entry 5092 (class 0 OID 0)
-- Dependencies: 225
-- Name: empleado_legajo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.empleado_legajo_seq', 15, true);


--
-- TOC entry 5093 (class 0 OID 0)
-- Dependencies: 240
-- Name: equipo_id_equipo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.equipo_id_equipo_seq', 15, true);


--
-- TOC entry 5094 (class 0 OID 0)
-- Dependencies: 227
-- Name: factura_nro_factura_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.factura_nro_factura_seq', 200, true);


--
-- TOC entry 5095 (class 0 OID 0)
-- Dependencies: 237
-- Name: horario_clase_id_horario_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.horario_clase_id_horario_seq', 15, true);


--
-- TOC entry 5096 (class 0 OID 0)
-- Dependencies: 234
-- Name: membresia_id_membresia_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.membresia_id_membresia_seq', 6, true);


--
-- TOC entry 5097 (class 0 OID 0)
-- Dependencies: 230
-- Name: pago_id_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pago_id_pago_seq', 138, true);


--
-- TOC entry 5098 (class 0 OID 0)
-- Dependencies: 220
-- Name: sucursal_id_sucursal_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sucursal_id_sucursal_seq', 15, true);


--
-- TOC entry 4878 (class 2606 OID 25005)
-- Name: certificacion certificacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.certificacion
    ADD CONSTRAINT certificacion_pkey PRIMARY KEY (legajo, nro_cert);


--
-- TOC entry 4865 (class 2606 OID 24912)
-- Name: clase clase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clase
    ADD CONSTRAINT clase_pkey PRIMARY KEY (id_clase);


--
-- TOC entry 4874 (class 2606 OID 24971)
-- Name: detalle_factura detalle_factura_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_factura
    ADD CONSTRAINT detalle_factura_pkey PRIMARY KEY (nro_factura, nro_item);


--
-- TOC entry 4867 (class 2606 OID 24931)
-- Name: empleado empleado_dni_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT empleado_dni_key UNIQUE (dni);


--
-- TOC entry 4869 (class 2606 OID 24929)
-- Name: empleado empleado_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT empleado_pkey PRIMARY KEY (legajo);


--
-- TOC entry 4891 (class 2606 OID 25169)
-- Name: equipo equipo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipo
    ADD CONSTRAINT equipo_pkey PRIMARY KEY (id_equipo);


--
-- TOC entry 4871 (class 2606 OID 24947)
-- Name: factura factura_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.factura
    ADD CONSTRAINT factura_pkey PRIMARY KEY (nro_factura);


--
-- TOC entry 4886 (class 2606 OID 25116)
-- Name: horario_clase horario_clase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.horario_clase
    ADD CONSTRAINT horario_clase_pkey PRIMARY KEY (id_horario);


--
-- TOC entry 4889 (class 2606 OID 25141)
-- Name: inscripcion inscripcion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion
    ADD CONSTRAINT inscripcion_pkey PRIMARY KEY (socio_dni, id_horario);


--
-- TOC entry 4882 (class 2606 OID 25077)
-- Name: membresia membresia_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membresia
    ADD CONSTRAINT membresia_pkey PRIMARY KEY (id_membresia);


--
-- TOC entry 4876 (class 2606 OID 24990)
-- Name: pago pago_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pago
    ADD CONSTRAINT pago_pkey PRIMARY KEY (id_pago);


--
-- TOC entry 4880 (class 2606 OID 25055)
-- Name: sala sala_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sala
    ADD CONSTRAINT sala_pkey PRIMARY KEY (id_sucursal, id_sala);


--
-- TOC entry 4861 (class 2606 OID 24882)
-- Name: socio socio_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socio
    ADD CONSTRAINT socio_email_key UNIQUE (email);


--
-- TOC entry 4863 (class 2606 OID 24880)
-- Name: socio socio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socio
    ADD CONSTRAINT socio_pkey PRIMARY KEY (dni);


--
-- TOC entry 4858 (class 2606 OID 24862)
-- Name: sucursal sucursal_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sucursal
    ADD CONSTRAINT sucursal_pkey PRIMARY KEY (id_sucursal);


--
-- TOC entry 4856 (class 2606 OID 24837)
-- Name: telefono_socio telefono_socio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefono_socio
    ADD CONSTRAINT telefono_socio_pkey PRIMARY KEY (dni, telefono);


--
-- TOC entry 4884 (class 2606 OID 25089)
-- Name: trabaja_en trabaja_en_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trabaja_en
    ADD CONSTRAINT trabaja_en_pkey PRIMARY KEY (legajo, id_sucursal);


--
-- TOC entry 4872 (class 1259 OID 25177)
-- Name: idx_factura_fecha; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_factura_fecha ON public.factura USING btree (fecha_emision);


--
-- TOC entry 4887 (class 1259 OID 25178)
-- Name: idx_horario_sucursal_dia; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_horario_sucursal_dia ON public.horario_clase USING btree (id_sucursal, dia, hora_inicio);


--
-- TOC entry 4859 (class 1259 OID 25176)
-- Name: idx_socio_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_socio_email ON public.socio USING btree (email);


--
-- TOC entry 4897 (class 2606 OID 25006)
-- Name: certificacion certificacion_legajo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.certificacion
    ADD CONSTRAINT certificacion_legajo_fkey FOREIGN KEY (legajo) REFERENCES public.empleado(legajo) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4895 (class 2606 OID 24972)
-- Name: detalle_factura detalle_factura_nro_factura_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_factura
    ADD CONSTRAINT detalle_factura_nro_factura_fkey FOREIGN KEY (nro_factura) REFERENCES public.factura(nro_factura) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4907 (class 2606 OID 25170)
-- Name: equipo equipo_id_sucursal_id_sala_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipo
    ADD CONSTRAINT equipo_id_sucursal_id_sala_fkey FOREIGN KEY (id_sucursal, id_sala) REFERENCES public.sala(id_sucursal, id_sala) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4893 (class 2606 OID 24953)
-- Name: factura factura_id_sucursal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.factura
    ADD CONSTRAINT factura_id_sucursal_fkey FOREIGN KEY (id_sucursal) REFERENCES public.sucursal(id_sucursal) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4894 (class 2606 OID 24948)
-- Name: factura factura_socio_dni_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.factura
    ADD CONSTRAINT factura_socio_dni_fkey FOREIGN KEY (socio_dni) REFERENCES public.socio(dni) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4902 (class 2606 OID 25117)
-- Name: horario_clase horario_clase_id_clase_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.horario_clase
    ADD CONSTRAINT horario_clase_id_clase_fkey FOREIGN KEY (id_clase) REFERENCES public.clase(id_clase) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4903 (class 2606 OID 25127)
-- Name: horario_clase horario_clase_id_sucursal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.horario_clase
    ADD CONSTRAINT horario_clase_id_sucursal_fkey FOREIGN KEY (id_sucursal) REFERENCES public.sucursal(id_sucursal) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4904 (class 2606 OID 25122)
-- Name: horario_clase horario_clase_legajo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.horario_clase
    ADD CONSTRAINT horario_clase_legajo_fkey FOREIGN KEY (legajo) REFERENCES public.empleado(legajo) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4905 (class 2606 OID 25147)
-- Name: inscripcion inscripcion_id_horario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion
    ADD CONSTRAINT inscripcion_id_horario_fkey FOREIGN KEY (id_horario) REFERENCES public.horario_clase(id_horario) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4906 (class 2606 OID 25142)
-- Name: inscripcion inscripcion_socio_dni_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion
    ADD CONSTRAINT inscripcion_socio_dni_fkey FOREIGN KEY (socio_dni) REFERENCES public.socio(dni) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4899 (class 2606 OID 25078)
-- Name: membresia membresia_socio_dni_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membresia
    ADD CONSTRAINT membresia_socio_dni_fkey FOREIGN KEY (socio_dni) REFERENCES public.socio(dni) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4896 (class 2606 OID 24991)
-- Name: pago pago_nro_factura_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pago
    ADD CONSTRAINT pago_nro_factura_fkey FOREIGN KEY (nro_factura) REFERENCES public.factura(nro_factura) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4898 (class 2606 OID 25056)
-- Name: sala sala_id_sucursal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sala
    ADD CONSTRAINT sala_id_sucursal_fkey FOREIGN KEY (id_sucursal) REFERENCES public.sucursal(id_sucursal) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4892 (class 2606 OID 24883)
-- Name: socio socio_id_sucursal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socio
    ADD CONSTRAINT socio_id_sucursal_fkey FOREIGN KEY (id_sucursal) REFERENCES public.sucursal(id_sucursal) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4900 (class 2606 OID 25095)
-- Name: trabaja_en trabaja_en_id_sucursal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trabaja_en
    ADD CONSTRAINT trabaja_en_id_sucursal_fkey FOREIGN KEY (id_sucursal) REFERENCES public.sucursal(id_sucursal) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4901 (class 2606 OID 25090)
-- Name: trabaja_en trabaja_en_legajo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trabaja_en
    ADD CONSTRAINT trabaja_en_legajo_fkey FOREIGN KEY (legajo) REFERENCES public.empleado(legajo) ON UPDATE CASCADE ON DELETE CASCADE;


-- Completed on 2026-07-16 15:52:16

--
-- PostgreSQL database dump complete
--

\unrestrict u0gSpg81jV6CIfbZFCZleUG0pC5mGzyMD4Gv9YqUiYRPaSz5JJAY2nhcXMrUK4T

