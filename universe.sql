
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
-- Name: favorite_object; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.favorite_object (
    favorite_object_id integer NOT NULL,
    name character varying(30) NOT NULL,
    object_type text,
    reason text NOT NULL,
    rate numeric NOT NULL,
    discovered_year integer,
    is_real boolean
);


ALTER TABLE public.favorite_object OWNER TO freecodecamp;

--
-- Name: favorite_object_favorite_object_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.favorite_object_favorite_object_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.favorite_object_favorite_object_id_seq OWNER TO freecodecamp;

--
-- Name: favorite_object_favorite_object_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.favorite_object_favorite_object_id_seq OWNED BY public.favorite_object.favorite_object_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    age_million_years integer,
    distance_from_earth numeric NOT NULL,
    has_life boolean,
    is_spherical boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    radius integer,
    orbital_period numeric NOT NULL,
    has_atmosphere boolean,
    is_spherical boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: moon_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_planet_id_seq OWNER TO freecodecamp;

--
-- Name: moon_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_planet_id_seq OWNED BY public.moon.planet_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    star_id integer NOT NULL,
    description text,
    radius integer,
    distance_from_star numeric NOT NULL,
    has_life boolean,
    is_spherical boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: planet_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_star_id_seq OWNER TO freecodecamp;

--
-- Name: planet_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_star_id_seq OWNED BY public.planet.star_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    age_million_years integer,
    temperature numeric NOT NULL,
    has_life boolean,
    is_spherical boolean
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_galaxy_id_seq OWNED BY public.star.galaxy_id;


