--
-- PostgreSQL database dump
--

\restrict cvcWdQKGPQhIgFuDLYne7Bbdz9CY9f91Hq0owuSacUEB9QviqHipJQjMYGcZQ2u

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE e_movie_ticketing;
--
-- Name: e_movie_ticketing; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE e_movie_ticketing WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'English_United States.1252';


ALTER DATABASE e_movie_ticketing OWNER TO postgres;

\unrestrict cvcWdQKGPQhIgFuDLYne7Bbdz9CY9f91Hq0owuSacUEB9QviqHipJQjMYGcZQ2u
\connect e_movie_ticketing
\restrict cvcWdQKGPQhIgFuDLYne7Bbdz9CY9f91Hq0owuSacUEB9QviqHipJQjMYGcZQ2u

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: cinema; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cinema (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    city character varying(100) NOT NULL,
    cinema_halls smallint NOT NULL,
    cinema_shows smallint NOT NULL
);


ALTER TABLE public.cinema OWNER TO postgres;

--
-- Name: cinema_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cinema_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cinema_id_seq OWNER TO postgres;

--
-- Name: cinema_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cinema_id_seq OWNED BY public.cinema.id;


--
-- Name: movie; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.movie (
    id integer NOT NULL,
    show_id integer NOT NULL,
    show_time time without time zone,
    movie_name character varying(100)
);


ALTER TABLE public.movie OWNER TO postgres;

--
-- Name: movie_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.movie_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.movie_id_seq OWNER TO postgres;

--
-- Name: movie_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.movie_id_seq OWNED BY public.movie.id;


--
-- Name: shows; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shows (
    id integer CONSTRAINT show_id_not_null NOT NULL,
    cinema_id integer CONSTRAINT show_cinema_id_not_null NOT NULL,
    hall_id smallint CONSTRAINT show_hall_id_not_null NOT NULL
);


ALTER TABLE public.shows OWNER TO postgres;

--
-- Name: show_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.show_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.show_id_seq OWNER TO postgres;

--
-- Name: show_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.show_id_seq OWNED BY public.shows.id;


--
-- Name: cinema id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cinema ALTER COLUMN id SET DEFAULT nextval('public.cinema_id_seq'::regclass);


--
-- Name: movie id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movie ALTER COLUMN id SET DEFAULT nextval('public.movie_id_seq'::regclass);


--
-- Name: shows id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shows ALTER COLUMN id SET DEFAULT nextval('public.show_id_seq'::regclass);


--
-- Data for Name: cinema; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.cinema VALUES (1, 'Galaxy', 'Delhi', 5, 25);
INSERT INTO public.cinema VALUES (2, 'Galaxy', 'Mumbai', 4, 20);
INSERT INTO public.cinema VALUES (3, 'Galalxy', 'Bangalore', 3, 15);
INSERT INTO public.cinema VALUES (4, 'Galaxy', 'Chennai', 2, 10);
INSERT INTO public.cinema VALUES (5, 'Galaxy', 'Kolkata', 1, 5);
INSERT INTO public.cinema VALUES (6, 'Sun', 'Mumbai', 2, 4);
INSERT INTO public.cinema VALUES (7, 'Sun', 'Delhi', 2, 4);
INSERT INTO public.cinema VALUES (8, 'Moon', 'Kochi', 2, 4);
INSERT INTO public.cinema VALUES (9, 'Moon', 'Jaipur', 2, 4);
INSERT INTO public.cinema VALUES (10, 'Mars', 'Chennai', 3, 9);
INSERT INTO public.cinema VALUES (11, 'Mars', 'Patna', 3, 9);
INSERT INTO public.cinema VALUES (12, 'Mars', 'Mumbai', 3, 9);
INSERT INTO public.cinema VALUES (13, 'Earth', 'Mumbai', 1, 4);


