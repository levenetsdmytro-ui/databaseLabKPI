--
-- PostgreSQL database dump
--

\restrict gh9Mns7pjSqPUV3YlgYL0Z8ORqF46itL9uoLR44PDD2tklr1uepuu14SuGnflQV

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.0

-- Started on 2026-01-18 18:16:31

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
-- TOC entry 225 (class 1259 OID 16631)
-- Name: orchestration; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orchestration (
    composition_id integer NOT NULL,
    instrument_id integer NOT NULL,
    quantity integer DEFAULT 1,
    CONSTRAINT orchestration_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE public.orchestration OWNER TO postgres;

--
-- TOC entry 4918 (class 0 OID 16631)
-- Dependencies: 225
-- Data for Name: orchestration; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orchestration (composition_id, instrument_id, quantity) FROM stdin;
1	2	1
2	2	1
3	1	20
3	3	4
\.


--
-- TOC entry 4768 (class 2606 OID 16639)
-- Name: orchestration orchestration_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orchestration
    ADD CONSTRAINT orchestration_pkey PRIMARY KEY (composition_id, instrument_id);


--
-- TOC entry 4769 (class 2606 OID 16640)
-- Name: orchestration orchestration_composition_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orchestration
    ADD CONSTRAINT orchestration_composition_id_fkey FOREIGN KEY (composition_id) REFERENCES public.compositions(id_composition) ON DELETE CASCADE;


--
-- TOC entry 4770 (class 2606 OID 16645)
-- Name: orchestration orchestration_instrument_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orchestration
    ADD CONSTRAINT orchestration_instrument_id_fkey FOREIGN KEY (instrument_id) REFERENCES public.instruments(id_instrument) ON DELETE CASCADE;


-- Completed on 2026-01-18 18:16:31

--
-- PostgreSQL database dump complete
--

\unrestrict gh9Mns7pjSqPUV3YlgYL0Z8ORqF46itL9uoLR44PDD2tklr1uepuu14SuGnflQV

