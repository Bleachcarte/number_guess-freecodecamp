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
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    guesses integer NOT NULL,
    user_id integer
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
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
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (10, 630, 4);
INSERT INTO public.games VALUES (11, 324, 4);
INSERT INTO public.games VALUES (5, 137, 3);
INSERT INTO public.games VALUES (12, 485, 5);
INSERT INTO public.games VALUES (13, 603, 5);
INSERT INTO public.games VALUES (1, 7, 1);
INSERT INTO public.games VALUES (14, 631, 4);
INSERT INTO public.games VALUES (15, 497, 4);
INSERT INTO public.games VALUES (16, 30, 4);
INSERT INTO public.games VALUES (17, 807, 18);
INSERT INTO public.games VALUES (18, 766, 18);
INSERT INTO public.games VALUES (19, 665, 19);
INSERT INTO public.games VALUES (20, 475, 19);
INSERT INTO public.games VALUES (21, 172, 18);
INSERT INTO public.games VALUES (22, 988, 18);
INSERT INTO public.games VALUES (23, 905, 18);
INSERT INTO public.games VALUES (2, 11, 1);
INSERT INTO public.games VALUES (24, 438, 20);
INSERT INTO public.games VALUES (25, 637, 20);
INSERT INTO public.games VALUES (26, 938, 21);
INSERT INTO public.games VALUES (27, 157, 21);
INSERT INTO public.games VALUES (28, 66, 20);
INSERT INTO public.games VALUES (29, 422, 20);
INSERT INTO public.games VALUES (30, 233, 20);
INSERT INTO public.games VALUES (31, 82, 22);
INSERT INTO public.games VALUES (32, 456, 23);
INSERT INTO public.games VALUES (33, 430, 23);
INSERT INTO public.games VALUES (34, 969, 22);
INSERT INTO public.games VALUES (4, 153, 2);
INSERT INTO public.games VALUES (35, 419, 22);
INSERT INTO public.games VALUES (36, 50, 22);
INSERT INTO public.games VALUES (3, 20, 2);
INSERT INTO public.games VALUES (7, 62, 2);
INSERT INTO public.games VALUES (9, 152, 2);
INSERT INTO public.games VALUES (8, 69, 2);
INSERT INTO public.games VALUES (6, 140, 3);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Dan');
INSERT INTO public.users VALUES (2, 'user_1774375773857');
INSERT INTO public.users VALUES (3, 'user_1774375773856');
INSERT INTO public.users VALUES (4, 'user_1774376079439');
INSERT INTO public.users VALUES (5, 'user_1774376079438');
INSERT INTO public.users VALUES (6, 'user_1774377506142');
INSERT INTO public.users VALUES (7, 'user_1774377506141');
INSERT INTO public.users VALUES (9, 'user_1774377510819');
INSERT INTO public.users VALUES (10, 'user_1774377510818');
INSERT INTO public.users VALUES (12, 'user_1774377552957');
INSERT INTO public.users VALUES (13, 'user_1774377552956');
INSERT INTO public.users VALUES (14, 'user_1774377755227');
INSERT INTO public.users VALUES (15, 'user_1774377755226');
INSERT INTO public.users VALUES (16, 'user_1774377809076');
INSERT INTO public.users VALUES (17, 'user_1774377809075');
INSERT INTO public.users VALUES (18, 'user_1774377834318');
INSERT INTO public.users VALUES (19, 'user_1774377834317');
INSERT INTO public.users VALUES (20, 'user_1774377852306');
INSERT INTO public.users VALUES (21, 'user_1774377852305');
INSERT INTO public.users VALUES (22, 'user_1774377958477');
INSERT INTO public.users VALUES (23, 'user_1774377958476');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 36, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 23, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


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
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

