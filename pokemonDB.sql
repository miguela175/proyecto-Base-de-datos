--
-- PostgreSQL database dump
--

\restrict Il4ErF7erIjRh8maetQ5cd5hwY1IhbX3NAH6dgaJeuh95t6Fqrhkt4gyT7CTnVB

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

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
-- Name: aprende; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.aprende (
    id_pokemon integer NOT NULL,
    id_movimiento integer NOT NULL,
    slot_movimiento integer
);


ALTER TABLE public.aprende OWNER TO postgres;

--
-- Name: centropokemon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.centropokemon (
    id_centropokemon integer NOT NULL,
    nombre character varying(50),
    ciudad character varying(50),
    region character varying(50),
    direccion character varying(100),
    telefono character varying(20),
    capacidad integer,
    fecha_inauguracion date,
    horario_atencion character varying(50)
);


ALTER TABLE public.centropokemon OWNER TO postgres;

--
-- Name: cuidador; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cuidador (
    id_cuidador integer NOT NULL
);


ALTER TABLE public.cuidador OWNER TO postgres;

--
-- Name: dejaencina; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dejaencina (
    id_centro integer NOT NULL,
    id_cuidador integer NOT NULL,
    id_pokemon integer NOT NULL,
    fecha_inicio date,
    fecha_fin date,
    resultado character varying(100)
);


ALTER TABLE public.dejaencina OWNER TO postgres;

--
-- Name: enfermerajoy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enfermerajoy (
    id_enfermera integer CONSTRAINT enfermeray_id_enfermera_not_null NOT NULL,
    id_centropokemon integer
);


ALTER TABLE public.enfermerajoy OWNER TO postgres;

--
-- Name: entrenador; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entrenador (
    id_entrenador integer NOT NULL,
    nombre character varying(50),
    apellido character varying(50),
    region_liga character varying(50),
    ciudad character varying(50),
    fecha_registro date
);


ALTER TABLE public.entrenador OWNER TO postgres;

--
-- Name: equipo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.equipo (
    id_equipo integer NOT NULL,
    id_entrenador integer,
    id_pokemon integer,
    fecha_asignacion date,
    equipoactivo boolean
);


ALTER TABLE public.equipo OWNER TO postgres;

--
-- Name: intercambio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.intercambio (
    id_intercambio integer NOT NULL,
    fecha date,
    motivo character varying(100),
    id_entrenador_destino integer,
    id_entrenador_origen integer,
    id_pokemon integer
);


ALTER TABLE public.intercambio OWNER TO postgres;

--
-- Name: movimiento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.movimiento (
    id_movimiento integer NOT NULL,
    nombre character varying(50),
    tipo character varying(30),
    potencia integer,
    "precision" integer
);


ALTER TABLE public.movimiento OWNER TO postgres;

--
-- Name: objeto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.objeto (
    id_objeto integer NOT NULL,
    nombre character varying(50),
    descripcion character varying(100),
    tipo_de_objeto character varying(30)
);


ALTER TABLE public.objeto OWNER TO postgres;

--
-- Name: pokemon; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pokemon (
    id_pokemon integer NOT NULL,
    nombre character varying(50),
    nivel integer,
    altura double precision,
    peso double precision,
    fecha_de_captura date,
    fecha_de_obtencion date,
    tipo1 character varying(30),
    tipo2 character varying(30),
    genero character varying(10),
    especie character varying(50),
    id_criador integer
);


ALTER TABLE public.pokemon OWNER TO postgres;

--
-- Name: posee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posee (
    id_pokemon integer NOT NULL,
    id_objeto integer NOT NULL
);


ALTER TABLE public.posee OWNER TO postgres;

--
-- Data for Name: aprende; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.aprende (id_pokemon, id_movimiento, slot_movimiento) FROM stdin;
1	1	1
1	2	2
\.


--
-- Data for Name: centropokemon; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.centropokemon (id_centropokemon, nombre, ciudad, region, direccion, telefono, capacidad, fecha_inauguracion, horario_atencion) FROM stdin;
1	Centro Pallet	Pallet	Kanto	Calle Principal	111-111	50	2010-01-01	08:00-20:00
2	Centro Cerulean	Cerulean	Kanto	Av. Agua	222-222	60	2012-01-01	08:00-22:00
\.