--
-- Data for Name: movie; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.movie VALUES (119, 33, '12:00:00', 'Avengers');
INSERT INTO public.movie VALUES (120, 33, '15:00:00', 'Avengers');
INSERT INTO public.movie VALUES (121, 33, '18:00:00', 'Avengers');
INSERT INTO public.movie VALUES (122, 33, '21:00:00', 'Avengers');
INSERT INTO public.movie VALUES (1, 1, '09:00:00', 'Avengers');
INSERT INTO public.movie VALUES (2, 1, '12:00:00', 'Avengers');
INSERT INTO public.movie VALUES (3, 1, '15:00:00', 'Avengers');
INSERT INTO public.movie VALUES (4, 1, '18:00:00', 'Avengers');
INSERT INTO public.movie VALUES (71, 15, '09:00:00', 'Avengers');
INSERT INTO public.movie VALUES (72, 15, '12:00:00', 'Avengers');
INSERT INTO public.movie VALUES (73, 15, '15:00:00', 'Avengers');
INSERT INTO public.movie VALUES (75, 15, '21:00:00', 'Avengers');
INSERT INTO public.movie VALUES (5, 1, '21:00:00', 'Avengers');
INSERT INTO public.movie VALUES (6, 2, '09:15:00', 'IronMan');
INSERT INTO public.movie VALUES (7, 2, '12:15:00', 'IronMan');
INSERT INTO public.movie VALUES (8, 2, '15:15:00', 'IronMan');
INSERT INTO public.movie VALUES (9, 2, '18:15:00', 'IronMan');
INSERT INTO public.movie VALUES (10, 2, '21:15:00', 'IronMan');
INSERT INTO public.movie VALUES (11, 3, '09:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (12, 3, '12:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (13, 3, '15:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (14, 3, '18:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (15, 3, '21:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (16, 4, '09:45:00', 'Avengers');
INSERT INTO public.movie VALUES (17, 4, '12:45:00', 'SpiderMan');
INSERT INTO public.movie VALUES (18, 4, '15:45:00', 'SpiderMan');
INSERT INTO public.movie VALUES (19, 4, '18:45:00', 'IronMan');
INSERT INTO public.movie VALUES (20, 4, '21:45:00', 'IronMan');
INSERT INTO public.movie VALUES (28, 6, '15:00:00', 'Avengers');
INSERT INTO public.movie VALUES (34, 7, '18:15:00', 'Avengers');
INSERT INTO public.movie VALUES (35, 7, '21:15:00', 'Avengers');
INSERT INTO public.movie VALUES (36, 8, '09:30:00', 'Avengers');
INSERT INTO public.movie VALUES (38, 8, '15:30:00', 'Avengers');
INSERT INTO public.movie VALUES (39, 8, '18:30:00', 'Avengers');
INSERT INTO public.movie VALUES (40, 8, '21:30:00', 'Avengers');
INSERT INTO public.movie VALUES (41, 9, '09:45:00', 'Avengers');
INSERT INTO public.movie VALUES (42, 9, '12:45:00', 'Avengers');
INSERT INTO public.movie VALUES (43, 9, '15:45:00', 'Avengers');
INSERT INTO public.movie VALUES (44, 9, '18:45:00', 'Avengers');
INSERT INTO public.movie VALUES (45, 9, '21:45:00', 'Avengers');
INSERT INTO public.movie VALUES (62, 13, '12:00:00', 'Avengers');
INSERT INTO public.movie VALUES (63, 13, '15:00:00', 'Avengers');
INSERT INTO public.movie VALUES (64, 13, '18:00:00', 'Avengers');
INSERT INTO public.movie VALUES (69, 14, '18:15:00', 'Avengers');
INSERT INTO public.movie VALUES (26, 6, '09:00:00', 'SpiderMan');
INSERT INTO public.movie VALUES (27, 6, '12:00:00', 'SpiderMan');
INSERT INTO public.movie VALUES (29, 6, '18:00:00', 'SpiderMan');
INSERT INTO public.movie VALUES (30, 6, '21:00:00', 'SpiderMan');
INSERT INTO public.movie VALUES (46, 10, '09:00:00', 'SpiderMan');
INSERT INTO public.movie VALUES (47, 10, '12:00:00', 'SpiderMan');
INSERT INTO public.movie VALUES (51, 11, '09:15:00', 'SpiderMan');
INSERT INTO public.movie VALUES (52, 11, '12:15:00', 'SpiderMan');
INSERT INTO public.movie VALUES (57, 12, '12:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (58, 12, '15:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (60, 12, '21:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (61, 13, '09:00:00', 'SpiderMan');
INSERT INTO public.movie VALUES (31, 7, '09:15:00', 'IronMan');
INSERT INTO public.movie VALUES (37, 8, '12:30:00', 'IronMan');
INSERT INTO public.movie VALUES (48, 10, '15:00:00', 'IronMan');
INSERT INTO public.movie VALUES (50, 10, '21:00:00', 'IronMan');
INSERT INTO public.movie VALUES (53, 11, '15:15:00', 'IronMan');
INSERT INTO public.movie VALUES (59, 12, '18:30:00', 'IronMan');
INSERT INTO public.movie VALUES (65, 13, '21:00:00', 'IronMan');
INSERT INTO public.movie VALUES (68, 14, '15:15:00', 'IronMan');
INSERT INTO public.movie VALUES (76, 16, '12:00:00', 'IronMan');
INSERT INTO public.movie VALUES (90, 23, '18:15:00', 'IronMan');
INSERT INTO public.movie VALUES (98, 26, '10:30:00', 'IronMan');
INSERT INTO public.movie VALUES (107, 29, '10:30:00', 'IronMan');
INSERT INTO public.movie VALUES (118, 32, '16:30:00', 'IronMan');
INSERT INTO public.movie VALUES (32, 7, '12:00:00', 'Bahubali');
INSERT INTO public.movie VALUES (33, 7, '15:15:00', 'Bahubali');
INSERT INTO public.movie VALUES (49, 10, '18:00:00', 'IronMan');
INSERT INTO public.movie VALUES (54, 11, '18:15:00', 'Bahubali');
INSERT INTO public.movie VALUES (55, 11, '21:15:00', 'Bahubali');
INSERT INTO public.movie VALUES (56, 12, '09:30:00', 'Bahubali');
INSERT INTO public.movie VALUES (66, 14, '09:15:00', 'IronMan');
INSERT INTO public.movie VALUES (67, 14, '12:15:00', 'SpiderMan');
INSERT INTO public.movie VALUES (70, 14, '21:15:00', 'Bahubali');
INSERT INTO public.movie VALUES (77, 16, '15:00:00', 'Avengers');
INSERT INTO public.movie VALUES (78, 17, '12:15:00', 'Avengers');
INSERT INTO public.movie VALUES (79, 17, '15:30:00', 'Avengers');
INSERT INTO public.movie VALUES (80, 18, '12:00:00', 'Avengers');
INSERT INTO public.movie VALUES (81, 18, '15:00:00', 'Avengers');
INSERT INTO public.movie VALUES (82, 19, '12:15:00', 'Avengers');
INSERT INTO public.movie VALUES (83, 19, '15:15:00', 'Avengers');
INSERT INTO public.movie VALUES (84, 20, '18:00:00', 'Avengers');
INSERT INTO public.movie VALUES (86, 21, '18:15:00', 'Avengers');
INSERT INTO public.movie VALUES (87, 21, '21:15:00', 'Avengers');
INSERT INTO public.movie VALUES (88, 22, '18:00:00', 'Avengers');
INSERT INTO public.movie VALUES (89, 22, '21:00:00', 'Avengers');
INSERT INTO public.movie VALUES (91, 23, '21:15:00', 'Avengers');
INSERT INTO public.movie VALUES (92, 24, '10:00:00', 'Avengers');
INSERT INTO public.movie VALUES (93, 24, '13:00:00', 'Avengers');
INSERT INTO public.movie VALUES (85, 20, '21:00:00', 'Bahubali');
INSERT INTO public.movie VALUES (108, 29, '13:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (109, 29, '16:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (111, 30, '13:00:00', 'SpiderMan');
INSERT INTO public.movie VALUES (112, 30, '16:00:00', 'SpiderMan');
INSERT INTO public.movie VALUES (113, 31, '10:15:00', 'SpiderMan');
INSERT INTO public.movie VALUES (114, 31, '13:15:00', 'SpiderMan');
INSERT INTO public.movie VALUES (116, 32, '10:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (117, 32, '13:30:00', 'SpiderMan');
INSERT INTO public.movie VALUES (110, 30, '10:00:00', 'Bahubali');
INSERT INTO public.movie VALUES (115, 31, '16:15:00', 'Bahubali');
INSERT INTO public.movie VALUES (21, 5, '10:00:00', 'Bahubali');
INSERT INTO public.movie VALUES (22, 5, '13:00:00', 'Bahubali');
INSERT INTO public.movie VALUES (74, 15, '18:00:00', 'Bahubali');
INSERT INTO public.movie VALUES (23, 5, '16:00:00', 'Bahubali');
INSERT INTO public.movie VALUES (24, 5, '19:00:00', 'Bahubali');
INSERT INTO public.movie VALUES (25, 5, '22:00:00', 'Bahubali');
INSERT INTO public.movie VALUES (94, 24, '16:00:00', 'Avengers');
INSERT INTO public.movie VALUES (95, 25, '10:15:00', 'Avengers');
INSERT INTO public.movie VALUES (96, 25, '13:15:00', 'Avengers');
INSERT INTO public.movie VALUES (97, 25, '16:15:00', 'Avengers');
INSERT INTO public.movie VALUES (99, 26, '01:30:00', 'Avengers');
INSERT INTO public.movie VALUES (100, 26, '16:30:00', 'Avengers');
INSERT INTO public.movie VALUES (101, 27, '10:00:00', 'Avengers');
INSERT INTO public.movie VALUES (102, 27, '13:00:00', 'Avengers');
INSERT INTO public.movie VALUES (103, 27, '16:00:00', 'Avengers');
INSERT INTO public.movie VALUES (104, 28, '10:15:00', 'Avengers');
INSERT INTO public.movie VALUES (105, 28, '13:15:00', 'Avengers');
INSERT INTO public.movie VALUES (106, 28, '16:15:00', 'Bahubali');


--
-- Data for Name: shows; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.shows VALUES (15, 5, 1);
INSERT INTO public.shows VALUES (14, 4, 2);
INSERT INTO public.shows VALUES (13, 4, 1);
INSERT INTO public.shows VALUES (12, 3, 3);
INSERT INTO public.shows VALUES (11, 3, 2);
INSERT INTO public.shows VALUES (10, 3, 1);
INSERT INTO public.shows VALUES (9, 2, 4);
INSERT INTO public.shows VALUES (8, 2, 3);
INSERT INTO public.shows VALUES (7, 2, 2);
INSERT INTO public.shows VALUES (6, 2, 1);
INSERT INTO public.shows VALUES (5, 1, 5);
INSERT INTO public.shows VALUES (4, 1, 4);
INSERT INTO public.shows VALUES (3, 1, 3);
INSERT INTO public.shows VALUES (2, 1, 2);
INSERT INTO public.shows VALUES (1, 1, 1);
INSERT INTO public.shows VALUES (16, 6, 1);
INSERT INTO public.shows VALUES (17, 6, 2);
INSERT INTO public.shows VALUES (18, 7, 1);
INSERT INTO public.shows VALUES (19, 7, 2);
INSERT INTO public.shows VALUES (20, 8, 1);
INSERT INTO public.shows VALUES (21, 8, 2);
INSERT INTO public.shows VALUES (22, 9, 1);
INSERT INTO public.shows VALUES (23, 9, 2);
INSERT INTO public.shows VALUES (24, 10, 1);
INSERT INTO public.shows VALUES (25, 10, 2);
INSERT INTO public.shows VALUES (26, 10, 3);
INSERT INTO public.shows VALUES (27, 11, 1);
INSERT INTO public.shows VALUES (28, 11, 2);
INSERT INTO public.shows VALUES (29, 11, 3);
INSERT INTO public.shows VALUES (30, 12, 1);
INSERT INTO public.shows VALUES (31, 12, 2);
INSERT INTO public.shows VALUES (32, 12, 3);
INSERT INTO public.shows VALUES (33, 13, 1);


--
-- Name: cinema_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cinema_id_seq', 15, true);


--
-- Name: movie_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.movie_id_seq', 122, true);


--
-- Name: show_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.show_id_seq', 34, false);


--
-- Name: cinema cinema_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cinema
    ADD CONSTRAINT cinema_pkey PRIMARY KEY (id);


--
-- Name: movie movie_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movie
    ADD CONSTRAINT movie_pkey PRIMARY KEY (id);


--
-- Name: movie movie_show_id_show_time_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movie
    ADD CONSTRAINT movie_show_id_show_time_key UNIQUE (show_id, show_time);


--
-- Name: shows show_cinema_id_hall_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shows
    ADD CONSTRAINT show_cinema_id_hall_id_key UNIQUE (cinema_id, hall_id);


--
-- Name: shows show_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shows
    ADD CONSTRAINT show_pkey PRIMARY KEY (id);


--
-- Name: movie movie_show_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movie
    ADD CONSTRAINT movie_show_id_fkey FOREIGN KEY (show_id) REFERENCES public.shows(id);


--
-- Name: shows show_cinema_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shows
    ADD CONSTRAINT show_cinema_id_fkey FOREIGN KEY (cinema_id) REFERENCES public.cinema(id);


--
-- PostgreSQL database dump complete
--

\unrestrict cvcWdQKGPQhIgFuDLYne7Bbdz9CY9f91Hq0owuSacUEB9QviqHipJQjMYGcZQ2u

