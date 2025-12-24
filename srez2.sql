--
-- PostgreSQL database dump
--

\restrict muF53ohwQAYKPCpipjXg2fk5f2q0qMypZdWQ79lhhfE9UpYuwgv7AOZFRIXtJkn

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2025-10-30 13:22:20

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
-- TOC entry 220 (class 1259 OID 18897)
-- Name: Category_invent; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Category_invent" (
    category_id integer NOT NULL,
    name text
);


ALTER TABLE public."Category_invent" OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 18896)
-- Name: Category_invent_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Category_invent_category_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Category_invent_category_id_seq" OWNER TO postgres;

--
-- TOC entry 4945 (class 0 OID 0)
-- Dependencies: 219
-- Name: Category_invent_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Category_invent_category_id_seq" OWNED BY public."Category_invent".category_id;


--
-- TOC entry 222 (class 1259 OID 18907)
-- Name: Sostoyani; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Sostoyani" (
    id_sost integer NOT NULL,
    name text
);


ALTER TABLE public."Sostoyani" OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 18906)
-- Name: Sostoyani_id_sost_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Sostoyani_id_sost_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Sostoyani_id_sost_seq" OWNER TO postgres;

--
-- TOC entry 4946 (class 0 OID 0)
-- Dependencies: 221
-- Name: Sostoyani_id_sost_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Sostoyani_id_sost_seq" OWNED BY public."Sostoyani".id_sost;


--
-- TOC entry 224 (class 1259 OID 18917)
-- Name: Status; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Status" (
    status_id integer NOT NULL,
    name text
);


ALTER TABLE public."Status" OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 18916)
-- Name: Status_status_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Status_status_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Status_status_id_seq" OWNER TO postgres;

--
-- TOC entry 4947 (class 0 OID 0)
-- Dependencies: 223
-- Name: Status_status_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Status_status_id_seq" OWNED BY public."Status".status_id;


--
-- TOC entry 226 (class 1259 OID 18937)
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    inventory_id integer NOT NULL,
    name text,
    category_id integer,
    sostoyani_id integer,
    cost numeric,
    pages text,
    description text,
    status_id integer
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 18936)
-- Name: inventory_inventory_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inventory_inventory_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inventory_inventory_id_seq OWNER TO postgres;

--
-- TOC entry 4948 (class 0 OID 0)
-- Dependencies: 225
-- Name: inventory_inventory_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inventory_inventory_id_seq OWNED BY public.inventory.inventory_id;


--
-- TOC entry 4770 (class 2604 OID 18900)
-- Name: Category_invent category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Category_invent" ALTER COLUMN category_id SET DEFAULT nextval('public."Category_invent_category_id_seq"'::regclass);


--
-- TOC entry 4771 (class 2604 OID 18910)
-- Name: Sostoyani id_sost; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Sostoyani" ALTER COLUMN id_sost SET DEFAULT nextval('public."Sostoyani_id_sost_seq"'::regclass);


--
-- TOC entry 4772 (class 2604 OID 18920)
-- Name: Status status_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Status" ALTER COLUMN status_id SET DEFAULT nextval('public."Status_status_id_seq"'::regclass);


--
-- TOC entry 4773 (class 2604 OID 18940)
-- Name: inventory inventory_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory ALTER COLUMN inventory_id SET DEFAULT nextval('public.inventory_inventory_id_seq'::regclass);


--
-- TOC entry 4933 (class 0 OID 18897)
-- Dependencies: 220
-- Data for Name: Category_invent; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Category_invent" (category_id, name) FROM stdin;
1	Велосипеды
2	Зимние виды спорта
3	Водный спорт
\.


--
-- TOC entry 4935 (class 0 OID 18907)
-- Dependencies: 222
-- Data for Name: Sostoyani; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Sostoyani" (id_sost, name) FROM stdin;
1	Б/у
2	новый
\.


--
-- TOC entry 4937 (class 0 OID 18917)
-- Dependencies: 224
-- Data for Name: Status; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Status" (status_id, name) FROM stdin;
1	Доступен
2	В аренде
3	На ремонте
\.


--
-- TOC entry 4939 (class 0 OID 18937)
-- Dependencies: 226
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory (inventory_id, name, category_id, sostoyani_id, cost, pages, description, status_id) FROM stdin;
1	Лыжи	1	1	3000	\N	крутые лыжи	1
2	сноуборд	2	2	4000	\N	крутой сноуборд	2
3	коньки	2	1	5000	\N	крутые коньки	1
4	башмаки для лыж	3	2	300	\N	крутые башмаки	2
5	gfd12312	1	2	231444	\N	\N	1
6	f	1	2	12	\N	\N	1
\.


--
-- TOC entry 4949 (class 0 OID 0)
-- Dependencies: 219
-- Name: Category_invent_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Category_invent_category_id_seq"', 3, true);


--
-- TOC entry 4950 (class 0 OID 0)
-- Dependencies: 221
-- Name: Sostoyani_id_sost_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Sostoyani_id_sost_seq"', 2, true);


--
-- TOC entry 4951 (class 0 OID 0)
-- Dependencies: 223
-- Name: Status_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Status_status_id_seq"', 3, true);


--
-- TOC entry 4952 (class 0 OID 0)
-- Dependencies: 225
-- Name: inventory_inventory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inventory_inventory_id_seq', 7, true);


--
-- TOC entry 4775 (class 2606 OID 18905)
-- Name: Category_invent Category_invent_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Category_invent"
    ADD CONSTRAINT "Category_invent_pkey" PRIMARY KEY (category_id);


--
-- TOC entry 4777 (class 2606 OID 18915)
-- Name: Sostoyani Sostoyani_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Sostoyani"
    ADD CONSTRAINT "Sostoyani_pkey" PRIMARY KEY (id_sost);


--
-- TOC entry 4779 (class 2606 OID 18925)
-- Name: Status Status_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Status"
    ADD CONSTRAINT "Status_pkey" PRIMARY KEY (status_id);


--
-- TOC entry 4781 (class 2606 OID 18945)
-- Name: inventory inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_pkey PRIMARY KEY (inventory_id);


--
-- TOC entry 4782 (class 2606 OID 18956)
-- Name: inventory eee; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT eee FOREIGN KEY (status_id) REFERENCES public."Status"(status_id);


--
-- TOC entry 4783 (class 2606 OID 18946)
-- Name: inventory qqq; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT qqq FOREIGN KEY (category_id) REFERENCES public."Category_invent"(category_id);


--
-- TOC entry 4784 (class 2606 OID 18951)
-- Name: inventory www; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT www FOREIGN KEY (sostoyani_id) REFERENCES public."Sostoyani"(id_sost);


-- Completed on 2025-10-30 13:22:20

--
-- PostgreSQL database dump complete
--

\unrestrict muF53ohwQAYKPCpipjXg2fk5f2q0qMypZdWQ79lhhfE9UpYuwgv7AOZFRIXtJkn