--
-- Data for Name: cuidador; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cuidador (id_cuidador) FROM stdin;
1
2
\.


--
-- Data for Name: dejaencina; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dejaencina (id_centro, id_cuidador, id_pokemon, fecha_inicio, fecha_fin, resultado) FROM stdin;
1	1	1	2021-01-01	2021-01-05	Curado
2	2	2	2021-02-01	2021-02-03	Curado
2	2	3	2021-03-01	2021-03-10	Crianza
\.


--
-- Data for Name: enfermerajoy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enfermerajoy (id_enfermera, id_centropokemon) FROM stdin;
1	1
2	2
\.


--
-- Data for Name: entrenador; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entrenador (id_entrenador, nombre, apellido, region_liga, ciudad, fecha_registro) FROM stdin;
1	Ash	Ketchum	Kanto	Pallet	2020-01-01
2	Misty	Waterflower	Kanto	Cerulean	2020-02-01
3	Brock	Harrison	Kanto	Pewter	2020-03-01
\.


--
-- Data for Name: equipo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.equipo (id_equipo, id_entrenador, id_pokemon, fecha_asignacion, equipoactivo) FROM stdin;
1	1	1	2021-01-15	t
2	2	2	2021-02-20	t
3	3	3	2021-03-25	t
\.


--
-- Data for Name: intercambio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.intercambio (id_intercambio, fecha, motivo, id_entrenador_destino, id_entrenador_origen, id_pokemon) FROM stdin;
1	2021-04-01	Entrenamiento	2	1	1
2	2021-05-01	Colecci¢n	3	2	2
\.


--
-- Data for Name: movimiento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.movimiento (id_movimiento, nombre, tipo, potencia, "precision") FROM stdin;
1	Impactrueno	Electrico	40	100
2	Placaje	Normal	35	95
\.


--
-- Data for Name: objeto; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.objeto (id_objeto, nombre, descripcion, tipo_de_objeto) FROM stdin;
1	Poci¢n	Recupera 20 HP	Medicina
2	Cuerda Huida	Escapa de cuevas	Herramienta
\.


--
-- Data for Name: pokemon; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pokemon (id_pokemon, nombre, nivel, altura, peso, fecha_de_captura, fecha_de_obtencion, tipo1, tipo2, genero, especie, id_criador) FROM stdin;
1	Pikachu	25	0.4	6	2020-01-10	2020-01-10	Electrico	\N	Macho	Rat¢n	1
2	Staryu	20	0.8	34.5	2020-02-15	2020-02-15	Agua	\N	Neutro	Estrella	2
3	Onix	30	8.8	210	2020-03-20	2020-03-20	Roca	Tierra	Macho	Serpiente	3
\.


--
-- Data for Name: posee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.posee (id_pokemon, id_objeto) FROM stdin;
1	1
2	2
\.


--
-- Name: aprende aprende_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aprende
    ADD CONSTRAINT aprende_pkey PRIMARY KEY (id_pokemon, id_movimiento);


--
-- Name: centropokemon centropokemon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.centropokemon
    ADD CONSTRAINT centropokemon_pkey PRIMARY KEY (id_centropokemon);


--
-- Name: cuidador cuidador_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cuidador
    ADD CONSTRAINT cuidador_pkey PRIMARY KEY (id_cuidador);


--
-- Name: dejaencina dejaencina_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dejaencina
    ADD CONSTRAINT dejaencina_pkey PRIMARY KEY (id_centro, id_cuidador, id_pokemon);


--
-- Name: enfermerajoy enfermeray_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enfermerajoy
    ADD CONSTRAINT enfermeray_pkey PRIMARY KEY (id_enfermera);


--
-- Name: entrenador entrenador_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entrenador
    ADD CONSTRAINT entrenador_pkey PRIMARY KEY (id_entrenador);


--
-- Name: equipo equipo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipo
    ADD CONSTRAINT equipo_pkey PRIMARY KEY (id_equipo);


