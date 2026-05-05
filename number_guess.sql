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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO postgres;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Favour', 1, 24);
INSERT INTO public.users VALUES (3, 'user_1777948752096', 2, 248);
INSERT INTO public.users VALUES (2, 'user_1777948752097', 5, 15);
INSERT INTO public.users VALUES (19, 'user_1777954778100', 2, 787);
INSERT INTO public.users VALUES (5, 'user_1777949429286', 2, 82);
INSERT INTO public.users VALUES (18, 'user_1777954778101', 5, 246);
INSERT INTO public.users VALUES (4, 'user_1777949429287', 5, 26);
INSERT INTO public.users VALUES (7, 'user_1777949879699', 2, 410);
INSERT INTO public.users VALUES (21, 'user_1777955615527', 2, 359);
INSERT INTO public.users VALUES (6, 'user_1777949879700', 5, 202);
INSERT INTO public.users VALUES (20, 'user_1777955615528', 5, 112);
INSERT INTO public.users VALUES (9, 'user_1777950030574', 2, 236);
INSERT INTO public.users VALUES (8, 'user_1777950030575', 5, 196);
INSERT INTO public.users VALUES (11, 'user_1777950760537', 2, 365);
INSERT INTO public.users VALUES (23, 'user_1777955891335', 2, 538);
INSERT INTO public.users VALUES (10, 'user_1777950760538', 5, 156);
INSERT INTO public.users VALUES (22, 'user_1777955891336', 5, 4);
INSERT INTO public.users VALUES (13, 'user_1777951024318', 2, 323);
INSERT INTO public.users VALUES (12, 'user_1777951024319', 5, 46);
INSERT INTO public.users VALUES (25, 'user_1777956099561', 2, 316);
INSERT INTO public.users VALUES (15, 'user_1777951466791', 2, 152);
INSERT INTO public.users VALUES (14, 'user_1777951466792', 5, 6);
INSERT INTO public.users VALUES (24, 'user_1777956099562', 5, 85);
INSERT INTO public.users VALUES (17, 'user_1777952624828', 2, 18);
INSERT INTO public.users VALUES (16, 'user_1777952624829', 5, 31);
INSERT INTO public.users VALUES (27, 'user_1777956437569', 2, 207);
INSERT INTO public.users VALUES (26, 'user_1777956437570', 5, 253);
INSERT INTO public.users VALUES (29, 'user_1777956486875', 2, 10);
INSERT INTO public.users VALUES (28, 'user_1777956486876', 5, 88);
INSERT INTO public.users VALUES (31, 'user_1777957019255', 2, 101);
INSERT INTO public.users VALUES (30, 'user_1777957019256', 5, 49);
INSERT INTO public.users VALUES (33, 'user_1777957317798', 2, 953);
INSERT INTO public.users VALUES (32, 'user_1777957317799', 5, 117);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 33, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

