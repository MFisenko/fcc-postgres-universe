--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(25) NOT NULL,
    size integer,
    distance_from_earth numeric(20,3),
    signs_of_life boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(25) NOT NULL,
    size integer,
    distance_from_earth numeric(20,3),
    planet_id integer,
    signs_of_life boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(25) NOT NULL,
    size integer,
    distance_from_earth numeric(20,3),
    star_id integer NOT NULL,
    signs_of_life boolean,
    galaxy_id integer NOT NULL,
    description text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(25) NOT NULL,
    size integer,
    distance_from_earth numeric(20,3),
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: universe; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.universe (
    universe_id integer NOT NULL,
    name character varying(25) NOT NULL,
    description text,
    distance_from_earth numeric(20,3),
    sings_of_life boolean
);


ALTER TABLE public.universe OWNER TO freecodecamp;

--
-- Name: universe_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.universe_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.universe_id_seq OWNER TO freecodecamp;

--
-- Name: universe_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.universe_id_seq OWNED BY public.universe.universe_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Name: universe universe_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe ALTER COLUMN universe_id SET DEFAULT nextval('public.universe_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', NULL, 0.000, NULL);
INSERT INTO public.galaxy VALUES (2, 'Triangulum Galaxy', NULL, 25826730000000.000, NULL);
INSERT INTO public.galaxy VALUES (3, 'Large Magellanic Cloud', NULL, 1542143000000.000, NULL);
INSERT INTO public.galaxy VALUES (4, 'Small Magellanic Cloud', NULL, 1892200000000.000, NULL);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', NULL, 274369000000000.000, NULL);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool Galaxy', NULL, 217603000000000.000, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', NULL, 0.384, 3, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', NULL, 78.340, 4, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', NULL, 78.340, 4, NULL);
INSERT INTO public.moon VALUES (4, 'Io', NULL, 628.730, 5, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', NULL, 628.730, 5, NULL);
INSERT INTO public.moon VALUES (6, 'Ganymede', NULL, 628.730, 5, NULL);
INSERT INTO public.moon VALUES (7, 'Callisto', NULL, 628.730, 5, NULL);
INSERT INTO public.moon VALUES (8, 'Titan', NULL, 1275.000, 6, NULL);
INSERT INTO public.moon VALUES (9, 'Enceladus', NULL, 1275.000, 6, NULL);
INSERT INTO public.moon VALUES (10, 'Titania', NULL, 2723.950, 7, NULL);
INSERT INTO public.moon VALUES (11, 'Oberon', NULL, 2723.950, 7, NULL);
INSERT INTO public.moon VALUES (12, 'Triton', NULL, 4351.400, 8, NULL);
INSERT INTO public.moon VALUES (13, 'Charon', NULL, 5910.000, 24, NULL);
INSERT INTO public.moon VALUES (14, 'Nix', NULL, 5910.000, 24, NULL);
INSERT INTO public.moon VALUES (15, 'Hydra', NULL, 5910.000, 24, NULL);
INSERT INTO public.moon VALUES (16, 'Hiʻiaka', NULL, 6433.531, 25, NULL);
INSERT INTO public.moon VALUES (17, 'Namaka', NULL, 6433.531, 25, NULL);
INSERT INTO public.moon VALUES (18, 'MK2', NULL, 6808.301, 26, NULL);
INSERT INTO public.moon VALUES (19, 'Dysnomia', NULL, 10150.000, 27, NULL);
INSERT INTO public.moon VALUES (20, 'Proxima b I', NULL, 40138640.000, 6, NULL);
INSERT INTO public.moon VALUES (21, 'Proxima c I', NULL, 40138640.000, 3, NULL);
INSERT INTO public.moon VALUES (22, 'Proxima d I', NULL, 40138640.000, 7, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', NULL, 91.691, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (2, 'Venus', NULL, 41.440, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (3, 'Earth', NULL, 0.000, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (4, 'Mars', NULL, 78.340, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (5, 'Jupiter', NULL, 628.730, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (6, 'Saturn', NULL, 1275.000, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (7, 'Uranus', NULL, 2723.950, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (8, 'Neptune', NULL, 4351.400, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (23, 'Ceres', NULL, 414.000, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (24, 'Pluto', NULL, 5910.000, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (25, 'Haumea', NULL, 6433.531, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (26, 'Makemake', NULL, 6808.301, 9, NULL, 1, NULL);
INSERT INTO public.planet VALUES (27, 'Eris', NULL, 10150.000, 9, NULL, 1, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Proxima Centauri', NULL, 40138640.000, 1);
INSERT INTO public.star VALUES (2, 'Alpha Centauri A', NULL, 41320570.000, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri B', NULL, 41320570.000, 1);
INSERT INTO public.star VALUES (4, 'Sirius A', NULL, 81454600.000, 1);
INSERT INTO public.star VALUES (5, 'Sirius B', NULL, 81454600.000, 1);
INSERT INTO public.star VALUES (6, 'Vega', NULL, 236525000.000, 1);
INSERT INTO public.star VALUES (7, 'Arcturus', NULL, 347378700.000, 1);
INSERT INTO public.star VALUES (8, 'Betelgeuse', NULL, 5186668000.000, 1);
INSERT INTO public.star VALUES (9, 'Sun', NULL, 0.000, 1);


--
-- Data for Name: universe; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.universe VALUES (1, 'universe_1', NULL, NULL, NULL);
INSERT INTO public.universe VALUES (2, 'universe_2', NULL, NULL, NULL);
INSERT INTO public.universe VALUES (3, 'universe_3', NULL, NULL, NULL);
INSERT INTO public.universe VALUES (4, 'universe_4', NULL, NULL, NULL);
INSERT INTO public.universe VALUES (5, 'universe_5', NULL, NULL, NULL);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 22, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 27, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 9, true);


--
-- Name: universe_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.universe_id_seq', 5, true);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: universe universe_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe
    ADD CONSTRAINT universe_name_unique UNIQUE (name);


--
-- Name: universe universe_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe
    ADD CONSTRAINT universe_pkey PRIMARY KEY (universe_id);


--
-- Name: moon moon_planet_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_fk FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet planet_star_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_fk FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_fk FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

