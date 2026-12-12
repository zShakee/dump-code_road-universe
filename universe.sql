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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(12,2),
    number_of_stars integer,
    diameter_in_light_years integer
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
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(12,2),
    planet_id integer NOT NULL,
    number_of_craters integer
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
-- Name: more_info; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.more_info (
    name character varying(30) NOT NULL,
    is_in_andromeda boolean NOT NULL,
    age integer,
    more_info_id integer NOT NULL
);


ALTER TABLE public.more_info OWNER TO freecodecamp;

--
-- Name: more_info_more_info_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.more_info_more_info_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.more_info_more_info_id_seq OWNER TO freecodecamp;

--
-- Name: more_info_more_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.more_info_more_info_id_seq OWNED BY public.more_info.more_info_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(12,2),
    star_id integer NOT NULL,
    number_of_moons integer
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(12,2),
    number_of_planets integer,
    galaxy_id integer NOT NULL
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: more_info more_info_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.more_info ALTER COLUMN more_info_id SET DEFAULT nextval('public.more_info_more_info_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy.', true, true, 13600.00, 2000000000, 105700);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'A nearby major galaxy.', false, true, 10000.00, 2000000000, 220000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A spiral galaxy in the Local Group.', false, true, 10000.00, 1500000000, 60000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'A grand-design spiral galaxy.', false, true, 10000.00, 1800000000, 76000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'A galaxy with a prominent central bulge.', false, true, 13000.00, 1200000000, 50000);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'A satellite galaxy of the Milky Way.', false, false, 13000.00, 1500000000, 14000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth natural satellite.', false, true, 4530.00, 1, 1000);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Small inner moon of Mars.', false, false, 4500.00, 2, 100);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Outer moon of Mars.', false, false, 4500.00, 2, 50);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanically active moon of Jupiter.', false, true, 4500.00, 5, 200);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon of Jupiter.', false, true, 4500.00, 5, 300);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in the Solar System.', false, true, 4500.00, 5, 500);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered moon of Jupiter.', false, true, 4500.00, 5, 1500);
INSERT INTO public.moon VALUES (8, 'Titan', 'Moon of Saturn with a dense atmosphere.', false, true, 4500.00, 6, 200);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Icy moon of Saturn.', false, true, 4500.00, 6, 100);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Small moon of Saturn.', false, true, 4500.00, 6, 300);
INSERT INTO public.moon VALUES (11, 'Rhea', 'Moon of Saturn.', false, true, 4500.00, 6, 400);
INSERT INTO public.moon VALUES (12, 'Iapetus', 'Moon of Saturn with contrasting hemispheres.', false, true, 4500.00, 6, 600);
INSERT INTO public.moon VALUES (13, 'Titania', 'Largest moon of Uranus.', false, true, 4500.00, 7, 200);
INSERT INTO public.moon VALUES (14, 'Oberon', 'Outer major moon of Uranus.', false, true, 4500.00, 7, 250);
INSERT INTO public.moon VALUES (15, 'Ariel', 'Moon of Uranus with a bright surface.', false, true, 4500.00, 7, 150);
INSERT INTO public.moon VALUES (16, 'Umbriel', 'Dark moon of Uranus.', false, true, 4500.00, 7, 300);
INSERT INTO public.moon VALUES (17, 'Triton', 'Large retrograde moon of Neptune.', false, true, 4500.00, 8, 100);
INSERT INTO public.moon VALUES (18, 'Charon', 'Largest moon of Pluto.', false, true, 4500.00, 9, 50);
INSERT INTO public.moon VALUES (19, 'Nereid', 'Irregular moon of Neptune.', false, false, 4500.00, 8, 80);
INSERT INTO public.moon VALUES (20, 'Proteus', 'Irregular moon of Neptune.', false, false, 4500.00, 8, 120);


--
-- Data for Name: more_info; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.more_info VALUES ('Milky Way', false, 13600, 1);
INSERT INTO public.more_info VALUES ('Andromeda', true, 10000, 2);
INSERT INTO public.more_info VALUES ('Triangulum', false, 12000, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Our home planet.', true, true, 4540.00, 1, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'The red planet.', false, true, 4600.00, 1, 2);
INSERT INTO public.planet VALUES (3, 'Venus', 'The hottest planet in our Solar System.', false, true, 4500.00, 1, 0);
INSERT INTO public.planet VALUES (4, 'Mercury', 'The smallest planet in our Solar System.', false, true, 4500.00, 1, 0);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'The largest planet in our Solar System.', false, true, 4600.00, 1, 95);
INSERT INTO public.planet VALUES (6, 'Saturn', 'A gas giant famous for its rings.', false, true, 4500.00, 1, 146);
INSERT INTO public.planet VALUES (7, 'Uranus', 'An ice giant with a blue-green atmosphere.', false, true, 4500.00, 1, 28);
INSERT INTO public.planet VALUES (8, 'Neptune', 'The most distant planet in our Solar System.', false, true, 4500.00, 1, 16);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 'An exoplanet orbiting within its star habitable zone.', false, true, 4000.00, 2, 0);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', 'An exoplanet orbiting Proxima Centauri.', false, true, 5000.00, 2, 0);
INSERT INTO public.planet VALUES (11, 'Pluto', 'A dwarf planet in the Kuiper Belt.', false, true, 4500.00, 1, 5);
INSERT INTO public.planet VALUES (12, 'Ceres', 'A dwarf planet located in the asteroid belt.', false, true, 4500.00, 1, 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at the center of our Solar System.', false, true, 4600.00, 8, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'The closest known star to the Solar System.', false, true, 4850.00, 2, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'The brightest star in Earth night sky.', false, true, 242.00, 0, 1);
INSERT INTO public.star VALUES (4, 'Vega', 'A bright star in the constellation Lyra.', false, true, 455.00, 0, 2);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 'A red supergiant star in Orion.', false, true, 10000.00, 0, 3);
INSERT INTO public.star VALUES (6, 'Rigel', 'A blue supergiant star in Orion.', false, true, 8000.00, 0, 4);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: more_info_more_info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.more_info_more_info_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: more_info more_info_age_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.more_info
    ADD CONSTRAINT more_info_age_key UNIQUE (age);


--
-- Name: more_info more_info_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.more_info
    ADD CONSTRAINT more_info_pkey PRIMARY KEY (more_info_id);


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
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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
-- PostgreSQL database dump complete
--

