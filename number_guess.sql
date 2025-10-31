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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    username character varying(22) NOT NULL,
    games_played integer,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES ('ali', 3, 12);
INSERT INTO public.users VALUES ('user_1761937987441', 3, 596);
INSERT INTO public.users VALUES ('user_1761937987442', 6, 295);
INSERT INTO public.users VALUES ('user_1761938063327', 3, 543);
INSERT INTO public.users VALUES ('user_1761938063328', 6, 179);
INSERT INTO public.users VALUES ('ahmed', 2, 30);
INSERT INTO public.users VALUES ('user_1761937788953', 2, 81);
INSERT INTO public.users VALUES ('user_1761937788954', 5, 207);
INSERT INTO public.users VALUES ('user_1761938159037', 3, 326);
INSERT INTO public.users VALUES ('user_1761937841999', 2, 277);
INSERT INTO public.users VALUES ('user_1761938159038', 6, 633);
INSERT INTO public.users VALUES ('user_1761937842000', 5, 348);
INSERT INTO public.users VALUES ('user_1761938191308', 2, 427);
INSERT INTO public.users VALUES ('user_1761937886596', 3, 277);
INSERT INTO public.users VALUES ('user_1761937886597', 6, 141);
INSERT INTO public.users VALUES ('user_1761938191309', 5, 201);
INSERT INTO public.users VALUES ('user_1761937897811', 3, 280);
INSERT INTO public.users VALUES ('user_1761937897812', 6, 181);
INSERT INTO public.users VALUES ('user_1761938234377', 2, 345);
INSERT INTO public.users VALUES ('user_1761938234378', 5, 246);
INSERT INTO public.users VALUES ('user_1761937907540', 3, 299);
INSERT INTO public.users VALUES ('user_1761937907541', 6, 440);


--
-- PostgreSQL database dump complete
--

