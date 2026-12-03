--
-- PostgreSQL database dump
--


-- Dumped from database version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)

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
    name character varying(40) NOT NULL,
    galaxy_type character varying(40) NOT NULL,
    distance_from_earth_mly numeric(8,3) NOT NULL,
    diameter_kly integer,
    description text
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


ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40) NOT NULL,
    planet_id integer NOT NULL,
    mean_radius_km numeric(7,1) NOT NULL,
    orbital_period_days numeric(8,3) NOT NULL,
    discovery_year integer,
    is_spherical boolean NOT NULL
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


ALTER SEQUENCE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    star_id integer NOT NULL,
    planet_type_id integer NOT NULL,
    mean_radius_km integer,
    orbital_period_days numeric(10,2) NOT NULL,
    has_life boolean NOT NULL,
    has_rings boolean NOT NULL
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


ALTER SEQUENCE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_type_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(20),
    mass_in_solar_masses numeric(7,3),
    age_in_millions_of_years integer,
    is_visible_to_naked_eye boolean NOT NULL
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


ALTER SEQUENCE public.star_star_id_seq OWNER TO freecodecamp;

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
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_type_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred spiral', 0.000, 100, 'Our home galaxy; the Sun sits in the Orion Arm.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2.537, 152, 'Nearest large galaxy to the Milky Way, catalogued as M31.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 2.730, 61, 'Third-largest member of the Local Group, catalogued as M33.');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'Magellanic spiral', 0.163, 32, 'Satellite of the Milky Way, seen from the southern hemisphere.');
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 'Dwarf irregular', 0.200, 19, 'Dwarf satellite galaxy of the Milky Way near the LMC.');
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Supergiant elliptical', 53.500, 132, 'Virgo cluster giant whose central black hole was imaged in 2019.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 1737.4, 27.322, NULL, true);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 11.1, 0.319, 1877, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 6.2, 1.263, 1877, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, 1821.6, 1.769, 1610, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 1560.8, 3.551, 1610, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 2634.1, 7.155, 1610, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 2410.3, 16.689, 1610, true);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 83.5, 0.498, 1892, false);
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 69.8, 250.560, 1904, false);
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 198.2, 0.942, 1789, true);
INSERT INTO public.moon VALUES (11, 'Enceladus', 6, 252.1, 1.370, 1789, true);
INSERT INTO public.moon VALUES (12, 'Tethys', 6, 531.1, 1.888, 1684, true);
INSERT INTO public.moon VALUES (13, 'Dione', 6, 561.4, 2.737, 1684, true);
INSERT INTO public.moon VALUES (14, 'Rhea', 6, 763.8, 4.518, 1672, true);
INSERT INTO public.moon VALUES (15, 'Titan', 6, 2574.7, 15.945, 1655, true);
INSERT INTO public.moon VALUES (16, 'Hyperion', 6, 135.0, 21.277, 1848, false);
INSERT INTO public.moon VALUES (17, 'Iapetus', 6, 734.5, 79.321, 1671, true);
INSERT INTO public.moon VALUES (18, 'Miranda', 7, 235.8, 1.413, 1948, true);
INSERT INTO public.moon VALUES (19, 'Ariel', 7, 578.9, 2.520, 1851, true);
INSERT INTO public.moon VALUES (20, 'Umbriel', 7, 584.7, 4.144, 1851, true);
INSERT INTO public.moon VALUES (21, 'Titania', 7, 788.4, 8.706, 1787, true);
INSERT INTO public.moon VALUES (22, 'Oberon', 7, 761.4, 13.463, 1787, true);
INSERT INTO public.moon VALUES (23, 'Triton', 8, 1353.4, 5.877, 1846, true);
INSERT INTO public.moon VALUES (24, 'Nereid', 8, 170.0, 360.130, 1949, false);
INSERT INTO public.moon VALUES (25, 'Proteus', 8, 210.0, 1.122, 1989, false);
INSERT INTO public.moon VALUES (26, 'Charon', 9, 606.0, 6.387, 1978, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 1, 2440, 87.97, false, false);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 1, 6052, 224.70, false, false);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 1, 6371, 365.26, true, false);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 1, 3390, 686.98, false, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 2, 69911, 4332.59, false, true);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 2, 58232, 10759.22, false, true);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 3, 25362, 30688.50, false, true);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 3, 24622, 60195.00, false, true);
INSERT INTO public.planet VALUES (9, 'Pluto', 1, 4, 1188, 90560.00, false, false);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', 2, 1, NULL, 11.19, false, false);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1d', 6, 1, 5020, 4.05, false, false);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', 6, 1, 5861, 6.10, false, false);
INSERT INTO public.planet VALUES (13, 'TRAPPIST-1f', 6, 1, 6658, 9.21, false, false);
INSERT INTO public.planet VALUES (14, 'Kepler-452b', 7, 5, 10385, 384.84, false, false);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'Terrestrial', 'Rocky planet with a solid surface, like Earth or Mars.');
INSERT INTO public.planet_type VALUES (2, 'Gas giant', 'Large planet made mostly of hydrogen and helium.');
INSERT INTO public.planet_type VALUES (3, 'Ice giant', 'Giant planet rich in water, ammonia and methane ices.');
INSERT INTO public.planet_type VALUES (4, 'Dwarf planet', 'Round body orbiting a star that has not cleared its orbit.');
INSERT INTO public.planet_type VALUES (5, 'Super-Earth', 'Planet heavier than Earth but lighter than the ice giants.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 1.000, 4600, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5Ve', 0.122, 4850, false);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 1, 'G2V', 1.079, 4850, true);
INSERT INTO public.star VALUES (4, 'Sirius A', 1, 'A1V', 2.063, 242, true);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 1, 'M1-M2 Ia-ab', 18.000, 8, true);
INSERT INTO public.star VALUES (6, 'TRAPPIST-1', 1, 'M8V', 0.090, 7600, false);
INSERT INTO public.star VALUES (7, 'Kepler-452', 1, 'G2V', 1.037, 6000, false);
INSERT INTO public.star VALUES (8, 'R136a1', 4, 'WN5h', 196.000, 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 26, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 5, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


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
-- Name: planet_type planet_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_key UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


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
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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


