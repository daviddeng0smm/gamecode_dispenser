--
-- PostgreSQL database dump
--

\restrict QevWXJ1VjCqFTexJBjZ32f8hIDILihQXAaPmTdtnR7MWo9fFk9bIJkZB2JJ59JA

-- Dumped from database version 16.10 (Debian 16.10-1.pgdg13+1)
-- Dumped by pg_dump version 16.10 (Debian 16.10-1.pgdg13+1)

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
-- Name: game; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.game (
    gid integer NOT NULL,
    game_name character varying(50) NOT NULL
);


ALTER TABLE public.game OWNER TO app;

--
-- Name: game_code; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.game_code (
    code integer NOT NULL,
    gid integer NOT NULL,
    status text DEFAULT 'available'::text NOT NULL,
    CONSTRAINT game_code_status_check CHECK ((status = ANY (ARRAY['available'::text, 'redeemed'::text])))
);


ALTER TABLE public.game_code OWNER TO app;

--
-- Name: game_code_code_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.game_code_code_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.game_code_code_seq OWNER TO app;

--
-- Name: game_code_code_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.game_code_code_seq OWNED BY public.game_code.code;


--
-- Name: game_gid_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.game_gid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.game_gid_seq OWNER TO app;

--
-- Name: game_gid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.game_gid_seq OWNED BY public.game.gid;


--
-- Name: genre; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.genre (
    genre_id integer NOT NULL,
    genre_type character varying(50) NOT NULL
);


ALTER TABLE public.genre OWNER TO app;

--
-- Name: genre_genre_id_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.genre_genre_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genre_genre_id_seq OWNER TO app;

--
-- Name: genre_genre_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.genre_genre_id_seq OWNED BY public.genre.genre_id;


--
-- Name: has_genre; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.has_genre (
    gid integer NOT NULL,
    genre_id integer NOT NULL
);


ALTER TABLE public.has_genre OWNER TO app;

--
-- Name: redeem; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.redeem (
    uid integer NOT NULL,
    code integer NOT NULL,
    redeemed_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.redeem OWNER TO app;

--
-- Name: upload; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.upload (
    uid integer NOT NULL,
    code integer NOT NULL,
    uploaded_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.upload OWNER TO app;

--
-- Name: users; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.users (
    uid integer NOT NULL,
    work_email character varying(50) NOT NULL,
    first_name character varying(20) NOT NULL,
    last_name character varying(20) NOT NULL
);


ALTER TABLE public.users OWNER TO app;

--
-- Name: users_uid_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.users_uid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_uid_seq OWNER TO app;

--
-- Name: users_uid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.users_uid_seq OWNED BY public.users.uid;


--
-- Name: game gid; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.game ALTER COLUMN gid SET DEFAULT nextval('public.game_gid_seq'::regclass);


--
-- Name: game_code code; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.game_code ALTER COLUMN code SET DEFAULT nextval('public.game_code_code_seq'::regclass);


--
-- Name: genre genre_id; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.genre ALTER COLUMN genre_id SET DEFAULT nextval('public.genre_genre_id_seq'::regclass);


--
-- Name: users uid; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.users ALTER COLUMN uid SET DEFAULT nextval('public.users_uid_seq'::regclass);


--
-- Name: game_code game_code_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.game_code
    ADD CONSTRAINT game_code_pkey PRIMARY KEY (code);


--
-- Name: game game_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.game
    ADD CONSTRAINT game_pkey PRIMARY KEY (gid);


--
-- Name: genre genre_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_pkey PRIMARY KEY (genre_id);


--
-- Name: has_genre has_genre_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.has_genre
    ADD CONSTRAINT has_genre_pkey PRIMARY KEY (gid, genre_id);


--
-- Name: redeem redeem_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.redeem
    ADD CONSTRAINT redeem_pkey PRIMARY KEY (uid, code);


--
-- Name: upload upload_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.upload
    ADD CONSTRAINT upload_pkey PRIMARY KEY (uid, code);


--
-- Name: redeem uq_redeem_code; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.redeem
    ADD CONSTRAINT uq_redeem_code UNIQUE (code);


--
-- Name: upload uq_upload_code; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.upload
    ADD CONSTRAINT uq_upload_code UNIQUE (code);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (uid);


--
-- Name: users users_work_email_key; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_work_email_key UNIQUE (work_email);


--
-- Name: game_code game_code_gid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.game_code
    ADD CONSTRAINT game_code_gid_fkey FOREIGN KEY (gid) REFERENCES public.game(gid) ON DELETE CASCADE;


--
-- Name: has_genre has_genre_genre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.has_genre
    ADD CONSTRAINT has_genre_genre_id_fkey FOREIGN KEY (genre_id) REFERENCES public.genre(genre_id) ON DELETE CASCADE;


--
-- Name: has_genre has_genre_gid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.has_genre
    ADD CONSTRAINT has_genre_gid_fkey FOREIGN KEY (gid) REFERENCES public.game(gid) ON DELETE CASCADE;


--
-- Name: redeem redeem_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.redeem
    ADD CONSTRAINT redeem_code_fkey FOREIGN KEY (code) REFERENCES public.game_code(code) ON DELETE CASCADE;


--
-- Name: redeem redeem_uid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.redeem
    ADD CONSTRAINT redeem_uid_fkey FOREIGN KEY (uid) REFERENCES public.users(uid) ON DELETE CASCADE;


--
-- Name: upload upload_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.upload
    ADD CONSTRAINT upload_code_fkey FOREIGN KEY (code) REFERENCES public.game_code(code) ON DELETE CASCADE;


--
-- Name: upload upload_uid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.upload
    ADD CONSTRAINT upload_uid_fkey FOREIGN KEY (uid) REFERENCES public.users(uid) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict QevWXJ1VjCqFTexJBjZ32f8hIDILihQXAaPmTdtnR7MWo9fFk9bIJkZB2JJ59JA

