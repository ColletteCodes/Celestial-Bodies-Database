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
    name character varying(50) NOT NULL,
    age_in_millions_of_years numeric(8,1),
    description text,
    sustains_life_one_to_ten integer,
    type_id integer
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years numeric(8,1),
    description text,
    is_spherical boolean,
    sustains_life_one_to_ten integer,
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years numeric(8,1),
    description text,
    is_spherical boolean,
    sustains_life_one_to_ten integer,
    star_id integer,
    type_id integer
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years numeric(8,1),
    description text,
    sustains_life_one_to_ten integer,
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
-- Name: type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.type (
    type_id integer NOT NULL,
    applies_to_planet boolean,
    applies_to_galaxy boolean,
    description text,
    name character varying(50) NOT NULL
);


ALTER TABLE public.type OWNER TO freecodecamp;

--
-- Name: type_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.type_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.type_type_id_seq OWNER TO freecodecamp;

--
-- Name: type_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.type_type_id_seq OWNED BY public.type.type_id;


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
-- Name: type type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.type ALTER COLUMN type_id SET DEFAULT nextval('public.type_type_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way Galaxy', 13600.0, 'Our home galaxy, containing billions of stars, planets, and moons, including our solar system.', 10, 13);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy', 7500.0, 'The nearest major galaxy to the Milky Way, containing an enormous population of stars and potentially billions of planetary systems.', 5, 13);
INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy (M33)', NULL, 'A smaller spiral galaxy approximately 3 million light-years away, containing billions of stars and active star-forming regions.', 4, 12);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud (LMC)', 13000.0, 'A neighboring dwarf galaxy containing stars of different ages, gas clouds, and active regions of stellar formation.', 4, 17);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud (SMC)', 13000.0, 'A small companion galaxy to the Milky Way containing ancient stars, young stars, and extensive clouds of gas and dust.', 4, 17);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool Galaxy (M51)', 8000.0, 'A beautiful spiral galaxy with prominent arms and active star formation. Astronomers have identified a possible planet outside our galaxy within M51.', 4, 12);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon (Luna)', 4500.0, 'Earth''s natural satellite, with a rocky, heavily cratered surface. Its gravitational pull helps create Earth''s ocean tides.', true, 1, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', NULL, 'The larger of Mars'' two moons. A small, irregularly shaped rocky body with a heavily cratered surface.', false, 1, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', NULL, 'The smaller of Mars'' two moons, with an irregular shape and a surface covered in loose material.', false, 1, 4);
INSERT INTO public.moon VALUES (4, 'Io', NULL, 'An extremely volcanic moon with hundreds of active volcanoes and a surface containing sulfur compounds.', true, 1, 5);
INSERT INTO public.moon VALUES (5, 'Europa', NULL, 'An icy moon believed to contain a vast saltwater ocean beneath its frozen surface.', true, 5, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', NULL, 'The largest moon in the solar system, with an icy surface, a magnetic field, and evidence of underground oceans.', true, 5, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', NULL, 'A large, heavily cratered icy moon with an ancient surface and evidence suggesting an underground ocean.', true, 5, 5);
INSERT INTO public.moon VALUES (8, 'Titan', NULL, 'Saturn''s largest moon, with a thick atmosphere, methane lakes, rivers, and possible underground water.', true, 5, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', NULL, 'An icy moon with geysers that release water vapor and ice particles from a subsurface ocean.', true, 5, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', NULL, 'A small, icy moon with an enormous impact crater named Herschel, giving it a distinctive appearance.', false, 1, 6);
INSERT INTO public.moon VALUES (11, 'Tethys', NULL, 'A predominantly icy moon with a large impact crater and an enormous surface canyon.', false, 1, 6);
INSERT INTO public.moon VALUES (12, 'Dione', NULL, 'An icy moon featuring deep fractures, bright cliffs, and heavily cratered terrain.', true, 1, 6);
INSERT INTO public.moon VALUES (13, 'Rhea', NULL, 'Saturn''s second-largest moon, composed mainly of ice and rock, with an extensively cratered surface.', true, 1, 6);
INSERT INTO public.moon VALUES (14, 'Iapetus', NULL, 'An icy moon with dramatically contrasting dark and bright hemispheres and a prominent equatorial ridge.', true, 1, 6);
INSERT INTO public.moon VALUES (15, 'Miranda', NULL, 'A small icy moon with unusual cliffs, deep canyons, and varied geological formations.', false, 1, 7);
INSERT INTO public.moon VALUES (16, 'Ariel', NULL, 'A relatively bright icy moon with valleys, fractures, and evidence of past geological activity.', true, 5, 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', NULL, 'A dark, heavily cratered icy moon with an ancient surface.', true, 5, 7);
INSERT INTO public.moon VALUES (18, 'Titania', NULL, 'Uranus'' largest moon, featuring impact craters, extensive faults, and large canyons.', true, 5, 7);
INSERT INTO public.moon VALUES (19, 'Oberon', NULL, 'Uranus'' second-largest moon, with a dark, heavily cratered surface and evidence of ancient geological activity.', true, 5, 7);
INSERT INTO public.moon VALUES (20, 'Triton', NULL, 'Neptune''s largest moon, featuring nitrogen ice, geysers, and an unusual backward orbit.', true, 5, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4500.0, 'The smallest planet and closest to the Sun. Has a heavily cratered, rocky surface.', true, 1, 1, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 4500.0, 'A rocky planet with an extremely thick atmosphere and the hottest surface temperatures of any planet.', true, 1, 1, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 4500.0, 'Our home planet, containing liquid oceans, a protective atmosphere, and diverse ecosystems.', true, 10, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 4500.0, 'A cold, reddish planet with volcanoes, canyons, polar ice, and evidence of ancient water.', true, 5, 1, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4500.0, 'The largest planet, consisting primarily of hydrogen and helium, with enormous storms.', true, 2, 1, 2);
INSERT INTO public.planet VALUES (6, 'Saturn', 4500.0, 'A massive gas giant famous for its extensive ring system made primarily of icy particles.', true, 2, 1, 2);
INSERT INTO public.planet VALUES (7, 'Uranus', 4500.0, 'An ice giant with a blue-green appearance caused by atmospheric methane and an unusually tilted rotation axis.', true, 1, 1, 3);
INSERT INTO public.planet VALUES (8, 'Neptune', 4500.0, 'A distant blue ice giant known for powerful winds and extremely cold atmospheric conditions.', true, 1, 1, 3);
INSERT INTO public.planet VALUES (9, 'Pluto', 4500.0, 'An icy dwarf planet with mountains, glaciers, a thin atmosphere, and several moons.', true, 2, 1, 4);
INSERT INTO public.planet VALUES (10, 'Ceres', 4500.0, 'The largest object in the asteroid belt, containing water ice, salts, and evidence of past briny activity.', true, 3, 1, 4);
INSERT INTO public.planet VALUES (11, 'Eris', 4500.0, 'A distant, extremely cold dwarf planet with an icy surface and a moon named Dysnomia.', true, 1, 1, 4);
INSERT INTO public.planet VALUES (12, 'Makemake', 4500.0, 'A distant dwarf planet in the Kuiper Belt, with an extremely cold surface and a small moon.', true, 1, 1, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun (Sol)', 4600.0, 'A yellow dwarf star at the center of our solar system. Its energy provides the warmth and light necessary for life on Earth.', 10, 1);
INSERT INTO public.star VALUES (2, 'AE Andromedae', NULL, 'An extremely luminous, massive blue variable star whose brightness changes over time.', 1, 2);
INSERT INTO public.star VALUES (3, 'M33 X-7 Companion Star', 5.8, 'A massive, extremely hot star orbiting a stellar-mass black hole in a binary system.', 1, 3);
INSERT INTO public.star VALUES (4, 'R136a1', 1.5, 'An extraordinarily massive and luminous star located in the Tarantula Nebula.', 1, 4);
INSERT INTO public.star VALUES (5, 'HD 5980 A', 2.6, 'A massive, extremely luminous star belonging to a multiple-star system. It has experienced dramatic changes in brightness.', 1, 5);
INSERT INTO public.star VALUES (6, 'M51-ULS-1 A', 4.0, 'A massive blue supergiant belonging to a binary system that may contain one of the first planet candidates identified outside the Milky Way.', 1, 6);


--
-- Data for Name: type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.type VALUES (1, true, false, 'Planets made primarily of rock and metal, with solid surfaces.', 'Terrestrial Planet');
INSERT INTO public.type VALUES (2, true, false, 'Large planets composed mainly of hydrogen and helium, without solid surfaces.', 'Gas Giant');
INSERT INTO public.type VALUES (3, true, false, 'Large planets containing water, ammonia, and methane deep within their interiors.', 'Ice Giant');
INSERT INTO public.type VALUES (4, true, false, 'Nearly round celestial bodies that orbit the Sun but have not cleared their orbital neighborhoods.', 'Dwarf Planet');
INSERT INTO public.type VALUES (5, true, false, 'Planets larger than Earth but smaller than Neptune. They may have rocky surfaces.', 'Super-Earth');
INSERT INTO public.type VALUES (6, true, false, 'Planets smaller than Neptune with thick atmospheres, typically containing hydrogen and helium.', 'Mini-Neptune');
INSERT INTO public.type VALUES (7, true, false, 'Gas giants that orbit extremely close to their stars, resulting in very high temperatures.', 'Hot Jupiter');
INSERT INTO public.type VALUES (8, true, false, 'Planets believed to contain extensive amounts of water, potentially covering much of their surfaces.', 'Ocean Planet');
INSERT INTO public.type VALUES (9, true, false, 'Extremely hot rocky planets that may have molten rock covering portions of their surfaces.', 'Lava Planet');
INSERT INTO public.type VALUES (10, true, false, 'Planets that travel through space without orbiting a star.', 'Rogue Planet');
INSERT INTO public.type VALUES (11, true, false, 'Planets located outside our solar system that orbit other stars.', 'Exoplanet');
INSERT INTO public.type VALUES (12, false, true, 'A galaxy with a flat, rotating disk, a central bulge, and spiral arms containing stars, gas, and dust.', 'Spiral Galaxy');
INSERT INTO public.type VALUES (13, false, true, 'A spiral galaxy with a bar-shaped structure of stars across its center. Its spiral arms extend from the ends of the bar.', 'Barred Spiral Galaxy');
INSERT INTO public.type VALUES (14, false, true, 'A round or oval-shaped galaxy containing mostly older stars, with little gas, dust, or new star formation.', 'Elliptical Galaxy');
INSERT INTO public.type VALUES (15, false, true, 'A disk-shaped galaxy with a central bulge but no distinct spiral arms. It shares characteristics of spiral and elliptical galaxies.', 'Lenticular Galaxy');
INSERT INTO public.type VALUES (16, false, true, 'A galaxy without a defined shape or organized structure. It often contains gas, dust, and young stars.', 'Irregular Galaxy');
INSERT INTO public.type VALUES (17, false, true, 'A relatively small galaxy containing fewer stars than larger galaxies. It can be elliptical, irregular, or spiral.', 'Dwarf Galaxy');
INSERT INTO public.type VALUES (18, false, true, 'A galaxy with an unusual or distorted appearance, sometimes resulting from interactions or collisions with other galaxies.', 'Peculiar Galaxy');
INSERT INTO public.type VALUES (19, false, true, 'A galaxy with an unusually energetic center, typically powered by matter surrounding a supermassive black hole.', 'Active Galaxy');
INSERT INTO public.type VALUES (20, false, true, 'An active galaxy with a very bright central region that produces intense radiation.', 'Seyfert Galaxy');
INSERT INTO public.type VALUES (21, false, true, 'A galaxy hosting an extremely luminous active galactic nucleus powered by matter falling toward a supermassive black hole.', 'Quasar Galaxy');
INSERT INTO public.type VALUES (22, false, true, 'An active galaxy that emits unusually strong radio waves, often from large jets and lobes.', 'Radio Galaxy');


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
-- Name: type_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.type_type_id_seq', 22, true);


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
-- Name: type type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.type
    ADD CONSTRAINT type_name_key UNIQUE (name);


--
-- Name: type type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.type
    ADD CONSTRAINT type_pkey PRIMARY KEY (type_id);


--
-- Name: galaxy galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_type_id_fkey FOREIGN KEY (type_id) REFERENCES public.type(type_id);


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
-- Name: planet planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_type_id_fkey FOREIGN KEY (type_id) REFERENCES public.type(type_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