--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: favorite_object favorite_object_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.favorite_object ALTER COLUMN favorite_object_id SET DEFAULT nextval('public.favorite_object_favorite_object_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: moon planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN planet_id SET DEFAULT nextval('public.moon_planet_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN star_id SET DEFAULT nextval('public.planet_star_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: star galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN galaxy_id SET DEFAULT nextval('public.star_galaxy_id_seq'::regclass);


--
-- Data for Name: favorite_object; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.favorite_object VALUES (1, 'Saturn', 'planet', 'Rings are visually stunning', 9.5, 1610, true);
INSERT INTO public.favorite_object VALUES (2, 'Europa', 'moon', 'Possible ocean life', 9.2, 1610, true);
INSERT INTO public.favorite_object VALUES (3, 'Andromeda', 'galaxy', 'Future Milky Way collision', 9.0, 1964, true);
INSERT INTO public.favorite_object VALUES (4, 'Betelgeuse', 'star', 'Dramatic red supergiant', 8.8, 1800, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred spiral galaxy that contains our solar system', 13600, 0, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major spiral galaxy to the milky way', 10000, 25370000, false, true);
INSERT INTO public.galaxy VALUES (3, 'Trianglum', 'small spiral galaxy in the local group', 12000, 3000000, false, true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'interacting grand-design spiral galaxy', 400, 23000000, false, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright elliptical galaxy with large central bulge', 13000, 29000000, false, true);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'irregular satellite galaxy of the milky way', 11000, 163000, false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon', 3, 'natural satellite of the earth', 1737, 27, false, true);
INSERT INTO public.moon VALUES (2, 'phobos', 4, 'larger moon of mars', 11, 0.3, false, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'smaller moon of mars', 6, 1.3, false, false);
INSERT INTO public.moon VALUES (4, 'lo', 5, 'vocanically active moon of jupiter', 1821, 1.7, false, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'icy moon with subsurface ocean', 1560, 3.5, false, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'largest moon in solar system', 2634, 7, true, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Heavily cratered outeer moon', 2410, 17, false, true);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 'Moon with thick atmosphere', 2575, 16, true, true);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 'Ice geysers detected', 252, 1.3, false, false);
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 'Cratered moon resembling Death star', 198, 0.9, false, true);
INSERT INTO public.moon VALUES (11, 'Tethys', 6, 'Large canyon across surface', 531, 1.9, false, true);
INSERT INTO public.moon VALUES (12, 'Dione', 6, 'bright icy cliffs', 561, 2.7, false, true);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 'Second largest saturn moon', 764, 4.5, false, true);
INSERT INTO public.moon VALUES (14, 'Triton', 8, 'Retrograde orbit moon', 1353, 6, true, true);
INSERT INTO public.moon VALUES (15, 'Neried', 8, 'Irregular orbit moon', 170, 360, false, false);
INSERT INTO public.moon VALUES (16, 'Miranda', 7, 'Extreme geological features', 235, 1.4, false, true);
INSERT INTO public.moon VALUES (17, 'Ariel', 7, 'Bright icy surface', 578, 2.5, false, true);
INSERT INTO public.moon VALUES (18, 'Hyperion', 6, 'porous sponge like moon', 135, 21, false, true);
INSERT INTO public.moon VALUES (19, 'lapetus', 6, 'two-tone coloration', 734, 79, false, true);
INSERT INTO public.moon VALUES (20, 'Kepler moon I', 12, 'Hypothetical exomoon', 1200, 10, false, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'small rocky planet closest to the sun', 2440, 58, false, true);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Hot planet with thick atmosphere', 6052, 108, false, true);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Habitable planet with liquid water', 6371, 150, true, true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'cold desert worls known as the red planeet', 3390, 228, false, true);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Largest gas giant in the solar system', 69911, 778, false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'gas gaint famous for its rings', 58232, 1430, false, true);
INSERT INTO public.planet VALUES (7, 'proxima b', 2, 'rocky exoplanet orbiting proxima centauri', 58232, 1430, false, true);
INSERT INTO public.planet VALUES (8, 'Proxima c', 2, 'larger exoplanet candidate', 7000, 7, false, true);
INSERT INTO public.planet VALUES (9, 'sirius b planet', 3, 'hypothetical planet in the sirius system', 9000, 20, false, true);
INSERT INTO public.planet VALUES (10, 'Betelgeuse 1', 4, 'Massive distant exoplanet', 50000, 900, false, true);
INSERT INTO public.planet VALUES (11, 'Rigel Prime', 5, 'Large gas giant around Rigel', 80000, 1200, false, true);
INSERT INTO public.planet VALUES (12, 'Alpha Centauri BB', 6, 'candidate terristrial exoplanet', 6500, 6, false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'star at the center of our solar system', 4600, 5778, false, true);
INSERT INTO public.star VALUES (2, 'Proxima centauri', 1, 'closest known star to the sun', 4500, 3042, false, true);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'Brightest star in the night sky', 300, 9940, false, true);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 'Red spergiant nearing ennd of life', 10, 3500, false, true);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 'Blue supergiant extremely luminous', 8, 12000, false, true);
INSERT INTO public.star VALUES (6, 'Alpha Centauri', 1, 'part of the nearest star system', 5000, 5790, false, true);
INSERT INTO public.star VALUES (7, 'Betelgeuse 1', 4, 'Massive distant exoplanet', 50000, 900, false, true);
INSERT INTO public.star VALUES (8, 'Rigel Prime', 5, 'Large gas giant around Rigel', 80000, 1200, false, true);
INSERT INTO public.star VALUES (9, 'Alpha Centauri BB', 6, 'candidate terristrial exoplanet', 6500, 6, false, true);


--
-- Name: favorite_object_favorite_object_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.favorite_object_favorite_object_id_seq', 4, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: moon_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_planet_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: planet_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_star_id_seq', 1, false);


--
-- Name: star_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_galaxy_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 9, true);


--
-- Name: favorite_object favorite_object_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.favorite_object
    ADD CONSTRAINT favorite_object_name_key UNIQUE (name);


--
-- Name: favorite_object favorite_object_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.favorite_object
    ADD CONSTRAINT favorite_object_pkey PRIMARY KEY (favorite_object_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

