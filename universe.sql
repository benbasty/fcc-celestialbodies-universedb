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
    name character varying(100) NOT NULL,
    description text,
    perihelion_distance_au integer,
    last_observed_year integer NOT NULL,
    orbital_period_years numeric(10,2),
    has_visible_coma boolean,
    is_sungrazer boolean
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
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    galaxy_type character varying(50) NOT NULL,
    age_in_millions integer,
    speed integer,
    distance_from_earth numeric(10,2),
    has_black_hole boolean,
    is_visible boolean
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
    name character varying(100) NOT NULL,
    description text,
    planet_id integer NOT NULL,
    diameter_km integer,
    surface_temp_celsius integer,
    distance_from_planet numeric(10,2),
    orbital_period_days numeric(10,2),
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    star_id integer NOT NULL,
    diameter_km integer,
    number_of_moons integer,
    distance_from_star numeric(10,2),
    has_life boolean,
    is_habitable boolean,
    orbital_period_days numeric(10,2)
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
    name character varying(100) NOT NULL,
    description text,
    galaxy_id integer NOT NULL,
    rotation_period_days integer,
    temperature_kelvin integer NOT NULL,
    mass_solar_masses numeric(5,2),
    is_main_sequence boolean,
    has_planets boolean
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

INSERT INTO public.comet VALUES (1, 'Halley', 'Most famous periodic comet.', 1, 1986, 75.30, true, false);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 'Great comet of 1997.', 1, 1997, 2533.00, true, false);
INSERT INTO public.comet VALUES (3, 'NEOWISE', 'Bright comet of 2020.', 1, 2020, 6800.00, true, false);
INSERT INTO public.comet VALUES (4, 'ISON', 'Sungrazing comet that broke apart.', 2, 2013, 1000000.00, true, true);
INSERT INTO public.comet VALUES (5, 'Hyakutake', 'Comet with long ion tail.', 1, 1996, 70000.00, true, false);
INSERT INTO public.comet VALUES (6, 'Tempel-Tuttle', 'Parent comet of Leonid meteors.', 1, 2031, 33.20, true, false);
INSERT INTO public.comet VALUES (7, 'Swift-Tuttle', 'Parent comet of Perseid meteors.', 1, 2126, 133.00, true, false);
INSERT INTO public.comet VALUES (8, 'Encke', 'Shortest period comet.', 1, 2023, 3.30, true, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy. Contains our solar system.', 'Spiral', 13600, 220, 0.03, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy to the Milky Way.', 'Spiral', 10000, 110, 2.54, true, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third largest galaxy in the Local Group.', 'Spiral', 9000, 190, 3.00, false, true);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Galaxy with bright nucleus and large central bulge.', 'Elliptical', 13000, 250, 29.30, true, false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Classic spiral galaxy with well-defined arms.', 'Spiral', 8000, 200, 23.00, false, false);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 'Large face-on spiral galaxy.', 'Spiral', 7500, 230, 21.00, false, true);
INSERT INTO public.galaxy VALUES (7, 'Centaurus A', 'Radio galaxy with prominent dust lane.', 'Lenticular', 12000, 280, 13.00, true, false);
INSERT INTO public.galaxy VALUES (8, 'Messier 87', 'Giant elliptical with famous black hole image.', 'Elliptical', 14000, 300, 53.00, true, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'Earth''s moon.', 3, 3474, -20, 384.40, 27.30, false, true);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger Mars moon.', 4, 22, -40, 9.40, 0.32, false, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller Mars moon.', 4, 12, -40, 23.50, 1.26, false, false);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanic Jupiter moon.', 5, 3642, -130, 421.80, 1.77, false, true);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy Jupiter moon with ocean.', 5, 3122, -160, 671.10, 3.55, true, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in solar system.', 5, 5268, -150, 1070.00, 7.15, true, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered Jupiter moon.', 5, 4821, -140, 1883.00, 16.69, false, true);
INSERT INTO public.moon VALUES (8, 'Mimas', 'Death Star look-alike.', 6, 396, -200, 185.50, 0.94, false, true);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Water geysers moon.', 6, 504, -200, 238.00, 1.37, true, true);
INSERT INTO public.moon VALUES (10, 'Tethys', 'Icy Saturn moon.', 6, 1062, -190, 294.70, 1.89, false, true);
INSERT INTO public.moon VALUES (11, 'Dione', 'Icy moon with cliffs.', 6, 1123, -190, 377.40, 2.74, false, true);
INSERT INTO public.moon VALUES (12, 'Rhea', 'Second largest Saturn moon.', 6, 1527, -180, 527.10, 4.52, false, true);
INSERT INTO public.moon VALUES (13, 'Titan', 'Thick atmosphere moon.', 6, 5150, -180, 1221.90, 15.95, true, true);
INSERT INTO public.moon VALUES (14, 'Iapetus', 'Two-toned moon.', 6, 1469, -190, 3561.30, 79.33, false, true);
INSERT INTO public.moon VALUES (15, 'Miranda', 'Frankenstein moon.', 7, 471, -210, 129.80, 1.41, false, false);
INSERT INTO public.moon VALUES (16, 'Ariel', 'Bright Uranus moon.', 7, 1158, -210, 190.90, 2.52, false, true);
INSERT INTO public.moon VALUES (17, 'Umbriel', 'Dark Uranus moon.', 7, 1169, -210, 266.00, 4.14, false, true);
INSERT INTO public.moon VALUES (18, 'Titania', 'Largest Uranus moon.', 7, 1578, -210, 435.80, 8.71, false, true);
INSERT INTO public.moon VALUES (19, 'Oberon', 'Outer Uranus moon.', 7, 1523, -210, 582.60, 13.46, false, true);
INSERT INTO public.moon VALUES (20, 'Triton', 'Neptune''s largest moon.', 8, 2707, -235, 354.80, 5.88, true, true);
INSERT INTO public.moon VALUES (21, 'Nereid', 'Erratic orbit moon.', 8, 340, -235, 5513.00, 360.10, false, false);
INSERT INTO public.moon VALUES (22, 'Charon', 'Pluto''s largest moon.', 3, 1212, -220, 19.60, 6.40, false, true);
INSERT INTO public.moon VALUES (23, 'Styx', 'Tiny Pluto moon.', 3, 16, -220, 42.00, 20.20, false, false);
INSERT INTO public.moon VALUES (24, 'Kerberos', 'Small Pluto moon.', 3, 19, -220, 54.00, 32.10, false, false);
INSERT INTO public.moon VALUES (25, 'Hydra', 'Outer Pluto moon.', 3, 50, -220, 64.70, 38.20, false, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest and fastest planet.', 1, 4879, 0, 57.90, false, false, 88.00);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hottest planet with thick atmosphere.', 1, 12104, 0, 108.20, false, false, 225.00);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet with life.', 1, 12742, 1, 149.60, true, true, 365.00);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red planet with largest volcano.', 1, 6779, 2, 227.90, false, true, 687.00);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet in solar system.', 1, 139820, 79, 778.50, false, false, 4333.00);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Planet with spectacular rings.', 1, 116460, 83, 1434.00, false, false, 10759.00);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant that rotates on side.', 1, 50724, 27, 2872.50, false, false, 30687.00);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Windiest planet.', 1, 49244, 14, 4495.10, false, false, 60190.00);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Potentially habitable exoplanet.', 2, 11400, 0, 7.50, false, true, 11.00);
INSERT INTO public.planet VALUES (10, 'Proxima c', 'Cold exoplanet.', 2, 9500, 0, 24.00, false, false, 1928.00);
INSERT INTO public.planet VALUES (11, 'Betelgeuse b', 'Hypothetical planet.', 3, 150000, 0, 550.00, false, false, 2100.00);
INSERT INTO public.planet VALUES (12, 'Sirius b', 'White dwarf companion.', 4, 11600, 0, 20.00, false, false, 36525.00);
INSERT INTO public.planet VALUES (13, 'Vega b', 'Hot Neptune candidate.', 5, 38000, 0, 45.00, false, false, 200.00);
INSERT INTO public.planet VALUES (14, 'Rigel b', 'Massive planet candidate.', 6, 85000, 0, 800.00, false, false, 4500.00);
INSERT INTO public.planet VALUES (15, 'Polaris b', 'Companion to North Star.', 7, 40000, 0, 35.00, false, false, 11000.00);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at center of our solar system.', 1, 27, 5778, 1.00, true, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest star to our Sun.', 1, 83, 3042, 0.12, true, true);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red supergiant in Orion constellation.', 1, 2100, 3500, 11.60, false, false);
INSERT INTO public.star VALUES (4, 'Sirius A', 'Brightest star in night sky.', 1, 5, 9940, 2.06, true, false);
INSERT INTO public.star VALUES (5, 'Vega', 'Bright star in Lyra constellation.', 1, 13, 9602, 2.14, true, false);
INSERT INTO public.star VALUES (6, 'Rigel', 'Blue supergiant in Orion.', 1, 78, 12100, 21.00, false, false);
INSERT INTO public.star VALUES (7, 'Polaris', 'The North Star.', 2, 119, 6015, 5.40, true, false);
INSERT INTO public.star VALUES (8, 'Mirach', 'Bright star in Andromeda constellation.', 2, 90, 3800, 2.50, true, false);
INSERT INTO public.star VALUES (9, 'Alpheratz', 'Brightest star in Andromeda.', 2, 42, 13800, 3.00, true, false);
INSERT INTO public.star VALUES (10, 'Dumbbell', 'Planetary nebula central star.', 3, 15, 85000, 0.60, false, false);
INSERT INTO public.star VALUES (11, 'M33 X-7', 'Binary star system in Triangulum.', 3, 3, 35000, 70.00, false, false);
INSERT INTO public.star VALUES (12, 'Andromeda-V1', 'First variable star in Andromeda.', 2, 35, 4500, 1.20, true, false);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 8, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 25, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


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

