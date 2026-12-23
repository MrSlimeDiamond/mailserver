--
-- PostgreSQL database dump
--

\restrict NjcDcIUqRG81FvlPA0wpojN0PFUliWjvXyyiyY9RbPr6oBJ4wIGICY7Budrnszb

-- Dumped from database version 18.7 (Debian 18.7-1)
-- Dumped by pg_dump version 18.7 (Debian 18.7-1)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: messages; Type: TABLE; Schema: public; Owner: mailserver
--

CREATE TABLE public.messages (
    id bigint NOT NULL,
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    from_id bigint NOT NULL,
    to_id bigint NOT NULL,
    content text NOT NULL,
    read boolean DEFAULT false NOT NULL
);


ALTER TABLE public.messages OWNER TO mailserver;

--
-- Name: messages_from_id_seq; Type: SEQUENCE; Schema: public; Owner: mailserver
--

CREATE SEQUENCE public.messages_from_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.messages_from_id_seq OWNER TO mailserver;

--
-- Name: messages_from_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mailserver
--

ALTER SEQUENCE public.messages_from_id_seq OWNED BY public.messages.from_id;


--
-- Name: messages_id_seq; Type: SEQUENCE; Schema: public; Owner: mailserver
--

CREATE SEQUENCE public.messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.messages_id_seq OWNER TO mailserver;

--
-- Name: messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mailserver
--

ALTER SEQUENCE public.messages_id_seq OWNED BY public.messages.id;


--
-- Name: messages_to_id_seq; Type: SEQUENCE; Schema: public; Owner: mailserver
--

CREATE SEQUENCE public.messages_to_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.messages_to_id_seq OWNER TO mailserver;

--
-- Name: messages_to_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mailserver
--

ALTER SEQUENCE public.messages_to_id_seq OWNED BY public.messages.to_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: mailserver
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.users OWNER TO mailserver;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: mailserver
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO mailserver;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mailserver
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: messages id; Type: DEFAULT; Schema: public; Owner: mailserver
--

ALTER TABLE ONLY public.messages ALTER COLUMN id SET DEFAULT nextval('public.messages_id_seq'::regclass);


--
-- Name: messages from_id; Type: DEFAULT; Schema: public; Owner: mailserver
--

ALTER TABLE ONLY public.messages ALTER COLUMN from_id SET DEFAULT nextval('public.messages_from_id_seq'::regclass);


--
-- Name: messages to_id; Type: DEFAULT; Schema: public; Owner: mailserver
--

ALTER TABLE ONLY public.messages ALTER COLUMN to_id SET DEFAULT nextval('public.messages_to_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: mailserver
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: messages messages_pk; Type: CONSTRAINT; Schema: public; Owner: mailserver
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pk PRIMARY KEY (id);


--
-- Name: users users_name_key; Type: CONSTRAINT; Schema: public; Owner: mailserver
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_name_key UNIQUE (name);


--
-- Name: users users_pk; Type: CONSTRAINT; Schema: public; Owner: mailserver
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pk PRIMARY KEY (id);


--
-- Name: messages messages_users_fk_from; Type: FK CONSTRAINT; Schema: public; Owner: mailserver
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_users_fk_from FOREIGN KEY (from_id) REFERENCES public.users(id);


--
-- Name: messages messages_users_fk_to; Type: FK CONSTRAINT; Schema: public; Owner: mailserver
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_users_fk_to FOREIGN KEY (to_id) REFERENCES public.users(id);


--
-- PostgreSQL database dump complete
--

\unrestrict NjcDcIUqRG81FvlPA0wpojN0PFUliWjvXyyiyY9RbPr6oBJ4wIGICY7Budrnszb