--
-- Name: intercambio intercambio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.intercambio
    ADD CONSTRAINT intercambio_pkey PRIMARY KEY (id_intercambio);


--
-- Name: movimiento movimiento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movimiento
    ADD CONSTRAINT movimiento_pkey PRIMARY KEY (id_movimiento);


--
-- Name: objeto objeto_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.objeto
    ADD CONSTRAINT objeto_pkey PRIMARY KEY (id_objeto);


--
-- Name: pokemon pokemon_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pokemon
    ADD CONSTRAINT pokemon_pkey PRIMARY KEY (id_pokemon);


--
-- Name: posee posee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posee
    ADD CONSTRAINT posee_pkey PRIMARY KEY (id_pokemon, id_objeto);


--
-- Name: aprende aprende_id_movimiento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aprende
    ADD CONSTRAINT aprende_id_movimiento_fkey FOREIGN KEY (id_movimiento) REFERENCES public.movimiento(id_movimiento);


--
-- Name: aprende aprende_id_pokemon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aprende
    ADD CONSTRAINT aprende_id_pokemon_fkey FOREIGN KEY (id_pokemon) REFERENCES public.pokemon(id_pokemon);


--
-- Name: dejaencina dejaencina_id_centro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dejaencina
    ADD CONSTRAINT dejaencina_id_centro_fkey FOREIGN KEY (id_centro) REFERENCES public.centropokemon(id_centropokemon);


--
-- Name: dejaencina dejaencina_id_cuidador_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dejaencina
    ADD CONSTRAINT dejaencina_id_cuidador_fkey FOREIGN KEY (id_cuidador) REFERENCES public.cuidador(id_cuidador);


--
-- Name: dejaencina dejaencina_id_pokemon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dejaencina
    ADD CONSTRAINT dejaencina_id_pokemon_fkey FOREIGN KEY (id_pokemon) REFERENCES public.pokemon(id_pokemon);


--
-- Name: enfermerajoy enfermeray_id_centropokemon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enfermerajoy
    ADD CONSTRAINT enfermeray_id_centropokemon_fkey FOREIGN KEY (id_centropokemon) REFERENCES public.centropokemon(id_centropokemon);


--
-- Name: equipo equipo_id_entrenador_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipo
    ADD CONSTRAINT equipo_id_entrenador_fkey FOREIGN KEY (id_entrenador) REFERENCES public.entrenador(id_entrenador);


--
-- Name: equipo equipo_id_pokemon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipo
    ADD CONSTRAINT equipo_id_pokemon_fkey FOREIGN KEY (id_pokemon) REFERENCES public.pokemon(id_pokemon);


--
-- Name: intercambio intercambio_id_entrenador_destino_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.intercambio
    ADD CONSTRAINT intercambio_id_entrenador_destino_fkey FOREIGN KEY (id_entrenador_destino) REFERENCES public.entrenador(id_entrenador);


--
-- Name: intercambio intercambio_id_entrenador_origen_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.intercambio
    ADD CONSTRAINT intercambio_id_entrenador_origen_fkey FOREIGN KEY (id_entrenador_origen) REFERENCES public.entrenador(id_entrenador);


--
-- Name: intercambio intercambio_id_pokemon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.intercambio
    ADD CONSTRAINT intercambio_id_pokemon_fkey FOREIGN KEY (id_pokemon) REFERENCES public.pokemon(id_pokemon);


--
-- Name: posee posee_id_objeto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posee
    ADD CONSTRAINT posee_id_objeto_fkey FOREIGN KEY (id_objeto) REFERENCES public.objeto(id_objeto);


--
-- Name: posee posee_id_pokemon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posee
    ADD CONSTRAINT posee_id_pokemon_fkey FOREIGN KEY (id_pokemon) REFERENCES public.pokemon(id_pokemon);


--
-- PostgreSQL database dump complete
--

\unrestrict Il4ErF7erIjRh8maetQ5cd5hwY1IhbX3NAH6dgaJeuh95t6Fqrhkt4gyT7CTnVB

