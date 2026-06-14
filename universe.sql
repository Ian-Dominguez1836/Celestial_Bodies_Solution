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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer,
    is_active boolean NOT NULL,
    is_spherical boolean,
    distance_ffrom_earth numeric,
    galaxy_id integer
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(60) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    age_in_millions_of_years integer NOT NULL,
    has_life boolean NOT NULL,
    number_stars_counted integer,
    distance_to_earth numeric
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
    description text,
    age_in_millions_of_years integer,
    moon_type character varying(30) NOT NULL,
    name character varying(60) NOT NULL,
    is_spherical boolean,
    has_resources boolean,
    distance_from_earth numeric,
    planet_id integer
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    planet_type character varying(30) NOT NULL,
    name character varying(60) NOT NULL,
    planet_description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years integer,
    number_of_moons integer,
    distance_from_earth numeric,
    star_id integer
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    star_description text,
    number_of_planets_system integer,
    star_type character varying(40) NOT NULL,
    age_in_millions_of_years integer,
    it_has_system boolean,
    is_spherical boolean,
    distance_from_earth numeric,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 4500, true, false, 6000, 1);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 4500, false, false, 7180, 1);
INSERT INTO public.comet VALUES (3, 'Shoemaker-Levy 9', 4500, false, false, 778, 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milky Way', 1, 'Our home galaxy, a barred spiral', 13600, true, 400000, 0);
INSERT INTO public.galaxy VALUES ('Andromeda', 2, 'Nearest spiral galaxy to Milky Way', 10100, false, 1000000, 2537000.90);
INSERT INTO public.galaxy VALUES ('Triangulum', 3, 'Third largest in the Local Group', 11000, false, 40000, 2730000.90);
INSERT INTO public.galaxy VALUES ('Whirlpool', 4, 'Classic spiral galaxy with active nucleus', 400, false, 100000, 23000000.999);
INSERT INTO public.galaxy VALUES ('Sombrero', 5, 'Bright nucleus and large central bulge', 13250, false, 200000, 29350000);
INSERT INTO public.galaxy VALUES ('Centaurus', 6, 'Nearest radio gaalxy to Earth', 13270, false, 100000, 13000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Earths only natural satellite', 4500, 'Rocky', 'Moon', true, true, 0.384, 3);
INSERT INTO public.moon VALUES (2, 'Larger of Mars two moons, heavily cratered', 4500, 'Rocky', 'Phobos', false, false, 225, 4);
INSERT INTO public.moon VALUES (3, 'Smaller and more distant moon of Mars', 4500, 'Rocky', 'Deimos', false, false, 225, 4);
INSERT INTO public.moon VALUES (4, 'Most volcanically active body in solar system', 4500, 'Volcanic', 'Io', false, true, 778, 5);
INSERT INTO public.moon VALUES (5, 'Icy moon with subsurface ocean', 4500, 'Icy', 'Europa', true, true, 778, 5);
INSERT INTO public.moon VALUES (6, 'Largest moon in the solar system', 4500, 'Rocky', 'Ganymede', true, true, 778, 5);
INSERT INTO public.moon VALUES (7, 'Heavily cratered and ancient surface', 4500, 'Rocky', 'Callisto', true, false, 778, 5);
INSERT INTO public.moon VALUES (8, 'Small irregularly shaped inner moon', 4500, 'Rocky', 'Amalthea', false, false, 778, 5);
INSERT INTO public.moon VALUES (9, 'Has a thick atmosphere and liquid methane lakes', 4500, 'Atmospheric', 'Titan', true, true, 1400, 6);
INSERT INTO public.moon VALUES (10, 'Shoots water geysers from its south pole', 4500, 'Icy', 'Enceladus', true, true, 1400, 6);
INSERT INTO public.moon VALUES (11, 'Has a giant crater resembling the Death Star', 4500, 'Rocky', 'Mimas', true, false, 1400, 6);
INSERT INTO public.moon VALUES (12, 'Saturns second largest moon', 4500, 'Rocky', 'Rhea', true, false, 1400, 6);
INSERT INTO public.moon VALUES (13, 'Has bright wispy terrain on its surface', 4500, 'Rocky', 'Dione', true, false, 1400, 6);
INSERT INTO public.moon VALUES (14, 'Brightest of Uranuss moons', 4500, 'Icy', 'Ariel', true, false, 2900, 7);
INSERT INTO public.moon VALUES (15, 'Darkest of the major Uranian moons', 4500, 'Rocky', 'Umbriel', true, false, 2900, 7);
INSERT INTO public.moon VALUES (16, 'Largest moon of Uranus', 4500, 'Rocky', 'Titania', true, false, 2900, 7);
INSERT INTO public.moon VALUES (17, 'Outermost of Uranuss major moons', 4500, 'Rocky', 'Oberon', true, false, 2900, 7);
INSERT INTO public.moon VALUES (18, 'Only large moon with retrograde orbit', 4500, 'Icy', 'Triton', true, true, 4700, 8);
INSERT INTO public.moon VALUES (19, 'Has one of the most eccentric orbits known', 4500, 'Rocky', 'Nereid', false, false, 4700, 8);
INSERT INTO public.moon VALUES (20, 'Irregularly shaped dark moon of Neptune', 4500, 'Rocky', 'Proteus', false, false, 4700, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Terrestrial', 'Mercury', 'Smallest planet in the solar system', false, true, 4500, 0, 77, 1);
INSERT INTO public.planet VALUES (2, 'Terrestrial', 'Venus', 'Hottest planet with thick toxic atmosphere', false, true, 4500, 0, 261, 1);
INSERT INTO public.planet VALUES (3, 'Terrestrial', 'Earth', 'Only known planet to harbor life', true, true, 4500, 1, 0, 1);
INSERT INTO public.planet VALUES (4, 'Terrestrial', 'Mars', 'The Red Planet with the tallest volcano', false, true, 4500, 2, 225, 1);
INSERT INTO public.planet VALUES (5, 'Gas Giant', 'Jupiter', 'Largest planet in the solar system', false, true, 4500, 95, 778, 1);
INSERT INTO public.planet VALUES (6, 'Gas Giant', 'Saturn', 'Known for its stunning ring system', false, true, 4500, 83, 1400, 1);
INSERT INTO public.planet VALUES (7, 'Ice Giant', 'Uranus', 'Rotates on its side', false, true, 4500, 27, 2900, 1);
INSERT INTO public.planet VALUES (8, 'Ice Giant', 'Neptune', 'Windiest planet in the solar system', false, true, 4500, 16, 4700, 1);
INSERT INTO public.planet VALUES (9, 'Terrestrial', 'Proxima b', 'Potentially habitable exoplanet', false, true, 4850, 0, 24986000, 4);
INSERT INTO public.planet VALUES (10, 'Terrestrial', 'Proxima c', 'Super-Earth orbiting Proxima Centauri', false, true, 4850, 0, 24986000, 4);
INSERT INTO public.planet VALUES (11, 'Terrestrial', 'Kepler-438b', 'One of the most Earth-like exoplanets found', false, true, 4000, 0, 472000000, 3);
INSERT INTO public.planet VALUES (12, 'Super Earth', 'Kepler-22b', 'First confirmed exoplanet in habitable zone', false, true, 3900, 0, 620000000, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at the center of our solar system', 8, 'Yellow Dwarf', 4600, true, true, 0.0000158, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Brightest star in the night sky', 0, 'White Dwarf', 242, false, true, 8.6, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'A red supergiant nearing the end of life', 0, 'Red Supergiant', 8, false, true, 700, 1);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 'Closest star to the sun', 2, 'Red Dwarf', 4850, true, true, 4.24, 1);
INSERT INTO public.star VALUES (5, 'Vega', 'Bright star in the constellation Lyra', 0, 'White Main Sequence', 455, false, true, 25, 1);
INSERT INTO public.star VALUES (6, 'Alpheratz', 'Brightest star in Andromeda Constellation', 0, 'Subgiant', 60, false, true, 97, 2);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: comet comet_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

