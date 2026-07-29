--
-- PostgreSQL database dump
--

\restrict IIJqaQ2Dmw3wp1IxjAbcAN7KJgZGLv75lIBs9FgopCW9mcYImVLj3uWb6GcIXDr

-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.10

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
-- Name: audit_finding; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.audit_finding (
    finding_id integer NOT NULL,
    audit_id integer NOT NULL,
    tax_type_id integer NOT NULL,
    finding_amount numeric(18,2) NOT NULL,
    finding_date date NOT NULL,
    CONSTRAINT chk_finding_amount CHECK ((finding_amount >= (0)::numeric))
);


ALTER TABLE public.audit_finding OWNER TO postgres;

--
-- Name: audit_finding_finding_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.audit_finding_finding_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.audit_finding_finding_id_seq OWNER TO postgres;

--
-- Name: audit_finding_finding_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.audit_finding_finding_id_seq OWNED BY public.audit_finding.finding_id;


--
-- Name: bank; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bank (
    bank_id integer NOT NULL,
    bank_name character varying(100) NOT NULL,
    bank_code character varying(20) NOT NULL,
    branch_name character varying(100) NOT NULL,
    registration_date date NOT NULL
);


ALTER TABLE public.bank OWNER TO postgres;

--
-- Name: bank_bank_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bank_bank_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bank_bank_id_seq OWNER TO postgres;

--
-- Name: bank_bank_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bank_bank_id_seq OWNED BY public.bank.bank_id;


--
-- Name: business; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.business (
    business_id integer NOT NULL,
    taxpayer_id integer NOT NULL,
    business_name character varying(150) NOT NULL,
    business_sector character varying(80) NOT NULL,
    opening_date date NOT NULL
);


ALTER TABLE public.business OWNER TO postgres;

--
-- Name: business_business_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.business_business_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.business_business_id_seq OWNER TO postgres;

--
-- Name: business_business_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.business_business_id_seq OWNED BY public.business.business_id;


--
-- Name: enforcement_case; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enforcement_case (
    enforcement_id integer NOT NULL,
    taxpayer_id integer NOT NULL,
    officer_id integer NOT NULL,
    case_open_date date NOT NULL,
    outstanding_amount numeric(18,2) NOT NULL,
    CONSTRAINT chk_outstanding_amount CHECK ((outstanding_amount >= (0)::numeric))
);


ALTER TABLE public.enforcement_case OWNER TO postgres;

--
-- Name: enforcement_case_enforcement_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enforcement_case_enforcement_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enforcement_case_enforcement_id_seq OWNER TO postgres;

--
-- Name: enforcement_case_enforcement_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enforcement_case_enforcement_id_seq OWNED BY public.enforcement_case.enforcement_id;


--
-- Name: penalty; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.penalty (
    penalty_id integer NOT NULL,
    assessment_id integer NOT NULL,
    penalty_type character varying(50) NOT NULL,
    penalty_amount numeric(18,2) NOT NULL,
    penalty_date date NOT NULL,
    CONSTRAINT chk_penalty_amount CHECK ((penalty_amount >= (0)::numeric)),
    CONSTRAINT chk_penalty_type CHECK (((penalty_type)::text = ANY ((ARRAY['Late Filing'::character varying, 'Late Payment'::character varying, 'Understatement'::character varying, 'Non-Compliance'::character varying, 'Fraud'::character varying, 'Interest'::character varying])::text[])))
);


ALTER TABLE public.penalty OWNER TO postgres;

--
-- Name: penalty_penalty_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.penalty_penalty_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.penalty_penalty_id_seq OWNER TO postgres;

--
-- Name: penalty_penalty_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.penalty_penalty_id_seq OWNED BY public.penalty.penalty_id;


--
-- Name: property; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.property (
    property_id integer NOT NULL,
    taxpayer_id integer NOT NULL,
    property_location character varying(150) NOT NULL,
    property_value numeric(18,2) NOT NULL,
    registration_date date NOT NULL,
    CONSTRAINT chk_property_value CHECK ((property_value > (0)::numeric))
);


ALTER TABLE public.property OWNER TO postgres;

--
-- Name: property_property_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.property_property_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.property_property_id_seq OWNER TO postgres;

--
-- Name: property_property_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.property_property_id_seq OWNED BY public.property.property_id;


--
-- Name: revenue_target; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.revenue_target (
    target_id integer NOT NULL,
    tax_centre_id integer NOT NULL,
    tax_type_id integer NOT NULL,
    target_year smallint NOT NULL,
    target_amount numeric(18,2) NOT NULL,
    CONSTRAINT chk_target_amount CHECK ((target_amount > (0)::numeric)),
    CONSTRAINT chk_target_year CHECK (((target_year >= 2015) AND (target_year <= 2035)))
);


ALTER TABLE public.revenue_target OWNER TO postgres;

--
-- Name: revenue_target_target_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.revenue_target_target_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.revenue_target_target_id_seq OWNER TO postgres;

--
-- Name: revenue_target_target_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.revenue_target_target_id_seq OWNED BY public.revenue_target.target_id;


--
-- Name: tax_assessment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_assessment (
    assessment_id integer NOT NULL,
    declaration_id integer NOT NULL,
    officer_id integer NOT NULL,
    assessment_date date NOT NULL,
    assessed_amount numeric(18,2) NOT NULL,
    CONSTRAINT chk_assessed_amount CHECK ((assessed_amount >= (0)::numeric))
);


ALTER TABLE public.tax_assessment OWNER TO postgres;

--
-- Name: tax_assessment_assessment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_assessment_assessment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_assessment_assessment_id_seq OWNER TO postgres;

--
-- Name: tax_assessment_assessment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_assessment_assessment_id_seq OWNED BY public.tax_assessment.assessment_id;


--
-- Name: tax_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_audit (
    audit_id integer NOT NULL,
    taxpayer_id integer NOT NULL,
    officer_id integer NOT NULL,
    audit_start_date date NOT NULL,
    audit_status character varying(30) DEFAULT 'Open'::character varying NOT NULL,
    CONSTRAINT chk_audit_status CHECK (((audit_status)::text = ANY ((ARRAY['Open'::character varying, 'In Progress'::character varying, 'Completed'::character varying, 'Closed'::character varying])::text[])))
);


ALTER TABLE public.tax_audit OWNER TO postgres;

--
-- Name: tax_audit_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_audit_audit_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_audit_audit_id_seq OWNER TO postgres;

--
-- Name: tax_audit_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_audit_audit_id_seq OWNED BY public.tax_audit.audit_id;


--
-- Name: tax_centre; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_centre (
    tax_centre_id integer NOT NULL,
    centre_name character varying(100) NOT NULL,
    district_name character varying(80) NOT NULL,
    centre_manager character varying(100) NOT NULL,
    opening_date date NOT NULL
);


ALTER TABLE public.tax_centre OWNER TO postgres;

--
-- Name: tax_centre_tax_centre_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_centre_tax_centre_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_centre_tax_centre_id_seq OWNER TO postgres;

--
-- Name: tax_centre_tax_centre_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_centre_tax_centre_id_seq OWNED BY public.tax_centre.tax_centre_id;


--
-- Name: tax_declaration; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_declaration (
    declaration_id integer NOT NULL,
    registration_id integer NOT NULL,
    tax_period_id integer NOT NULL,
    declaration_date date NOT NULL,
    declared_amount numeric(18,2) DEFAULT 0.00 NOT NULL,
    CONSTRAINT chk_declared_amount CHECK ((declared_amount >= (0)::numeric))
);


ALTER TABLE public.tax_declaration OWNER TO postgres;

--
-- Name: tax_declaration_declaration_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_declaration_declaration_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_declaration_declaration_id_seq OWNER TO postgres;

--
-- Name: tax_declaration_declaration_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_declaration_declaration_id_seq OWNED BY public.tax_declaration.declaration_id;


--
-- Name: tax_objection; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_objection (
    objection_id integer NOT NULL,
    assessment_id integer NOT NULL,
    taxpayer_id integer NOT NULL,
    objection_date date NOT NULL,
    objection_status character varying(30) DEFAULT 'Submitted'::character varying NOT NULL,
    CONSTRAINT chk_objection_status CHECK (((objection_status)::text = ANY ((ARRAY['Submitted'::character varying, 'Under Review'::character varying, 'Upheld'::character varying, 'Rejected'::character varying, 'Withdrawn'::character varying])::text[])))
);


ALTER TABLE public.tax_objection OWNER TO postgres;

--
-- Name: tax_objection_objection_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_objection_objection_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_objection_objection_id_seq OWNER TO postgres;

--
-- Name: tax_objection_objection_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_objection_objection_id_seq OWNED BY public.tax_objection.objection_id;


--
-- Name: tax_officer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_officer (
    officer_id integer NOT NULL,
    tax_centre_id integer NOT NULL,
    officer_name character varying(100) NOT NULL,
    officer_position character varying(80) NOT NULL,
    employment_date date NOT NULL
);


ALTER TABLE public.tax_officer OWNER TO postgres;

--
-- Name: tax_officer_officer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_officer_officer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_officer_officer_id_seq OWNER TO postgres;

--
-- Name: tax_officer_officer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_officer_officer_id_seq OWNED BY public.tax_officer.officer_id;


--
-- Name: tax_payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_payment (
    payment_id integer NOT NULL,
    assessment_id integer NOT NULL,
    bank_id integer NOT NULL,
    payment_date date NOT NULL,
    payment_amount numeric(18,2) NOT NULL,
    CONSTRAINT chk_payment_amount CHECK ((payment_amount > (0)::numeric))
);


ALTER TABLE public.tax_payment OWNER TO postgres;

--
-- Name: tax_payment_payment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_payment_payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_payment_payment_id_seq OWNER TO postgres;

--
-- Name: tax_payment_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_payment_payment_id_seq OWNED BY public.tax_payment.payment_id;


--
-- Name: tax_period; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_period (
    tax_period_id integer NOT NULL,
    tax_type_id integer NOT NULL,
    period_start_date date NOT NULL,
    period_end_date date NOT NULL,
    filing_due_date date NOT NULL,
    CONSTRAINT chk_period_dates CHECK (((period_end_date >= period_start_date) AND (filing_due_date >= period_end_date)))
);


ALTER TABLE public.tax_period OWNER TO postgres;

--
-- Name: tax_period_tax_period_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_period_tax_period_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_period_tax_period_id_seq OWNER TO postgres;

--
-- Name: tax_period_tax_period_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_period_tax_period_id_seq OWNED BY public.tax_period.tax_period_id;


--
-- Name: tax_refund; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_refund (
    refund_id integer NOT NULL,
    taxpayer_id integer NOT NULL,
    payment_id integer NOT NULL,
    refund_amount numeric(18,2) NOT NULL,
    refund_date date NOT NULL,
    CONSTRAINT chk_refund_amount CHECK ((refund_amount > (0)::numeric))
);


ALTER TABLE public.tax_refund OWNER TO postgres;

--
-- Name: tax_refund_refund_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_refund_refund_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_refund_refund_id_seq OWNER TO postgres;

--
-- Name: tax_refund_refund_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_refund_refund_id_seq OWNED BY public.tax_refund.refund_id;


--
-- Name: tax_registration; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_registration (
    registration_id integer NOT NULL,
    taxpayer_id integer NOT NULL,
    tax_type_id integer NOT NULL,
    tax_centre_id integer NOT NULL,
    registration_date date NOT NULL
);


ALTER TABLE public.tax_registration OWNER TO postgres;

--
-- Name: tax_registration_registration_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_registration_registration_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_registration_registration_id_seq OWNER TO postgres;

--
-- Name: tax_registration_registration_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_registration_registration_id_seq OWNED BY public.tax_registration.registration_id;


--
-- Name: tax_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tax_type (
    tax_type_id integer NOT NULL,
    tax_type_name character varying(80) NOT NULL,
    tax_rate numeric(7,4) NOT NULL,
    filing_frequency character varying(20) NOT NULL,
    effective_date date NOT NULL,
    CONSTRAINT chk_filing_frequency CHECK (((filing_frequency)::text = ANY ((ARRAY['Monthly'::character varying, 'Quarterly'::character varying, 'Annually'::character varying])::text[]))),
    CONSTRAINT chk_tax_rate CHECK (((tax_rate >= (0)::numeric) AND (tax_rate <= (100)::numeric)))
);


ALTER TABLE public.tax_type OWNER TO postgres;

--
-- Name: tax_type_tax_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tax_type_tax_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tax_type_tax_type_id_seq OWNER TO postgres;

--
-- Name: tax_type_tax_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tax_type_tax_type_id_seq OWNED BY public.tax_type.tax_type_id;


--
-- Name: taxpayer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.taxpayer (
    taxpayer_id integer NOT NULL,
    taxpayer_tin character varying(20) NOT NULL,
    taxpayer_name character varying(150) NOT NULL,
    taxpayer_type character varying(20) NOT NULL,
    registration_date date NOT NULL,
    CONSTRAINT chk_taxpayer_type CHECK (((taxpayer_type)::text = ANY ((ARRAY['Individual'::character varying, 'Company'::character varying])::text[])))
);


ALTER TABLE public.taxpayer OWNER TO postgres;

--
-- Name: taxpayer_taxpayer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.taxpayer_taxpayer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.taxpayer_taxpayer_id_seq OWNER TO postgres;

--
-- Name: taxpayer_taxpayer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.taxpayer_taxpayer_id_seq OWNED BY public.taxpayer.taxpayer_id;


--
-- Name: vehicle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vehicle (
    vehicle_id integer NOT NULL,
    taxpayer_id integer NOT NULL,
    plate_number character varying(20) NOT NULL,
    vehicle_value numeric(18,2) NOT NULL,
    registration_date date NOT NULL,
    CONSTRAINT chk_vehicle_value CHECK ((vehicle_value > (0)::numeric))
);


ALTER TABLE public.vehicle OWNER TO postgres;

--
-- Name: vehicle_vehicle_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vehicle_vehicle_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vehicle_vehicle_id_seq OWNER TO postgres;

--
-- Name: vehicle_vehicle_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vehicle_vehicle_id_seq OWNED BY public.vehicle.vehicle_id;


--
-- Name: audit_finding finding_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_finding ALTER COLUMN finding_id SET DEFAULT nextval('public.audit_finding_finding_id_seq'::regclass);


--
-- Name: bank bank_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank ALTER COLUMN bank_id SET DEFAULT nextval('public.bank_bank_id_seq'::regclass);


--
-- Name: business business_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.business ALTER COLUMN business_id SET DEFAULT nextval('public.business_business_id_seq'::regclass);


--
-- Name: enforcement_case enforcement_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enforcement_case ALTER COLUMN enforcement_id SET DEFAULT nextval('public.enforcement_case_enforcement_id_seq'::regclass);


--
-- Name: penalty penalty_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penalty ALTER COLUMN penalty_id SET DEFAULT nextval('public.penalty_penalty_id_seq'::regclass);


--
-- Name: property property_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.property ALTER COLUMN property_id SET DEFAULT nextval('public.property_property_id_seq'::regclass);


--
-- Name: revenue_target target_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revenue_target ALTER COLUMN target_id SET DEFAULT nextval('public.revenue_target_target_id_seq'::regclass);


--
-- Name: tax_assessment assessment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_assessment ALTER COLUMN assessment_id SET DEFAULT nextval('public.tax_assessment_assessment_id_seq'::regclass);


--
-- Name: tax_audit audit_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_audit ALTER COLUMN audit_id SET DEFAULT nextval('public.tax_audit_audit_id_seq'::regclass);


--
-- Name: tax_centre tax_centre_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_centre ALTER COLUMN tax_centre_id SET DEFAULT nextval('public.tax_centre_tax_centre_id_seq'::regclass);


--
-- Name: tax_declaration declaration_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_declaration ALTER COLUMN declaration_id SET DEFAULT nextval('public.tax_declaration_declaration_id_seq'::regclass);


--
-- Name: tax_objection objection_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_objection ALTER COLUMN objection_id SET DEFAULT nextval('public.tax_objection_objection_id_seq'::regclass);


--
-- Name: tax_officer officer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_officer ALTER COLUMN officer_id SET DEFAULT nextval('public.tax_officer_officer_id_seq'::regclass);


--
-- Name: tax_payment payment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_payment ALTER COLUMN payment_id SET DEFAULT nextval('public.tax_payment_payment_id_seq'::regclass);


--
-- Name: tax_period tax_period_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_period ALTER COLUMN tax_period_id SET DEFAULT nextval('public.tax_period_tax_period_id_seq'::regclass);


--
-- Name: tax_refund refund_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_refund ALTER COLUMN refund_id SET DEFAULT nextval('public.tax_refund_refund_id_seq'::regclass);


--
-- Name: tax_registration registration_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_registration ALTER COLUMN registration_id SET DEFAULT nextval('public.tax_registration_registration_id_seq'::regclass);


--
-- Name: tax_type tax_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_type ALTER COLUMN tax_type_id SET DEFAULT nextval('public.tax_type_tax_type_id_seq'::regclass);


--
-- Name: taxpayer taxpayer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.taxpayer ALTER COLUMN taxpayer_id SET DEFAULT nextval('public.taxpayer_taxpayer_id_seq'::regclass);


--
-- Name: vehicle vehicle_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle ALTER COLUMN vehicle_id SET DEFAULT nextval('public.vehicle_vehicle_id_seq'::regclass);


--
-- Data for Name: audit_finding; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.audit_finding (finding_id, audit_id, tax_type_id, finding_amount, finding_date) FROM stdin;
1	1	5	2345000.00	2019-01-24
2	2	10	2390000.00	2019-02-06
3	3	15	2435000.00	2019-02-19
4	4	20	2480000.00	2019-03-04
5	5	25	2525000.00	2019-03-17
6	6	30	2570000.00	2019-03-30
7	7	35	2615000.00	2019-04-12
8	8	40	2660000.00	2019-04-25
9	9	45	2705000.00	2019-05-08
10	10	50	2750000.00	2019-05-21
11	11	55	2795000.00	2019-06-03
12	12	60	2840000.00	2019-06-16
13	13	65	2885000.00	2019-06-29
14	14	70	2930000.00	2019-07-12
15	15	75	2975000.00	2019-07-25
16	16	80	3020000.00	2019-08-07
17	17	85	3065000.00	2019-08-20
18	18	90	3110000.00	2019-09-02
19	19	95	3155000.00	2019-09-15
20	20	100	3200000.00	2019-09-08
21	21	5	3245000.00	2019-09-21
22	22	10	3290000.00	2019-10-04
23	23	15	3335000.00	2019-10-17
24	24	20	3380000.00	2019-10-30
25	25	25	3425000.00	2019-11-12
26	26	30	3470000.00	2019-11-25
27	27	35	3515000.00	2019-12-08
28	28	40	3560000.00	2019-12-21
29	29	45	3605000.00	2020-01-03
30	30	50	3650000.00	2020-01-16
31	31	55	3695000.00	2020-01-29
32	32	60	3740000.00	2020-02-11
33	33	65	3785000.00	2020-02-24
34	34	70	3830000.00	2020-03-08
35	35	75	3875000.00	2020-03-21
36	36	80	3920000.00	2020-04-03
37	37	85	3965000.00	2020-04-16
38	38	90	4010000.00	2020-04-29
39	39	95	4055000.00	2020-05-12
40	40	100	4100000.00	2020-05-05
41	41	5	2145000.00	2020-05-18
42	42	10	2190000.00	2020-05-31
43	43	15	2235000.00	2020-06-13
44	44	20	2280000.00	2020-06-26
45	45	25	2325000.00	2020-07-09
46	46	30	2370000.00	2020-07-22
47	47	35	2415000.00	2020-08-04
48	48	40	2460000.00	2020-08-17
49	49	45	2505000.00	2020-08-30
50	50	50	2550000.00	2020-09-12
51	51	55	2595000.00	2020-09-25
52	52	60	2640000.00	2020-10-08
53	53	65	2685000.00	2020-10-21
54	54	70	2730000.00	2020-11-03
55	55	75	2775000.00	2020-11-16
56	56	80	2820000.00	2020-11-29
57	57	85	2865000.00	2020-12-12
58	58	90	2910000.00	2020-12-25
59	59	95	2955000.00	2021-01-07
60	60	100	3000000.00	2020-12-31
61	61	5	3045000.00	2021-01-13
62	62	10	3090000.00	2021-01-26
63	63	15	3135000.00	2021-02-08
64	64	20	3180000.00	2021-02-21
65	65	25	3225000.00	2021-03-06
66	66	30	3270000.00	2021-03-19
67	67	35	3315000.00	2021-04-01
68	68	40	3360000.00	2021-04-14
69	69	45	3405000.00	2021-04-27
70	70	50	3450000.00	2021-05-10
71	71	55	3495000.00	2021-05-23
72	72	60	3540000.00	2021-06-05
73	73	65	3585000.00	2021-06-18
74	74	70	3630000.00	2021-07-01
75	75	75	3675000.00	2021-07-14
76	76	80	3720000.00	2021-07-27
77	77	85	3765000.00	2021-08-09
78	78	90	3810000.00	2021-08-22
79	79	95	3855000.00	2021-09-04
80	80	100	3900000.00	2021-08-28
81	81	5	3945000.00	2021-09-10
82	82	10	3990000.00	2021-09-23
83	83	15	4035000.00	2021-10-06
84	84	20	4080000.00	2021-10-19
85	85	25	4125000.00	2021-11-01
86	86	30	4170000.00	2021-11-14
87	87	35	4215000.00	2021-11-27
88	88	40	4260000.00	2021-12-10
89	89	45	4305000.00	2021-12-23
90	90	50	4350000.00	2022-01-05
91	91	55	4395000.00	2022-01-18
92	92	60	4440000.00	2022-01-31
93	93	65	4485000.00	2022-02-13
94	94	70	4530000.00	2022-02-26
95	95	75	4575000.00	2022-03-11
96	96	80	4620000.00	2022-03-24
97	97	85	4665000.00	2022-04-06
98	98	90	4710000.00	2022-04-19
99	99	95	4755000.00	2022-05-02
100	100	100	4800000.00	2022-04-25
\.


--
-- Data for Name: bank; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bank (bank_id, bank_name, bank_code, branch_name, registration_date) FROM stdin;
1	Bank of Kigali	BNK0001	Kigali Main Branch 1	2010-03-22
2	Equity Bank Rwanda	BNK0002	Remera Branch 2	2010-04-12
3	I&M Bank Rwanda	BNK0003	Nyabugogo Branch 3	2010-05-03
4	BPR Bank Rwanda	BNK0004	Gisozi Branch 4	2010-05-24
5	Access Bank Rwanda	BNK0005	Kimironko Branch 5	2010-06-14
6	Ecobank Rwanda	BNK0006	Muhima Branch 6	2010-07-05
7	GT Bank Rwanda	BNK0007	Huye Branch 7	2010-07-26
8	NCBA Rwanda	BNK0008	Musanze Branch 8	2010-08-16
9	Zigama CSS	BNK0009	Rubavu Branch 9	2010-09-06
10	Urwego Bank	BNK0010	Rusizi Branch 10	2010-09-27
11	Development Bank of Rwanda	BNK0011	Nyagatare Branch 11	2010-10-18
12	KCB Bank Rwanda	BNK0012	Rwamagana Branch 12	2010-11-08
13	Bank of Kigali	BNK0013	Muhanga Branch 13	2010-11-29
14	Equity Bank Rwanda	BNK0014	Karongi Branch 14	2010-12-20
15	I&M Bank Rwanda	BNK0015	Kayonza Branch 15	2011-01-10
16	BPR Bank Rwanda	BNK0016	Kigali Main Branch 16	2011-01-31
17	Access Bank Rwanda	BNK0017	Remera Branch 17	2011-02-21
18	Ecobank Rwanda	BNK0018	Nyabugogo Branch 18	2011-03-14
19	GT Bank Rwanda	BNK0019	Gisozi Branch 19	2011-04-04
20	NCBA Rwanda	BNK0020	Kimironko Branch 20	2011-04-25
21	Zigama CSS	BNK0021	Muhima Branch 21	2011-05-16
22	Urwego Bank	BNK0022	Huye Branch 22	2011-06-06
23	Development Bank of Rwanda	BNK0023	Musanze Branch 23	2011-06-27
24	KCB Bank Rwanda	BNK0024	Rubavu Branch 24	2011-07-18
25	Bank of Kigali	BNK0025	Rusizi Branch 25	2011-08-08
26	Equity Bank Rwanda	BNK0026	Nyagatare Branch 26	2011-08-29
27	I&M Bank Rwanda	BNK0027	Rwamagana Branch 27	2011-09-19
28	BPR Bank Rwanda	BNK0028	Muhanga Branch 28	2011-10-10
29	Access Bank Rwanda	BNK0029	Karongi Branch 29	2011-10-31
30	Ecobank Rwanda	BNK0030	Kayonza Branch 30	2011-11-21
31	GT Bank Rwanda	BNK0031	Kigali Main Branch 31	2011-12-12
32	NCBA Rwanda	BNK0032	Remera Branch 32	2012-01-02
33	Zigama CSS	BNK0033	Nyabugogo Branch 33	2012-01-23
34	Urwego Bank	BNK0034	Gisozi Branch 34	2012-02-13
35	Development Bank of Rwanda	BNK0035	Kimironko Branch 35	2012-03-05
36	KCB Bank Rwanda	BNK0036	Muhima Branch 36	2012-03-26
37	Bank of Kigali	BNK0037	Huye Branch 37	2012-04-16
38	Equity Bank Rwanda	BNK0038	Musanze Branch 38	2012-05-07
39	I&M Bank Rwanda	BNK0039	Rubavu Branch 39	2012-05-28
40	BPR Bank Rwanda	BNK0040	Rusizi Branch 40	2012-06-18
41	Access Bank Rwanda	BNK0041	Nyagatare Branch 41	2012-07-09
42	Ecobank Rwanda	BNK0042	Rwamagana Branch 42	2012-07-30
43	GT Bank Rwanda	BNK0043	Muhanga Branch 43	2012-08-20
44	NCBA Rwanda	BNK0044	Karongi Branch 44	2012-09-10
45	Zigama CSS	BNK0045	Kayonza Branch 45	2012-10-01
46	Urwego Bank	BNK0046	Kigali Main Branch 46	2012-10-22
47	Development Bank of Rwanda	BNK0047	Remera Branch 47	2012-11-12
48	KCB Bank Rwanda	BNK0048	Nyabugogo Branch 48	2012-12-03
49	Bank of Kigali	BNK0049	Gisozi Branch 49	2012-12-24
50	Equity Bank Rwanda	BNK0050	Kimironko Branch 50	2013-01-14
51	I&M Bank Rwanda	BNK0051	Muhima Branch 51	2013-02-04
52	BPR Bank Rwanda	BNK0052	Huye Branch 52	2013-02-25
53	Access Bank Rwanda	BNK0053	Musanze Branch 53	2013-03-18
54	Ecobank Rwanda	BNK0054	Rubavu Branch 54	2013-04-08
55	GT Bank Rwanda	BNK0055	Rusizi Branch 55	2013-04-29
56	NCBA Rwanda	BNK0056	Nyagatare Branch 56	2013-05-20
57	Zigama CSS	BNK0057	Rwamagana Branch 57	2013-06-10
58	Urwego Bank	BNK0058	Muhanga Branch 58	2013-07-01
59	Development Bank of Rwanda	BNK0059	Karongi Branch 59	2013-07-22
60	KCB Bank Rwanda	BNK0060	Kayonza Branch 60	2013-08-12
61	Bank of Kigali	BNK0061	Kigali Main Branch 61	2013-09-02
62	Equity Bank Rwanda	BNK0062	Remera Branch 62	2013-09-23
63	I&M Bank Rwanda	BNK0063	Nyabugogo Branch 63	2013-10-14
64	BPR Bank Rwanda	BNK0064	Gisozi Branch 64	2013-11-04
65	Access Bank Rwanda	BNK0065	Kimironko Branch 65	2013-11-25
66	Ecobank Rwanda	BNK0066	Muhima Branch 66	2013-12-16
67	GT Bank Rwanda	BNK0067	Huye Branch 67	2014-01-06
68	NCBA Rwanda	BNK0068	Musanze Branch 68	2014-01-27
69	Zigama CSS	BNK0069	Rubavu Branch 69	2014-02-17
70	Urwego Bank	BNK0070	Rusizi Branch 70	2014-03-10
71	Development Bank of Rwanda	BNK0071	Nyagatare Branch 71	2014-03-31
72	KCB Bank Rwanda	BNK0072	Rwamagana Branch 72	2014-04-21
73	Bank of Kigali	BNK0073	Muhanga Branch 73	2014-05-12
74	Equity Bank Rwanda	BNK0074	Karongi Branch 74	2014-06-02
75	I&M Bank Rwanda	BNK0075	Kayonza Branch 75	2014-06-23
76	BPR Bank Rwanda	BNK0076	Kigali Main Branch 76	2014-07-14
77	Access Bank Rwanda	BNK0077	Remera Branch 77	2014-08-04
78	Ecobank Rwanda	BNK0078	Nyabugogo Branch 78	2014-08-25
79	GT Bank Rwanda	BNK0079	Gisozi Branch 79	2014-09-15
80	NCBA Rwanda	BNK0080	Kimironko Branch 80	2014-10-06
81	Zigama CSS	BNK0081	Muhima Branch 81	2014-10-27
82	Urwego Bank	BNK0082	Huye Branch 82	2014-11-17
83	Development Bank of Rwanda	BNK0083	Musanze Branch 83	2014-12-08
84	KCB Bank Rwanda	BNK0084	Rubavu Branch 84	2014-12-29
85	Bank of Kigali	BNK0085	Rusizi Branch 85	2015-01-19
86	Equity Bank Rwanda	BNK0086	Nyagatare Branch 86	2015-02-09
87	I&M Bank Rwanda	BNK0087	Rwamagana Branch 87	2015-03-02
88	BPR Bank Rwanda	BNK0088	Muhanga Branch 88	2015-03-23
89	Access Bank Rwanda	BNK0089	Karongi Branch 89	2015-04-13
90	Ecobank Rwanda	BNK0090	Kayonza Branch 90	2015-05-04
91	GT Bank Rwanda	BNK0091	Kigali Main Branch 91	2015-05-25
92	NCBA Rwanda	BNK0092	Remera Branch 92	2015-06-15
93	Zigama CSS	BNK0093	Nyabugogo Branch 93	2015-07-06
94	Urwego Bank	BNK0094	Gisozi Branch 94	2015-07-27
95	Development Bank of Rwanda	BNK0095	Kimironko Branch 95	2015-08-17
96	KCB Bank Rwanda	BNK0096	Muhima Branch 96	2015-09-07
97	Bank of Kigali	BNK0097	Huye Branch 97	2015-09-28
98	Equity Bank Rwanda	BNK0098	Musanze Branch 98	2015-10-19
99	I&M Bank Rwanda	BNK0099	Rubavu Branch 99	2015-11-09
100	BPR Bank Rwanda	BNK0100	Rusizi Branch 100	2015-11-30
\.


--
-- Data for Name: business; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.business (business_id, taxpayer_id, business_name, business_sector, opening_date) FROM stdin;
1	1	Ubumwe Wholesale Trade Biz 1	Wholesale Trade	2013-05-18
2	2	Ishema Retail Trade Biz 2	Retail Trade	2013-06-04
3	3	Kora Manufacturing Biz 3	Manufacturing	2013-06-21
4	4	Ingenzi Construction Biz 4	Construction	2013-07-08
5	5	Amizero ICT Services Biz 5	ICT Services	2013-07-25
6	6	Ijabo Agriculture Biz 6	Agriculture	2013-08-11
7	7	Heza Transport Biz 7	Transport	2013-08-28
8	8	Intwari Hospitality Biz 8	Hospitality	2013-09-14
9	9	Urumuri Financial Services Biz 9	Financial Services	2013-10-01
10	10	Igire Mining Biz 10	Mining	2013-10-18
11	11	Ubumwe Education Biz 11	Education	2013-11-04
12	12	Ishema Health Services Biz 12	Health Services	2013-11-21
13	13	Kora Wholesale Trade Biz 13	Wholesale Trade	2013-12-08
14	14	Ingenzi Retail Trade Biz 14	Retail Trade	2013-12-25
15	15	Amizero Manufacturing Biz 15	Manufacturing	2014-01-11
16	16	Ijabo Construction Biz 16	Construction	2014-01-28
17	17	Heza ICT Services Biz 17	ICT Services	2014-02-14
18	18	Intwari Agriculture Biz 18	Agriculture	2014-03-03
19	19	Urumuri Transport Biz 19	Transport	2014-03-20
20	20	Igire Hospitality Biz 20	Hospitality	2014-04-06
21	21	Ubumwe Financial Services Biz 21	Financial Services	2014-04-23
22	22	Ishema Mining Biz 22	Mining	2014-05-10
23	23	Kora Education Biz 23	Education	2014-05-27
24	24	Ingenzi Health Services Biz 24	Health Services	2014-06-13
25	25	Amizero Wholesale Trade Biz 25	Wholesale Trade	2014-06-30
26	26	Ijabo Retail Trade Biz 26	Retail Trade	2014-07-17
27	27	Heza Manufacturing Biz 27	Manufacturing	2014-08-03
28	28	Intwari Construction Biz 28	Construction	2014-08-20
29	29	Urumuri ICT Services Biz 29	ICT Services	2014-09-06
30	30	Igire Agriculture Biz 30	Agriculture	2014-09-23
31	31	Ubumwe Transport Biz 31	Transport	2014-10-10
32	32	Ishema Hospitality Biz 32	Hospitality	2014-10-27
33	33	Kora Financial Services Biz 33	Financial Services	2014-11-13
34	34	Ingenzi Mining Biz 34	Mining	2014-11-30
35	35	Amizero Education Biz 35	Education	2014-12-17
36	36	Ijabo Health Services Biz 36	Health Services	2015-01-03
37	37	Heza Wholesale Trade Biz 37	Wholesale Trade	2015-01-20
38	38	Intwari Retail Trade Biz 38	Retail Trade	2015-02-06
39	39	Urumuri Manufacturing Biz 39	Manufacturing	2015-02-23
40	40	Igire Construction Biz 40	Construction	2015-03-12
41	41	Ubumwe ICT Services Biz 41	ICT Services	2015-03-29
42	42	Ishema Agriculture Biz 42	Agriculture	2015-04-15
43	43	Kora Transport Biz 43	Transport	2015-05-02
44	44	Ingenzi Hospitality Biz 44	Hospitality	2015-05-19
45	45	Amizero Financial Services Biz 45	Financial Services	2015-06-05
46	46	Ijabo Mining Biz 46	Mining	2015-06-22
47	47	Heza Education Biz 47	Education	2015-07-09
48	48	Intwari Health Services Biz 48	Health Services	2015-07-26
49	49	Urumuri Wholesale Trade Biz 49	Wholesale Trade	2015-08-12
50	50	Igire Retail Trade Biz 50	Retail Trade	2015-08-29
51	51	Ubumwe Manufacturing Biz 51	Manufacturing	2015-09-15
52	52	Ishema Construction Biz 52	Construction	2015-10-02
53	53	Kora ICT Services Biz 53	ICT Services	2015-10-19
54	54	Ingenzi Agriculture Biz 54	Agriculture	2015-11-05
55	55	Amizero Transport Biz 55	Transport	2015-11-22
56	56	Ijabo Hospitality Biz 56	Hospitality	2015-12-09
57	57	Heza Financial Services Biz 57	Financial Services	2015-12-26
58	58	Intwari Mining Biz 58	Mining	2016-01-12
59	59	Urumuri Education Biz 59	Education	2016-01-29
60	60	Igire Health Services Biz 60	Health Services	2016-02-15
61	61	Ubumwe Wholesale Trade Biz 61	Wholesale Trade	2016-03-03
62	62	Ishema Retail Trade Biz 62	Retail Trade	2016-03-20
63	63	Kora Manufacturing Biz 63	Manufacturing	2016-04-06
64	64	Ingenzi Construction Biz 64	Construction	2016-04-23
65	65	Amizero ICT Services Biz 65	ICT Services	2016-05-10
66	66	Ijabo Agriculture Biz 66	Agriculture	2016-05-27
67	67	Heza Transport Biz 67	Transport	2016-06-13
68	68	Intwari Hospitality Biz 68	Hospitality	2016-06-30
69	69	Urumuri Financial Services Biz 69	Financial Services	2016-07-17
70	70	Igire Mining Biz 70	Mining	2016-08-03
71	71	Ubumwe Education Biz 71	Education	2016-08-20
72	72	Ishema Health Services Biz 72	Health Services	2016-09-06
73	73	Kora Wholesale Trade Biz 73	Wholesale Trade	2016-09-23
74	74	Ingenzi Retail Trade Biz 74	Retail Trade	2016-10-10
75	75	Amizero Manufacturing Biz 75	Manufacturing	2016-10-27
76	76	Ijabo Construction Biz 76	Construction	2016-11-13
77	77	Heza ICT Services Biz 77	ICT Services	2016-11-30
78	78	Intwari Agriculture Biz 78	Agriculture	2016-12-17
79	79	Urumuri Transport Biz 79	Transport	2017-01-03
80	80	Igire Hospitality Biz 80	Hospitality	2017-01-20
81	81	Ubumwe Financial Services Biz 81	Financial Services	2017-02-06
82	82	Ishema Mining Biz 82	Mining	2017-02-23
83	83	Kora Education Biz 83	Education	2017-03-12
84	84	Ingenzi Health Services Biz 84	Health Services	2017-03-29
85	85	Amizero Wholesale Trade Biz 85	Wholesale Trade	2017-04-15
86	86	Ijabo Retail Trade Biz 86	Retail Trade	2017-05-02
87	87	Heza Manufacturing Biz 87	Manufacturing	2017-05-19
88	88	Intwari Construction Biz 88	Construction	2017-06-05
89	89	Urumuri ICT Services Biz 89	ICT Services	2017-06-22
90	90	Igire Agriculture Biz 90	Agriculture	2017-07-09
91	91	Ubumwe Transport Biz 91	Transport	2017-07-26
92	92	Ishema Hospitality Biz 92	Hospitality	2017-08-12
93	93	Kora Financial Services Biz 93	Financial Services	2017-08-29
94	94	Ingenzi Mining Biz 94	Mining	2017-09-15
95	95	Amizero Education Biz 95	Education	2017-10-02
96	96	Ijabo Health Services Biz 96	Health Services	2017-10-19
97	97	Heza Wholesale Trade Biz 97	Wholesale Trade	2017-11-05
98	98	Intwari Retail Trade Biz 98	Retail Trade	2017-11-22
99	99	Urumuri Manufacturing Biz 99	Manufacturing	2017-12-09
100	100	Igire Construction Biz 100	Construction	2017-12-26
\.


--
-- Data for Name: enforcement_case; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enforcement_case (enforcement_id, taxpayer_id, officer_id, case_open_date, outstanding_amount) FROM stdin;
1	1	1	2020-02-10	935000.00
2	2	2	2020-02-19	1820000.00
3	3	3	2020-02-28	1105000.00
4	4	4	2020-03-08	1990000.00
5	5	5	2020-03-17	1275000.00
6	6	6	2020-03-26	2160000.00
7	7	7	2020-04-04	1445000.00
8	8	8	2020-04-13	2330000.00
9	9	9	2020-04-22	1615000.00
10	10	10	2020-05-01	2500000.00
11	11	11	2020-05-10	1785000.00
12	12	12	2020-05-19	2670000.00
13	13	1	2020-05-28	1955000.00
14	14	2	2020-06-06	2840000.00
15	15	3	2020-06-15	2125000.00
16	16	4	2020-06-24	3010000.00
17	17	5	2020-07-03	2295000.00
18	18	6	2020-07-12	3180000.00
19	19	7	2020-07-21	2465000.00
20	20	8	2020-07-30	3350000.00
21	21	9	2020-08-08	2635000.00
22	22	10	2020-08-17	3520000.00
23	23	11	2020-08-26	2805000.00
24	24	12	2020-09-04	3690000.00
25	25	1	2020-09-13	2975000.00
26	26	2	2020-09-22	3860000.00
27	27	3	2020-10-01	3145000.00
28	28	4	2020-10-10	4030000.00
29	29	5	2020-10-19	3315000.00
30	30	6	2020-10-28	4200000.00
31	31	7	2020-11-06	3485000.00
32	32	8	2020-11-15	4370000.00
33	33	9	2020-11-24	3655000.00
34	34	10	2020-12-03	4540000.00
35	35	11	2020-12-12	3825000.00
36	36	12	2020-12-21	4710000.00
37	37	1	2020-12-30	3995000.00
38	38	2	2021-01-08	4880000.00
39	39	3	2021-01-17	4165000.00
40	40	4	2021-01-26	5050000.00
41	41	5	2021-02-04	4335000.00
42	42	6	2021-02-13	5220000.00
43	43	7	2021-02-22	4505000.00
44	44	8	2021-03-03	5390000.00
45	45	9	2021-03-12	4675000.00
46	46	10	2021-03-21	5560000.00
47	47	11	2021-03-30	4845000.00
48	48	12	2021-04-08	5730000.00
49	49	1	2021-04-17	5015000.00
50	50	2	2021-04-26	5900000.00
51	51	3	2021-05-05	5185000.00
52	52	4	2021-05-14	6070000.00
53	53	5	2021-05-23	5355000.00
54	54	6	2021-06-01	6240000.00
55	55	7	2021-06-10	5525000.00
56	56	8	2021-06-19	6410000.00
57	57	9	2021-06-28	5695000.00
58	58	10	2021-07-07	6580000.00
59	59	11	2021-07-16	5865000.00
60	60	12	2021-07-25	6750000.00
61	61	1	2021-08-03	6035000.00
62	62	2	2021-08-12	6920000.00
63	63	3	2021-08-21	6205000.00
64	64	4	2021-08-30	7090000.00
65	65	5	2021-09-08	6375000.00
66	66	6	2021-09-17	7260000.00
67	67	7	2021-09-26	6545000.00
68	68	8	2021-10-05	7430000.00
69	69	9	2021-10-14	6715000.00
70	70	10	2021-10-23	7600000.00
71	71	11	2021-11-01	6885000.00
72	72	12	2021-11-10	7770000.00
73	73	1	2021-11-19	7055000.00
74	74	2	2021-11-28	7940000.00
75	75	3	2021-12-07	7225000.00
76	76	4	2021-12-16	8110000.00
77	77	5	2021-12-25	7395000.00
78	78	6	2022-01-03	8280000.00
79	79	7	2022-01-12	7565000.00
80	80	8	2022-01-21	8450000.00
81	81	9	2022-01-30	7735000.00
82	82	10	2022-02-08	8620000.00
83	83	11	2022-02-17	7905000.00
84	84	12	2022-02-26	8790000.00
85	85	1	2022-03-07	8075000.00
86	86	2	2022-03-16	8960000.00
87	87	3	2022-03-25	8245000.00
88	88	4	2022-04-03	9130000.00
89	89	5	2022-04-12	8415000.00
90	90	6	2022-04-21	9300000.00
91	91	7	2022-04-30	8585000.00
92	92	8	2022-05-09	9470000.00
93	93	9	2022-05-18	8755000.00
94	94	10	2022-05-27	9640000.00
95	95	11	2022-06-05	8925000.00
96	96	12	2022-06-14	9810000.00
97	97	1	2022-06-23	9095000.00
98	98	2	2022-07-02	9980000.00
99	99	3	2022-07-11	9265000.00
100	100	4	2022-07-20	10150000.00
\.


--
-- Data for Name: penalty; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.penalty (penalty_id, assessment_id, penalty_type, penalty_amount, penalty_date) FROM stdin;
1	1	Late Filing	58500.00	2018-03-05
2	2	Late Payment	187000.00	2018-04-11
3	3	Understatement	75500.00	2018-05-12
4	4	Non-Compliance	204000.00	2018-06-12
5	5	Fraud	92500.00	2018-07-13
6	6	Interest	221000.00	2018-08-02
7	7	Late Filing	109500.00	2018-09-13
8	8	Late Payment	238000.00	2018-10-14
9	9	Understatement	126500.00	2018-11-14
10	10	Non-Compliance	255000.00	2018-12-15
11	11	Fraud	143500.00	2018-12-30
12	12	Interest	272000.00	2019-02-03
13	13	Late Filing	160500.00	2019-03-06
14	14	Late Payment	289000.00	2019-04-06
15	15	Understatement	177500.00	2019-05-07
16	16	Non-Compliance	306000.00	2019-05-29
17	17	Fraud	194500.00	2019-07-08
18	18	Interest	323000.00	2019-08-08
19	19	Late Filing	211500.00	2019-09-08
20	20	Late Payment	340000.00	2019-10-09
21	21	Understatement	228500.00	2019-10-26
22	22	Non-Compliance	357000.00	2019-12-10
23	23	Fraud	245500.00	2020-01-10
24	24	Interest	374000.00	2020-01-29
25	25	Late Filing	262500.00	2020-02-29
26	26	Late Payment	391000.00	2020-03-24
27	27	Understatement	279500.00	2020-05-01
28	28	Non-Compliance	408000.00	2020-06-01
29	29	Fraud	296500.00	2020-07-02
30	30	Interest	425000.00	2020-08-02
31	31	Late Filing	313500.00	2020-08-21
32	32	Late Payment	442000.00	2020-10-03
33	33	Understatement	330500.00	2020-11-03
34	34	Non-Compliance	459000.00	2020-12-04
35	35	Fraud	347500.00	2021-01-04
36	36	Interest	476000.00	2021-01-18
37	37	Late Filing	364500.00	2021-02-23
38	38	Late Payment	493000.00	2021-03-26
39	39	Understatement	381500.00	2021-04-26
40	40	Non-Compliance	510000.00	2021-05-27
41	41	Fraud	398500.00	2021-06-17
42	42	Interest	527000.00	2021-07-28
43	43	Late Filing	415500.00	2021-08-28
44	44	Late Payment	544000.00	2021-09-28
45	45	Understatement	432500.00	2021-10-29
46	46	Non-Compliance	561000.00	2021-11-14
47	47	Fraud	449500.00	2021-12-30
48	48	Interest	578000.00	2022-01-18
49	49	Late Filing	466500.00	2022-02-18
50	50	Late Payment	595000.00	2022-03-21
51	51	Understatement	483500.00	2022-04-13
52	52	Non-Compliance	612000.00	2022-05-22
53	53	Fraud	500500.00	2022-06-22
54	54	Interest	629000.00	2022-07-23
55	55	Late Filing	517500.00	2022-08-23
56	56	Late Payment	646000.00	2022-09-10
57	57	Understatement	534500.00	2022-10-24
58	58	Non-Compliance	663000.00	2022-11-24
59	59	Fraud	551500.00	2022-12-25
60	60	Interest	680000.00	2023-01-13
61	61	Late Filing	568500.00	2023-02-07
62	62	Late Payment	697000.00	2023-03-16
63	63	Understatement	585500.00	2023-04-16
64	64	Non-Compliance	714000.00	2023-05-17
65	65	Fraud	602500.00	2023-06-17
66	66	Interest	731000.00	2023-07-07
67	67	Late Filing	619500.00	2023-08-18
68	68	Late Payment	748000.00	2023-09-18
69	69	Understatement	636500.00	2023-10-19
70	70	Non-Compliance	765000.00	2023-11-19
71	71	Fraud	653500.00	2023-12-04
72	72	Interest	782000.00	2024-01-08
73	73	Late Filing	670500.00	2024-02-08
74	74	Late Payment	799000.00	2024-03-10
75	75	Understatement	687500.00	2024-04-10
76	76	Non-Compliance	816000.00	2024-05-02
77	77	Fraud	704500.00	2024-06-11
78	78	Interest	833000.00	2024-07-12
79	79	Late Filing	721500.00	2024-08-12
80	80	Late Payment	850000.00	2024-09-12
81	81	Understatement	738500.00	2024-09-29
82	82	Non-Compliance	867000.00	2024-11-13
83	83	Fraud	755500.00	2024-12-14
84	84	Interest	884000.00	2025-01-02
85	85	Late Filing	772500.00	2025-02-02
86	86	Late Payment	901000.00	2025-02-26
87	87	Understatement	789500.00	2025-04-05
88	88	Non-Compliance	918000.00	2025-05-06
89	89	Fraud	806500.00	2025-06-06
90	90	Interest	935000.00	2025-07-07
91	91	Late Filing	823500.00	2025-07-26
92	92	Late Payment	952000.00	2025-09-07
93	93	Understatement	840500.00	2025-10-08
94	94	Non-Compliance	969000.00	2025-11-08
95	95	Fraud	857500.00	2025-12-09
96	96	Interest	986000.00	2025-12-23
97	97	Late Filing	874500.00	2026-01-28
98	98	Late Payment	1003000.00	2026-02-28
99	99	Understatement	891500.00	2026-03-31
100	100	Non-Compliance	1020000.00	2026-05-01
\.


--
-- Data for Name: property; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.property (property_id, taxpayer_id, property_location, property_value, registration_date) FROM stdin;
1	1	Nyarutarama, Plot 1	12750000.00	2014-06-24
2	2	Kimihurura, Plot 2	17500000.00	2014-07-17
3	3	Kacyiru, Plot 3	22250000.00	2014-08-09
4	4	Gisozi, Plot 4	27000000.00	2014-09-01
5	5	Remera, Plot 5	31750000.00	2014-09-24
6	6	Kicukiro, Plot 6	36500000.00	2014-10-17
7	7	Gikondo, Plot 7	16750000.00	2014-11-09
8	8	Nyamirambo, Plot 8	21500000.00	2014-12-02
9	9	Muhima, Plot 9	26250000.00	2014-12-25
10	10	Kanombe, Plot 10	31000000.00	2015-01-17
11	11	Masaka, Plot 11	35750000.00	2015-02-09
12	12	Kabuga, Plot 12	40500000.00	2015-03-04
13	13	Rubavu Town, Plot 13	45250000.00	2015-03-27
14	14	Huye Centre, Plot 14	25500000.00	2015-04-19
15	15	Musanze Town, Plot 15	30250000.00	2015-05-12
16	16	Nyagatare, Plot 16	35000000.00	2015-06-04
17	17	Rwamagana, Plot 17	39750000.00	2015-06-27
18	18	Muhanga, Plot 18	44500000.00	2015-07-20
19	19	Rusizi, Plot 19	49250000.00	2015-08-12
20	20	Kayonza, Plot 20	54000000.00	2015-09-04
21	21	Nyarutarama, Plot 21	34250000.00	2015-09-27
22	22	Kimihurura, Plot 22	39000000.00	2015-10-20
23	23	Kacyiru, Plot 23	43750000.00	2015-11-12
24	24	Gisozi, Plot 24	48500000.00	2015-12-05
25	25	Remera, Plot 25	53250000.00	2015-12-28
26	26	Kicukiro, Plot 26	58000000.00	2016-01-20
27	27	Gikondo, Plot 27	62750000.00	2016-02-12
28	28	Nyamirambo, Plot 28	43000000.00	2016-03-06
29	29	Muhima, Plot 29	47750000.00	2016-03-29
30	30	Kanombe, Plot 30	52500000.00	2016-04-21
31	31	Masaka, Plot 31	57250000.00	2016-05-14
32	32	Kabuga, Plot 32	62000000.00	2016-06-06
33	33	Rubavu Town, Plot 33	66750000.00	2016-06-29
34	34	Huye Centre, Plot 34	71500000.00	2016-07-22
35	35	Musanze Town, Plot 35	51750000.00	2016-08-14
36	36	Nyagatare, Plot 36	56500000.00	2016-09-06
37	37	Rwamagana, Plot 37	61250000.00	2016-09-29
38	38	Muhanga, Plot 38	66000000.00	2016-10-22
39	39	Rusizi, Plot 39	70750000.00	2016-11-14
40	40	Kayonza, Plot 40	75500000.00	2016-12-07
41	41	Nyarutarama, Plot 41	80250000.00	2016-12-30
42	42	Kimihurura, Plot 42	60500000.00	2017-01-22
43	43	Kacyiru, Plot 43	65250000.00	2017-02-14
44	44	Gisozi, Plot 44	70000000.00	2017-03-09
45	45	Remera, Plot 45	74750000.00	2017-04-01
46	46	Kicukiro, Plot 46	79500000.00	2017-04-24
47	47	Gikondo, Plot 47	84250000.00	2017-05-17
48	48	Nyamirambo, Plot 48	89000000.00	2017-06-09
49	49	Muhima, Plot 49	69250000.00	2017-07-02
50	50	Kanombe, Plot 50	74000000.00	2017-07-25
51	51	Masaka, Plot 51	78750000.00	2017-08-17
52	52	Kabuga, Plot 52	83500000.00	2017-09-09
53	53	Rubavu Town, Plot 53	88250000.00	2017-10-02
54	54	Huye Centre, Plot 54	93000000.00	2017-10-25
55	55	Musanze Town, Plot 55	97750000.00	2017-11-17
56	56	Nyagatare, Plot 56	78000000.00	2017-12-10
57	57	Rwamagana, Plot 57	82750000.00	2018-01-02
58	58	Muhanga, Plot 58	87500000.00	2018-01-25
59	59	Rusizi, Plot 59	92250000.00	2018-02-17
60	60	Kayonza, Plot 60	97000000.00	2018-03-12
61	61	Nyarutarama, Plot 61	101750000.00	2018-04-04
62	62	Kimihurura, Plot 62	106500000.00	2018-04-27
63	63	Kacyiru, Plot 63	86750000.00	2018-05-20
64	64	Gisozi, Plot 64	91500000.00	2018-06-12
65	65	Remera, Plot 65	96250000.00	2018-07-05
66	66	Kicukiro, Plot 66	101000000.00	2018-07-28
67	67	Gikondo, Plot 67	105750000.00	2018-08-20
68	68	Nyamirambo, Plot 68	110500000.00	2018-09-12
69	69	Muhima, Plot 69	115250000.00	2018-10-05
70	70	Kanombe, Plot 70	95500000.00	2018-10-28
71	71	Masaka, Plot 71	100250000.00	2018-11-20
72	72	Kabuga, Plot 72	105000000.00	2018-12-13
73	73	Rubavu Town, Plot 73	109750000.00	2019-01-05
74	74	Huye Centre, Plot 74	114500000.00	2019-01-28
75	75	Musanze Town, Plot 75	119250000.00	2019-02-20
76	76	Nyagatare, Plot 76	124000000.00	2019-03-15
77	77	Rwamagana, Plot 77	104250000.00	2019-04-07
78	78	Muhanga, Plot 78	109000000.00	2019-04-30
79	79	Rusizi, Plot 79	113750000.00	2019-05-23
80	80	Kayonza, Plot 80	118500000.00	2019-06-15
81	81	Nyarutarama, Plot 81	123250000.00	2019-07-08
82	82	Kimihurura, Plot 82	128000000.00	2019-07-31
83	83	Kacyiru, Plot 83	132750000.00	2019-08-23
84	84	Gisozi, Plot 84	113000000.00	2019-09-15
85	85	Remera, Plot 85	117750000.00	2019-10-08
86	86	Kicukiro, Plot 86	122500000.00	2019-10-31
87	87	Gikondo, Plot 87	127250000.00	2019-11-23
88	88	Nyamirambo, Plot 88	132000000.00	2019-12-16
89	89	Muhima, Plot 89	136750000.00	2020-01-08
90	90	Kanombe, Plot 90	141500000.00	2020-01-31
91	91	Masaka, Plot 91	121750000.00	2020-02-23
92	92	Kabuga, Plot 92	126500000.00	2020-03-17
93	93	Rubavu Town, Plot 93	131250000.00	2020-04-09
94	94	Huye Centre, Plot 94	136000000.00	2020-05-02
95	95	Musanze Town, Plot 95	140750000.00	2020-05-25
96	96	Nyagatare, Plot 96	145500000.00	2020-06-17
97	97	Rwamagana, Plot 97	150250000.00	2020-07-10
98	98	Muhanga, Plot 98	130500000.00	2020-08-02
99	99	Rusizi, Plot 99	135250000.00	2020-08-25
100	100	Kayonza, Plot 100	140000000.00	2020-09-17
\.


--
-- Data for Name: revenue_target; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.revenue_target (target_id, tax_centre_id, tax_type_id, target_year, target_amount) FROM stdin;
1	1	2	2018	205500000.00
2	2	4	2019	211000000.00
3	3	6	2020	216500000.00
4	4	8	2021	222000000.00
5	5	10	2022	227500000.00
6	6	12	2023	233000000.00
7	7	14	2024	238500000.00
8	8	16	2025	244000000.00
9	9	18	2018	249500000.00
10	10	20	2019	255000000.00
11	11	22	2020	260500000.00
12	12	24	2021	266000000.00
13	13	26	2022	271500000.00
14	14	28	2023	277000000.00
15	15	30	2024	282500000.00
16	16	32	2025	288000000.00
17	17	34	2018	293500000.00
18	18	36	2019	299000000.00
19	19	38	2020	304500000.00
20	20	40	2021	310000000.00
21	21	42	2022	315500000.00
22	22	44	2023	321000000.00
23	23	46	2024	326500000.00
24	24	48	2025	332000000.00
25	25	50	2018	337500000.00
26	26	52	2019	343000000.00
27	27	54	2020	348500000.00
28	28	56	2021	354000000.00
29	29	58	2022	359500000.00
30	30	60	2023	365000000.00
31	31	62	2024	370500000.00
32	32	64	2025	376000000.00
33	33	66	2018	381500000.00
34	34	68	2019	387000000.00
35	35	70	2020	392500000.00
36	36	72	2021	398000000.00
37	37	74	2022	403500000.00
38	38	76	2023	409000000.00
39	39	78	2024	414500000.00
40	40	80	2025	420000000.00
41	41	82	2018	425500000.00
42	42	84	2019	431000000.00
43	43	86	2020	436500000.00
44	44	88	2021	442000000.00
45	45	90	2022	447500000.00
46	46	92	2023	453000000.00
47	47	94	2024	458500000.00
48	48	96	2025	464000000.00
49	49	98	2018	469500000.00
50	50	100	2019	475000000.00
51	51	2	2020	480500000.00
52	52	4	2021	486000000.00
53	53	6	2022	491500000.00
54	54	8	2023	497000000.00
55	55	10	2024	502500000.00
56	56	12	2025	508000000.00
57	57	14	2018	513500000.00
58	58	16	2019	519000000.00
59	59	18	2020	524500000.00
60	60	20	2021	530000000.00
61	61	22	2022	535500000.00
62	62	24	2023	541000000.00
63	63	26	2024	546500000.00
64	64	28	2025	552000000.00
65	65	30	2018	557500000.00
66	66	32	2019	563000000.00
67	67	34	2020	568500000.00
68	68	36	2021	574000000.00
69	69	38	2022	579500000.00
70	70	40	2023	585000000.00
71	71	42	2024	590500000.00
72	72	44	2025	596000000.00
73	73	46	2018	601500000.00
74	74	48	2019	607000000.00
75	75	50	2020	612500000.00
76	76	52	2021	618000000.00
77	77	54	2022	623500000.00
78	78	56	2023	629000000.00
79	79	58	2024	634500000.00
80	80	60	2025	640000000.00
81	81	62	2018	645500000.00
82	82	64	2019	651000000.00
83	83	66	2020	656500000.00
84	84	68	2021	662000000.00
85	85	70	2022	667500000.00
86	86	72	2023	673000000.00
87	87	74	2024	678500000.00
88	88	76	2025	684000000.00
89	89	78	2018	689500000.00
90	90	80	2019	695000000.00
91	91	82	2020	700500000.00
92	92	84	2021	706000000.00
93	93	86	2022	711500000.00
94	94	88	2023	717000000.00
95	95	90	2024	722500000.00
96	96	92	2025	728000000.00
97	97	94	2018	733500000.00
98	98	96	2019	739000000.00
99	99	98	2020	744500000.00
100	100	100	2021	750000000.00
\.


--
-- Data for Name: tax_assessment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_assessment (assessment_id, declaration_id, officer_id, assessment_date, assessed_amount) FROM stdin;
1	1	1	2018-02-19	4462200.00
2	2	2	2018-03-28	5175600.00
3	3	3	2018-04-28	5920200.00
4	4	4	2018-05-29	6696000.00
5	5	5	2018-06-29	7503000.00
6	6	6	2018-07-19	8341200.00
7	7	7	2018-08-30	9210600.00
8	8	8	2018-09-30	8272800.00
9	9	9	2018-10-31	9079800.00
10	10	10	2018-12-01	9918000.00
11	11	11	2018-12-16	10787400.00
12	12	12	2019-01-20	11688000.00
13	13	1	2019-02-20	12619800.00
14	14	2	2019-03-23	13582800.00
15	15	3	2019-04-23	14577000.00
16	16	4	2019-05-15	12765600.00
17	17	5	2019-06-24	12340000.00
18	18	6	2019-07-25	14660400.00
19	19	7	2019-08-25	15654600.00
20	20	8	2019-09-25	16680000.00
21	21	9	2019-10-12	17736600.00
22	22	10	2019-11-26	18824400.00
23	23	11	2019-12-27	19943400.00
24	24	12	2020-01-15	17258400.00
25	25	1	2020-02-15	18315000.00
26	26	2	2020-03-10	4628400.00
27	27	3	2020-04-17	4878900.00
28	28	4	2020-05-18	5136000.00
29	29	5	2020-06-18	5399700.00
30	30	6	2020-07-19	5670000.00
31	31	7	2020-08-07	5946900.00
32	32	8	2020-09-19	5097600.00
33	33	9	2020-10-20	5361300.00
34	34	10	2020-11-20	4940000.00
35	35	11	2020-12-21	5908500.00
36	36	12	2021-01-04	6192000.00
37	37	1	2021-02-09	6482100.00
38	38	2	2021-03-12	6778800.00
39	39	3	2021-04-12	7082100.00
40	40	4	2021-05-13	6048000.00
41	41	5	2021-06-03	6338100.00
42	42	6	2021-07-14	6634800.00
43	43	7	2021-08-14	6938100.00
44	44	8	2021-09-14	7248000.00
45	45	9	2021-10-15	7564500.00
46	46	10	2021-10-31	7887600.00
47	47	11	2021-12-16	8217300.00
48	48	12	2022-01-04	6998400.00
49	49	1	2022-02-04	7314900.00
50	50	2	2022-03-07	7638000.00
51	51	3	2022-03-30	12145000.00
52	52	4	2022-05-08	14808000.00
53	53	5	2022-06-08	15418050.00
54	54	6	2022-07-09	16039800.00
55	55	7	2022-08-09	16673250.00
56	56	8	2022-08-27	14169600.00
57	57	9	2022-10-10	14779650.00
58	58	10	2022-11-10	15401400.00
59	59	11	2022-12-11	16034850.00
60	60	12	2022-12-30	16680000.00
61	61	1	2023-01-24	17336850.00
62	62	2	2023-03-02	18005400.00
63	63	3	2023-04-02	18685650.00
64	64	4	2023-05-03	15854400.00
65	65	5	2023-06-03	16511250.00
66	66	6	2023-06-23	17179800.00
67	67	7	2023-08-04	17860050.00
68	68	8	2023-09-04	15460000.00
69	69	9	2023-10-05	19255650.00
70	70	10	2023-11-05	19971000.00
71	71	11	2023-11-20	20698050.00
72	72	12	2023-12-25	17539200.00
73	73	1	2024-01-25	18242850.00
74	74	2	2024-02-25	18958200.00
75	75	3	2024-03-27	19685250.00
76	76	4	2024-04-18	7104000.00
77	77	5	2024-05-28	7367700.00
78	78	6	2024-06-28	7635600.00
79	79	7	2024-07-29	7907700.00
80	80	8	2024-08-29	6696000.00
81	81	9	2024-09-15	6959700.00
82	82	10	2024-10-30	7227600.00
83	83	11	2024-11-30	7499700.00
84	84	12	2024-12-19	7776000.00
85	85	1	2025-01-19	6550000.00
86	86	2	2025-02-12	8341200.00
87	87	3	2025-03-22	8630100.00
88	88	4	2025-04-22	7300800.00
89	89	5	2025-05-23	7581300.00
90	90	6	2025-06-23	7866000.00
91	91	7	2025-07-12	8154900.00
92	92	8	2025-08-24	8448000.00
93	93	9	2025-09-24	8745300.00
94	94	10	2025-10-25	9046800.00
95	95	11	2025-11-25	9352500.00
96	96	12	2025-12-09	7905600.00
97	97	1	2026-01-14	8202900.00
98	98	2	2026-02-14	8504400.00
99	99	3	2026-03-17	8810100.00
100	100	4	2026-04-17	9120000.00
\.


--
-- Data for Name: tax_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_audit (audit_id, taxpayer_id, officer_id, audit_start_date, audit_status) FROM stdin;
1	1	1	2019-01-13	Open
2	2	2	2019-01-25	In Progress
3	3	3	2019-02-06	Completed
4	4	4	2019-02-18	Closed
5	5	5	2019-03-02	Open
6	6	6	2019-03-14	In Progress
7	7	7	2019-03-26	Completed
8	8	8	2019-04-07	Closed
9	9	9	2019-04-19	Open
10	10	10	2019-05-01	In Progress
11	11	11	2019-05-13	Completed
12	12	12	2019-05-25	Closed
13	13	1	2019-06-06	Open
14	14	2	2019-06-18	In Progress
15	15	3	2019-06-30	Completed
16	16	4	2019-07-12	Closed
17	17	5	2019-07-24	Open
18	18	6	2019-08-05	In Progress
19	19	7	2019-08-17	Completed
20	20	8	2019-08-29	Closed
21	21	9	2019-09-10	Open
22	22	10	2019-09-22	In Progress
23	23	11	2019-10-04	Completed
24	24	12	2019-10-16	Closed
25	25	1	2019-10-28	Open
26	26	2	2019-11-09	In Progress
27	27	3	2019-11-21	Completed
28	28	4	2019-12-03	Closed
29	29	5	2019-12-15	Open
30	30	6	2019-12-27	In Progress
31	31	7	2020-01-08	Completed
32	32	8	2020-01-20	Closed
33	33	9	2020-02-01	Open
34	34	10	2020-02-13	In Progress
35	35	11	2020-02-25	Completed
36	36	12	2020-03-08	Closed
37	37	1	2020-03-20	Open
38	38	2	2020-04-01	In Progress
39	39	3	2020-04-13	Completed
40	40	4	2020-04-25	Closed
41	41	5	2020-05-07	Open
42	42	6	2020-05-19	In Progress
43	43	7	2020-05-31	Completed
44	44	8	2020-06-12	Closed
45	45	9	2020-06-24	Open
46	46	10	2020-07-06	In Progress
47	47	11	2020-07-18	Completed
48	48	12	2020-07-30	Closed
49	49	1	2020-08-11	Open
50	50	2	2020-08-23	In Progress
51	51	3	2020-09-04	Completed
52	52	4	2020-09-16	Closed
53	53	5	2020-09-28	Open
54	54	6	2020-10-10	In Progress
55	55	7	2020-10-22	Completed
56	56	8	2020-11-03	Closed
57	57	9	2020-11-15	Open
58	58	10	2020-11-27	In Progress
59	59	11	2020-12-09	Completed
60	60	12	2020-12-21	Closed
61	61	1	2021-01-02	Open
62	62	2	2021-01-14	In Progress
63	63	3	2021-01-26	Completed
64	64	4	2021-02-07	Closed
65	65	5	2021-02-19	Open
66	66	6	2021-03-03	In Progress
67	67	7	2021-03-15	Completed
68	68	8	2021-03-27	Closed
69	69	9	2021-04-08	Open
70	70	10	2021-04-20	In Progress
71	71	11	2021-05-02	Completed
72	72	12	2021-05-14	Closed
73	73	1	2021-05-26	Open
74	74	2	2021-06-07	In Progress
75	75	3	2021-06-19	Completed
76	76	4	2021-07-01	Closed
77	77	5	2021-07-13	Open
78	78	6	2021-07-25	In Progress
79	79	7	2021-08-06	Completed
80	80	8	2021-08-18	Closed
81	81	9	2021-08-30	Open
82	82	10	2021-09-11	In Progress
83	83	11	2021-09-23	Completed
84	84	12	2021-10-05	Closed
85	85	1	2021-10-17	Open
86	86	2	2021-10-29	In Progress
87	87	3	2021-11-10	Completed
88	88	4	2021-11-22	Closed
89	89	5	2021-12-04	Open
90	90	6	2021-12-16	In Progress
91	91	7	2021-12-28	Completed
92	92	8	2022-01-09	Closed
93	93	9	2022-01-21	Open
94	94	10	2022-02-02	In Progress
95	95	11	2022-02-14	Completed
96	96	12	2022-02-26	Closed
97	97	1	2022-03-10	Open
98	98	2	2022-03-22	In Progress
99	99	3	2022-04-03	Completed
100	100	4	2022-04-15	Closed
\.


--
-- Data for Name: tax_centre; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_centre (tax_centre_id, centre_name, district_name, centre_manager, opening_date) FROM stdin;
1	RRA Gasabo Centre 001	Gasabo	Jean Baptiste N.1	2005-02-21
2	RRA Kicukiro Centre 002	Kicukiro	Marie Claire N.2	2005-03-30
3	RRA Nyarugenge Centre 003	Nyarugenge	Eric N.3	2005-05-06
4	RRA Huye Centre 004	Huye	Alice N.4	2005-06-12
5	RRA Musanze Centre 005	Musanze	Patrick N.5	2005-07-19
6	RRA Rubavu Centre 006	Rubavu	Diane N.6	2005-08-25
7	RRA Rwamagana Centre 007	Rwamagana	Claude N.7	2005-10-01
8	RRA Muhanga Centre 008	Muhanga	Grace N.8	2005-11-07
9	RRA Nyagatare Centre 009	Nyagatare	Olivier N.9	2005-12-14
10	RRA Rusizi Centre 010	Rusizi	Immaculee N.10	2006-01-20
11	RRA Kayonza Centre 011	Kayonza	Jean Baptiste N.11	2006-02-26
12	RRA Gicumbi Centre 012	Gicumbi	Marie Claire N.12	2006-04-04
13	RRA Nyamasheke Centre 013	Nyamasheke	Eric N.13	2006-05-11
14	RRA Karongi Centre 014	Karongi	Alice N.14	2006-06-17
15	RRA Ngoma Centre 015	Ngoma	Patrick N.15	2006-07-24
16	RRA Bugesera Centre 016	Bugesera	Diane N.16	2006-08-30
17	RRA Kamonyi Centre 017	Kamonyi	Claude N.17	2006-10-06
18	RRA Ruhango Centre 018	Ruhango	Grace N.18	2006-11-12
19	RRA Nyanza Centre 019	Nyanza	Olivier N.19	2006-12-19
20	RRA Gisagara Centre 020	Gisagara	Immaculee N.20	2007-01-25
21	RRA Nyaruguru Centre 021	Nyaruguru	Jean Baptiste N.21	2007-03-03
22	RRA Nyamagabe Centre 022	Nyamagabe	Marie Claire N.22	2007-04-09
23	RRA Burera Centre 023	Burera	Eric N.23	2007-05-16
24	RRA Gakenke Centre 024	Gakenke	Alice N.24	2007-06-22
25	RRA Rulindo Centre 025	Rulindo	Patrick N.25	2007-07-29
26	RRA Gatsibo Centre 026	Gatsibo	Diane N.26	2007-09-04
27	RRA Kirehe Centre 027	Kirehe	Claude N.27	2007-10-11
28	RRA Nyabihu Centre 028	Nyabihu	Grace N.28	2007-11-17
29	RRA Ngororero Centre 029	Ngororero	Olivier N.29	2007-12-24
30	RRA Rutsiro Centre 030	Rutsiro	Immaculee N.30	2008-01-30
31	RRA Gasabo Centre 031	Gasabo	Jean Baptiste N.31	2008-03-07
32	RRA Kicukiro Centre 032	Kicukiro	Marie Claire N.32	2008-04-13
33	RRA Nyarugenge Centre 033	Nyarugenge	Eric N.33	2008-05-20
34	RRA Huye Centre 034	Huye	Alice N.34	2008-06-26
35	RRA Musanze Centre 035	Musanze	Patrick N.35	2008-08-02
36	RRA Rubavu Centre 036	Rubavu	Diane N.36	2008-09-08
37	RRA Rwamagana Centre 037	Rwamagana	Claude N.37	2008-10-15
38	RRA Muhanga Centre 038	Muhanga	Grace N.38	2008-11-21
39	RRA Nyagatare Centre 039	Nyagatare	Olivier N.39	2008-12-28
40	RRA Rusizi Centre 040	Rusizi	Immaculee N.40	2009-02-03
41	RRA Kayonza Centre 041	Kayonza	Jean Baptiste N.41	2009-03-12
42	RRA Gicumbi Centre 042	Gicumbi	Marie Claire N.42	2009-04-18
43	RRA Nyamasheke Centre 043	Nyamasheke	Eric N.43	2009-05-25
44	RRA Karongi Centre 044	Karongi	Alice N.44	2009-07-01
45	RRA Ngoma Centre 045	Ngoma	Patrick N.45	2009-08-07
46	RRA Bugesera Centre 046	Bugesera	Diane N.46	2009-09-13
47	RRA Kamonyi Centre 047	Kamonyi	Claude N.47	2009-10-20
48	RRA Ruhango Centre 048	Ruhango	Grace N.48	2009-11-26
49	RRA Nyanza Centre 049	Nyanza	Olivier N.49	2010-01-02
50	RRA Gisagara Centre 050	Gisagara	Immaculee N.50	2010-02-08
51	RRA Nyaruguru Centre 051	Nyaruguru	Jean Baptiste N.51	2010-03-17
52	RRA Nyamagabe Centre 052	Nyamagabe	Marie Claire N.52	2010-04-23
53	RRA Burera Centre 053	Burera	Eric N.53	2010-05-30
54	RRA Gakenke Centre 054	Gakenke	Alice N.54	2010-07-06
55	RRA Rulindo Centre 055	Rulindo	Patrick N.55	2010-08-12
56	RRA Gatsibo Centre 056	Gatsibo	Diane N.56	2010-09-18
57	RRA Kirehe Centre 057	Kirehe	Claude N.57	2010-10-25
58	RRA Nyabihu Centre 058	Nyabihu	Grace N.58	2010-12-01
59	RRA Ngororero Centre 059	Ngororero	Olivier N.59	2011-01-07
60	RRA Rutsiro Centre 060	Rutsiro	Immaculee N.60	2011-02-13
61	RRA Gasabo Centre 061	Gasabo	Jean Baptiste N.61	2011-03-22
62	RRA Kicukiro Centre 062	Kicukiro	Marie Claire N.62	2011-04-28
63	RRA Nyarugenge Centre 063	Nyarugenge	Eric N.63	2011-06-04
64	RRA Huye Centre 064	Huye	Alice N.64	2011-07-11
65	RRA Musanze Centre 065	Musanze	Patrick N.65	2011-08-17
66	RRA Rubavu Centre 066	Rubavu	Diane N.66	2011-09-23
67	RRA Rwamagana Centre 067	Rwamagana	Claude N.67	2011-10-30
68	RRA Muhanga Centre 068	Muhanga	Grace N.68	2011-12-06
69	RRA Nyagatare Centre 069	Nyagatare	Olivier N.69	2012-01-12
70	RRA Rusizi Centre 070	Rusizi	Immaculee N.70	2012-02-18
71	RRA Kayonza Centre 071	Kayonza	Jean Baptiste N.71	2012-03-26
72	RRA Gicumbi Centre 072	Gicumbi	Marie Claire N.72	2012-05-02
73	RRA Nyamasheke Centre 073	Nyamasheke	Eric N.73	2012-06-08
74	RRA Karongi Centre 074	Karongi	Alice N.74	2012-07-15
75	RRA Ngoma Centre 075	Ngoma	Patrick N.75	2012-08-21
76	RRA Bugesera Centre 076	Bugesera	Diane N.76	2012-09-27
77	RRA Kamonyi Centre 077	Kamonyi	Claude N.77	2012-11-03
78	RRA Ruhango Centre 078	Ruhango	Grace N.78	2012-12-10
79	RRA Nyanza Centre 079	Nyanza	Olivier N.79	2013-01-16
80	RRA Gisagara Centre 080	Gisagara	Immaculee N.80	2013-02-22
81	RRA Nyaruguru Centre 081	Nyaruguru	Jean Baptiste N.81	2013-03-31
82	RRA Nyamagabe Centre 082	Nyamagabe	Marie Claire N.82	2013-05-07
83	RRA Burera Centre 083	Burera	Eric N.83	2013-06-13
84	RRA Gakenke Centre 084	Gakenke	Alice N.84	2013-07-20
85	RRA Rulindo Centre 085	Rulindo	Patrick N.85	2013-08-26
86	RRA Gatsibo Centre 086	Gatsibo	Diane N.86	2013-10-02
87	RRA Kirehe Centre 087	Kirehe	Claude N.87	2013-11-08
88	RRA Nyabihu Centre 088	Nyabihu	Grace N.88	2013-12-15
89	RRA Ngororero Centre 089	Ngororero	Olivier N.89	2014-01-21
90	RRA Rutsiro Centre 090	Rutsiro	Immaculee N.90	2014-02-27
91	RRA Gasabo Centre 091	Gasabo	Jean Baptiste N.91	2014-04-05
92	RRA Kicukiro Centre 092	Kicukiro	Marie Claire N.92	2014-05-12
93	RRA Nyarugenge Centre 093	Nyarugenge	Eric N.93	2014-06-18
94	RRA Huye Centre 094	Huye	Alice N.94	2014-07-25
95	RRA Musanze Centre 095	Musanze	Patrick N.95	2014-08-31
96	RRA Rubavu Centre 096	Rubavu	Diane N.96	2014-10-07
97	RRA Rwamagana Centre 097	Rwamagana	Claude N.97	2014-11-13
98	RRA Muhanga Centre 098	Muhanga	Grace N.98	2014-12-20
99	RRA Nyagatare Centre 099	Nyagatare	Olivier N.99	2015-01-26
100	RRA Rusizi Centre 100	Rusizi	Immaculee N.100	2015-03-04
\.


--
-- Data for Name: tax_declaration; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_declaration (declaration_id, registration_id, tax_period_id, declaration_date, declared_amount) FROM stdin;
1	1	1	2018-02-12	4020000.00
2	2	2	2018-03-21	4540000.00
3	3	3	2018-04-21	5060000.00
4	4	4	2018-05-22	5580000.00
5	5	5	2018-06-22	6100000.00
6	6	6	2018-07-12	6620000.00
7	7	7	2018-08-23	7140000.00
8	8	8	2018-09-23	7660000.00
9	9	9	2018-10-24	8180000.00
10	10	10	2018-11-24	8700000.00
11	11	11	2018-12-09	9220000.00
12	12	12	2019-01-13	9740000.00
13	13	13	2019-02-13	10260000.00
14	14	14	2019-03-16	10780000.00
15	15	15	2019-04-16	11300000.00
16	16	16	2019-05-08	11820000.00
17	17	17	2019-06-17	12340000.00
18	18	18	2019-07-18	12860000.00
19	19	19	2019-08-18	13380000.00
20	20	20	2019-09-18	13900000.00
21	21	21	2019-10-05	14420000.00
22	22	22	2019-11-19	14940000.00
23	23	23	2019-12-20	15460000.00
24	24	24	2020-01-08	15980000.00
25	25	25	2020-02-08	16500000.00
26	1	26	2020-03-03	4060000.00
27	2	27	2020-04-10	4170000.00
28	3	28	2020-05-11	4280000.00
29	4	29	2020-06-11	4390000.00
30	5	30	2020-07-12	4500000.00
31	6	31	2020-07-31	4610000.00
32	7	32	2020-09-12	4720000.00
33	8	33	2020-10-13	4830000.00
34	9	34	2020-11-13	4940000.00
35	10	35	2020-12-14	5050000.00
36	11	36	2020-12-28	5160000.00
37	12	37	2021-02-02	5270000.00
38	13	38	2021-03-05	5380000.00
39	14	39	2021-04-05	5490000.00
40	15	40	2021-05-06	5600000.00
41	16	41	2021-05-27	5710000.00
42	17	42	2021-07-07	5820000.00
43	18	43	2021-08-07	5930000.00
44	19	44	2021-09-07	6040000.00
45	20	45	2021-10-08	6150000.00
46	21	46	2021-10-24	6260000.00
47	22	47	2021-12-09	6370000.00
48	23	48	2021-12-28	6480000.00
49	24	49	2022-01-28	6590000.00
50	25	50	2022-02-28	6700000.00
51	1	51	2022-03-23	12145000.00
52	2	52	2022-05-01	12340000.00
53	3	53	2022-06-01	12535000.00
54	4	54	2022-07-02	12730000.00
55	5	55	2022-08-02	12925000.00
56	6	56	2022-08-20	13120000.00
57	7	57	2022-10-03	13315000.00
58	8	58	2022-11-03	13510000.00
59	9	59	2022-12-04	13705000.00
60	10	60	2022-12-23	13900000.00
61	11	61	2023-01-17	14095000.00
62	12	62	2023-02-23	14290000.00
63	13	63	2023-03-26	14485000.00
64	14	64	2023-04-26	14680000.00
65	15	65	2023-05-27	14875000.00
66	16	66	2023-06-16	15070000.00
67	17	67	2023-07-28	15265000.00
68	18	68	2023-08-28	15460000.00
69	19	69	2023-09-28	15655000.00
70	20	70	2023-10-29	15850000.00
71	21	71	2023-11-13	16045000.00
72	22	72	2023-12-18	16240000.00
73	23	73	2024-01-18	16435000.00
74	24	74	2024-02-18	16630000.00
75	25	75	2024-03-20	16825000.00
76	1	76	2024-04-11	5920000.00
77	2	77	2024-05-21	5990000.00
78	3	78	2024-06-21	6060000.00
79	4	79	2024-07-22	6130000.00
80	5	80	2024-08-22	6200000.00
81	6	81	2024-09-08	6270000.00
82	7	82	2024-10-23	6340000.00
83	8	83	2024-11-23	6410000.00
84	9	84	2024-12-12	6480000.00
85	10	85	2025-01-12	6550000.00
86	11	86	2025-02-05	6620000.00
87	12	87	2025-03-15	6690000.00
88	13	88	2025-04-15	6760000.00
89	14	89	2025-05-16	6830000.00
90	15	90	2025-06-16	6900000.00
91	16	91	2025-07-05	6970000.00
92	17	92	2025-08-17	7040000.00
93	18	93	2025-09-17	7110000.00
94	19	94	2025-10-18	7180000.00
95	20	95	2025-11-18	7250000.00
96	21	96	2025-12-02	7320000.00
97	22	97	2026-01-07	7390000.00
98	23	98	2026-02-07	7460000.00
99	24	99	2026-03-10	7530000.00
100	25	100	2026-04-10	7600000.00
\.


--
-- Data for Name: tax_objection; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_objection (objection_id, assessment_id, taxpayer_id, objection_date, objection_status) FROM stdin;
1	1	1	2018-03-01	Submitted
2	2	2	2018-04-07	Under Review
3	3	3	2018-05-08	Upheld
4	4	4	2018-06-08	Rejected
5	5	5	2018-07-09	Withdrawn
6	6	6	2018-07-29	Submitted
7	7	7	2018-09-09	Under Review
8	8	8	2018-10-10	Upheld
9	9	9	2018-11-10	Rejected
10	10	10	2018-12-11	Withdrawn
11	11	11	2018-12-26	Submitted
12	12	12	2019-01-30	Under Review
13	13	13	2019-03-02	Upheld
14	14	14	2019-04-02	Rejected
15	15	15	2019-05-03	Withdrawn
16	16	16	2019-05-25	Submitted
17	17	17	2019-07-04	Under Review
18	18	18	2019-08-04	Upheld
19	19	19	2019-09-04	Rejected
20	20	20	2019-10-05	Withdrawn
21	21	21	2019-10-22	Submitted
22	22	22	2019-12-06	Under Review
23	23	23	2020-01-06	Upheld
24	24	24	2020-01-25	Rejected
25	25	25	2020-02-25	Withdrawn
26	26	1	2020-03-20	Submitted
27	27	2	2020-04-27	Under Review
28	28	3	2020-05-28	Upheld
29	29	4	2020-06-28	Rejected
30	30	5	2020-07-29	Withdrawn
31	31	6	2020-08-17	Submitted
32	32	7	2020-09-29	Under Review
33	33	8	2020-10-30	Upheld
34	34	9	2020-11-30	Rejected
35	35	10	2020-12-31	Withdrawn
36	36	11	2021-01-14	Submitted
37	37	12	2021-02-19	Under Review
38	38	13	2021-03-22	Upheld
39	39	14	2021-04-22	Rejected
40	40	15	2021-05-23	Withdrawn
41	41	16	2021-06-13	Submitted
42	42	17	2021-07-24	Under Review
43	43	18	2021-08-24	Upheld
44	44	19	2021-09-24	Rejected
45	45	20	2021-10-25	Withdrawn
46	46	21	2021-11-10	Submitted
47	47	22	2021-12-26	Under Review
48	48	23	2022-01-14	Upheld
49	49	24	2022-02-14	Rejected
50	50	25	2022-03-17	Withdrawn
51	51	1	2022-04-09	Submitted
52	52	2	2022-05-18	Under Review
53	53	3	2022-06-18	Upheld
54	54	4	2022-07-19	Rejected
55	55	5	2022-08-19	Withdrawn
56	56	6	2022-09-06	Submitted
57	57	7	2022-10-20	Under Review
58	58	8	2022-11-20	Upheld
59	59	9	2022-12-21	Rejected
60	60	10	2023-01-09	Withdrawn
61	61	11	2023-02-03	Submitted
62	62	12	2023-03-12	Under Review
63	63	13	2023-04-12	Upheld
64	64	14	2023-05-13	Rejected
65	65	15	2023-06-13	Withdrawn
66	66	16	2023-07-03	Submitted
67	67	17	2023-08-14	Under Review
68	68	18	2023-09-14	Upheld
69	69	19	2023-10-15	Rejected
70	70	20	2023-11-15	Withdrawn
71	71	21	2023-11-30	Submitted
72	72	22	2024-01-04	Under Review
73	73	23	2024-02-04	Upheld
74	74	24	2024-03-06	Rejected
75	75	25	2024-04-06	Withdrawn
76	76	1	2024-04-28	Submitted
77	77	2	2024-06-07	Under Review
78	78	3	2024-07-08	Upheld
79	79	4	2024-08-08	Rejected
80	80	5	2024-09-08	Withdrawn
81	81	6	2024-09-25	Submitted
82	82	7	2024-11-09	Under Review
83	83	8	2024-12-10	Upheld
84	84	9	2024-12-29	Rejected
85	85	10	2025-01-29	Withdrawn
86	86	11	2025-02-22	Submitted
87	87	12	2025-04-01	Under Review
88	88	13	2025-05-02	Upheld
89	89	14	2025-06-02	Rejected
90	90	15	2025-07-03	Withdrawn
91	91	16	2025-07-22	Submitted
92	92	17	2025-09-03	Under Review
93	93	18	2025-10-04	Upheld
94	94	19	2025-11-04	Rejected
95	95	20	2025-12-05	Withdrawn
96	96	21	2025-12-19	Submitted
97	97	22	2026-01-24	Under Review
98	98	23	2026-02-24	Upheld
99	99	24	2026-03-27	Rejected
100	100	25	2026-04-27	Withdrawn
\.


--
-- Data for Name: tax_officer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_officer (officer_id, tax_centre_id, officer_name, officer_position, employment_date) FROM stdin;
1	1	Kagabo Patrick O1	Tax Assessor	2014-02-20
2	2	Mukamana Diane O2	Senior Auditor	2014-03-11
3	3	Nsabimana Emmanuel O3	Collections Officer	2014-03-30
4	4	Uwera Chantal O4	Compliance Officer	2014-04-18
5	5	Habineza Theoneste O5	Enforcement Officer	2014-05-07
6	6	Ingabire Aline O6	Centre Supervisor	2014-05-26
7	7	Munyaneza Samuel O7	Tax Assessor	2014-06-14
8	8	Nyiraneza Josiane O8	Senior Auditor	2014-07-03
9	9	Bizimungu Patrick O9	Collections Officer	2014-07-22
10	10	Uwimana Diane O10	Compliance Officer	2014-08-10
11	11	Rukundo Emmanuel O11	Enforcement Officer	2014-08-29
12	12	Mukeshimana Chantal O12	Centre Supervisor	2014-09-17
13	13	Kagabo Theoneste O13	Tax Assessor	2014-10-06
14	14	Mukamana Aline O14	Senior Auditor	2014-10-25
15	15	Nsabimana Samuel O15	Collections Officer	2014-11-13
16	16	Uwera Josiane O16	Compliance Officer	2014-12-02
17	17	Habineza Patrick O17	Enforcement Officer	2014-12-21
18	18	Ingabire Diane O18	Centre Supervisor	2015-01-09
19	19	Munyaneza Emmanuel O19	Tax Assessor	2015-01-28
20	20	Nyiraneza Chantal O20	Senior Auditor	2015-02-16
21	21	Bizimungu Theoneste O21	Collections Officer	2015-03-07
22	22	Uwimana Aline O22	Compliance Officer	2015-03-26
23	23	Rukundo Samuel O23	Enforcement Officer	2015-04-14
24	24	Mukeshimana Josiane O24	Centre Supervisor	2015-05-03
25	25	Kagabo Patrick O25	Tax Assessor	2015-05-22
26	26	Mukamana Diane O26	Senior Auditor	2015-06-10
27	27	Nsabimana Emmanuel O27	Collections Officer	2015-06-29
28	28	Uwera Chantal O28	Compliance Officer	2015-07-18
29	29	Habineza Theoneste O29	Enforcement Officer	2015-08-06
30	30	Ingabire Aline O30	Centre Supervisor	2015-08-25
31	31	Munyaneza Samuel O31	Tax Assessor	2015-09-13
32	32	Nyiraneza Josiane O32	Senior Auditor	2015-10-02
33	33	Bizimungu Patrick O33	Collections Officer	2015-10-21
34	34	Uwimana Diane O34	Compliance Officer	2015-11-09
35	35	Rukundo Emmanuel O35	Enforcement Officer	2015-11-28
36	36	Mukeshimana Chantal O36	Centre Supervisor	2015-12-17
37	37	Kagabo Theoneste O37	Tax Assessor	2016-01-05
38	38	Mukamana Aline O38	Senior Auditor	2016-01-24
39	39	Nsabimana Samuel O39	Collections Officer	2016-02-12
40	40	Uwera Josiane O40	Compliance Officer	2016-03-02
41	41	Habineza Patrick O41	Enforcement Officer	2016-03-21
42	42	Ingabire Diane O42	Centre Supervisor	2016-04-09
43	43	Munyaneza Emmanuel O43	Tax Assessor	2016-04-28
44	44	Nyiraneza Chantal O44	Senior Auditor	2016-05-17
45	45	Bizimungu Theoneste O45	Collections Officer	2016-06-05
46	46	Uwimana Aline O46	Compliance Officer	2016-06-24
47	47	Rukundo Samuel O47	Enforcement Officer	2016-07-13
48	48	Mukeshimana Josiane O48	Centre Supervisor	2016-08-01
49	49	Kagabo Patrick O49	Tax Assessor	2016-08-20
50	50	Mukamana Diane O50	Senior Auditor	2016-09-08
51	51	Nsabimana Emmanuel O51	Collections Officer	2016-09-27
52	52	Uwera Chantal O52	Compliance Officer	2016-10-16
53	53	Habineza Theoneste O53	Enforcement Officer	2016-11-04
54	54	Ingabire Aline O54	Centre Supervisor	2016-11-23
55	55	Munyaneza Samuel O55	Tax Assessor	2016-12-12
56	56	Nyiraneza Josiane O56	Senior Auditor	2016-12-31
57	57	Bizimungu Patrick O57	Collections Officer	2017-01-19
58	58	Uwimana Diane O58	Compliance Officer	2017-02-07
59	59	Rukundo Emmanuel O59	Enforcement Officer	2017-02-26
60	60	Mukeshimana Chantal O60	Centre Supervisor	2017-03-17
61	61	Kagabo Theoneste O61	Tax Assessor	2017-04-05
62	62	Mukamana Aline O62	Senior Auditor	2017-04-24
63	63	Nsabimana Samuel O63	Collections Officer	2017-05-13
64	64	Uwera Josiane O64	Compliance Officer	2017-06-01
65	65	Habineza Patrick O65	Enforcement Officer	2017-06-20
66	66	Ingabire Diane O66	Centre Supervisor	2017-07-09
67	67	Munyaneza Emmanuel O67	Tax Assessor	2017-07-28
68	68	Nyiraneza Chantal O68	Senior Auditor	2017-08-16
69	69	Bizimungu Theoneste O69	Collections Officer	2017-09-04
70	70	Uwimana Aline O70	Compliance Officer	2017-09-23
71	71	Rukundo Samuel O71	Enforcement Officer	2017-10-12
72	72	Mukeshimana Josiane O72	Centre Supervisor	2017-10-31
73	73	Kagabo Patrick O73	Tax Assessor	2017-11-19
74	74	Mukamana Diane O74	Senior Auditor	2017-12-08
75	75	Nsabimana Emmanuel O75	Collections Officer	2017-12-27
76	76	Uwera Chantal O76	Compliance Officer	2018-01-15
77	77	Habineza Theoneste O77	Enforcement Officer	2018-02-03
78	78	Ingabire Aline O78	Centre Supervisor	2018-02-22
79	79	Munyaneza Samuel O79	Tax Assessor	2018-03-13
80	80	Nyiraneza Josiane O80	Senior Auditor	2018-04-01
81	81	Bizimungu Patrick O81	Collections Officer	2018-04-20
82	82	Uwimana Diane O82	Compliance Officer	2018-05-09
83	83	Rukundo Emmanuel O83	Enforcement Officer	2018-05-28
84	84	Mukeshimana Chantal O84	Centre Supervisor	2018-06-16
85	85	Kagabo Theoneste O85	Tax Assessor	2018-07-05
86	86	Mukamana Aline O86	Senior Auditor	2018-07-24
87	87	Nsabimana Samuel O87	Collections Officer	2018-08-12
88	88	Uwera Josiane O88	Compliance Officer	2018-08-31
89	89	Habineza Patrick O89	Enforcement Officer	2018-09-19
90	90	Ingabire Diane O90	Centre Supervisor	2018-10-08
91	91	Munyaneza Emmanuel O91	Tax Assessor	2018-10-27
92	92	Nyiraneza Chantal O92	Senior Auditor	2018-11-15
93	93	Bizimungu Theoneste O93	Collections Officer	2018-12-04
94	94	Uwimana Aline O94	Compliance Officer	2018-12-23
95	95	Rukundo Samuel O95	Enforcement Officer	2019-01-11
96	96	Mukeshimana Josiane O96	Centre Supervisor	2019-01-30
97	97	Kagabo Patrick O97	Tax Assessor	2019-02-18
98	98	Mukamana Diane O98	Senior Auditor	2019-03-09
99	99	Nsabimana Emmanuel O99	Collections Officer	2019-03-28
100	100	Uwera Chantal O100	Compliance Officer	2019-04-16
\.


--
-- Data for Name: tax_payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_payment (payment_id, assessment_id, bank_id, payment_date, payment_amount) FROM stdin;
1	1	3	2018-02-23	4462200.00
2	2	6	2018-04-02	5175600.00
3	3	9	2018-05-04	5920200.00
4	4	12	2018-06-05	3682800.00
5	5	15	2018-07-07	9003600.00
6	6	18	2018-07-28	8341200.00
7	7	21	2018-09-09	7829010.00
8	8	24	2018-10-11	4550040.00
9	9	27	2018-11-12	9079800.00
10	10	30	2018-12-04	11901600.00
11	11	33	2018-12-20	10787400.00
12	12	36	2019-01-25	6428400.00
13	13	39	2019-02-26	12619800.00
14	14	42	2019-03-30	11545380.00
15	15	45	2019-05-01	17492400.00
16	16	48	2019-05-24	7021080.00
17	17	51	2019-07-04	12340000.00
18	18	54	2019-08-05	14660400.00
19	19	57	2019-09-06	15654600.00
20	20	60	2019-09-28	20016000.00
21	21	63	2019-10-16	15076110.00
22	22	66	2019-12-01	18824400.00
23	23	69	2020-01-02	19943400.00
24	24	72	2020-01-22	9492120.00
25	25	75	2020-02-23	21978000.00
26	26	78	2020-03-19	4628400.00
27	27	81	2020-04-27	4878900.00
28	28	84	2020-05-29	2824800.00
29	29	87	2020-06-30	5399700.00
30	30	90	2020-07-22	6804000.00
31	31	93	2020-08-11	5946900.00
32	32	96	2020-09-24	2803680.00
33	33	99	2020-10-26	5361300.00
34	34	2	2020-11-27	4940000.00
35	35	5	2020-12-29	7090200.00
36	36	8	2021-01-13	3405600.00
37	37	11	2021-02-19	6482100.00
38	38	14	2021-03-23	6778800.00
39	39	17	2021-04-24	7082100.00
40	40	20	2021-05-16	7257600.00
41	41	23	2021-06-07	6338100.00
42	42	26	2021-07-19	5639580.00
43	43	29	2021-08-20	6938100.00
44	44	32	2021-09-21	3986400.00
45	45	35	2021-10-23	9077400.00
46	46	38	2021-11-09	7887600.00
47	47	41	2021-12-26	8217300.00
48	48	44	2022-01-15	3849120.00
49	49	47	2022-02-16	6217665.00
50	50	50	2022-03-10	9165600.00
51	51	53	2022-04-03	12145000.00
52	52	56	2022-05-13	8144400.00
53	53	59	2022-06-14	15418050.00
54	54	62	2022-07-16	16039800.00
55	55	65	2022-08-17	20007900.00
56	56	68	2022-09-05	7793280.00
57	57	71	2022-10-20	14779650.00
58	58	74	2022-11-21	15401400.00
59	59	77	2022-12-23	16034850.00
60	60	80	2023-01-02	20016000.00
61	61	83	2023-01-28	17336850.00
62	62	86	2023-03-07	18005400.00
63	63	89	2023-04-08	15882802.50
64	64	92	2023-05-10	8719920.00
65	65	95	2023-06-11	19813500.00
66	66	98	2023-07-02	17179800.00
67	67	1	2023-08-14	17860050.00
68	68	4	2023-09-15	8503000.00
69	69	7	2023-10-17	19255650.00
70	70	10	2023-11-08	23965200.00
71	71	13	2023-11-24	20698050.00
72	72	16	2023-12-30	9646560.00
73	73	19	2024-01-31	18242850.00
74	74	22	2024-03-03	18958200.00
75	75	25	2024-04-04	23622300.00
76	76	28	2024-04-27	3907200.00
77	77	31	2024-06-07	6262545.00
78	78	34	2024-07-09	7635600.00
79	79	37	2024-08-10	7907700.00
80	80	40	2024-09-01	8035200.00
81	81	43	2024-09-19	6959700.00
82	82	46	2024-11-04	7227600.00
83	83	49	2024-12-06	7499700.00
84	84	52	2024-12-26	4276800.00
85	85	55	2025-01-27	7860000.00
86	86	58	2025-02-21	8341200.00
87	87	61	2025-04-01	8630100.00
88	88	64	2025-05-03	4015440.00
89	89	67	2025-06-04	7581300.00
90	90	70	2025-06-26	9439200.00
91	91	73	2025-07-16	6931665.00
92	92	76	2025-08-29	4646400.00
93	93	79	2025-09-30	8745300.00
94	94	82	2025-11-01	9046800.00
95	95	85	2025-12-03	11223000.00
96	96	88	2025-12-18	4348080.00
97	97	91	2026-01-24	8202900.00
98	98	94	2026-02-25	7228740.00
99	99	97	2026-03-29	8810100.00
100	100	100	2026-04-20	10944000.00
\.


--
-- Data for Name: tax_period; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_period (tax_period_id, tax_type_id, period_start_date, period_end_date, filing_due_date) FROM stdin;
1	1	2018-01-01	2018-01-30	2018-02-14
2	2	2018-01-31	2018-03-01	2018-03-16
3	3	2018-03-02	2018-03-31	2018-04-15
4	4	2018-04-01	2018-04-30	2018-05-15
5	5	2018-05-01	2018-05-30	2018-06-14
6	6	2018-05-31	2018-06-29	2018-07-14
7	7	2018-06-30	2018-07-29	2018-08-13
8	8	2018-07-30	2018-08-28	2018-09-12
9	9	2018-08-29	2018-09-27	2018-10-12
10	10	2018-09-28	2018-10-27	2018-11-11
11	11	2018-10-28	2018-11-26	2018-12-11
12	12	2018-11-27	2018-12-26	2019-01-10
13	13	2018-12-27	2019-01-25	2019-02-09
14	14	2019-01-26	2019-02-24	2019-03-11
15	15	2019-02-25	2019-03-26	2019-04-10
16	16	2019-03-27	2019-04-25	2019-05-10
17	17	2019-04-26	2019-05-25	2019-06-09
18	18	2019-05-26	2019-06-24	2019-07-09
19	19	2019-06-25	2019-07-24	2019-08-08
20	20	2019-07-25	2019-08-23	2019-09-07
21	21	2019-08-24	2019-09-22	2019-10-07
22	22	2019-09-23	2019-10-22	2019-11-06
23	23	2019-10-23	2019-11-21	2019-12-06
24	24	2019-11-22	2019-12-21	2020-01-05
25	25	2019-12-22	2020-01-20	2020-02-04
26	26	2020-01-21	2020-02-19	2020-03-05
27	27	2020-02-20	2020-03-20	2020-04-04
28	28	2020-03-21	2020-04-19	2020-05-04
29	29	2020-04-20	2020-05-19	2020-06-03
30	30	2020-05-20	2020-06-18	2020-07-03
31	31	2020-06-19	2020-07-18	2020-08-02
32	32	2020-07-19	2020-08-17	2020-09-01
33	33	2020-08-18	2020-09-16	2020-10-01
34	34	2020-09-17	2020-10-16	2020-10-31
35	35	2020-10-17	2020-11-15	2020-11-30
36	36	2020-11-16	2020-12-15	2020-12-30
37	37	2020-12-16	2021-01-14	2021-01-29
38	38	2021-01-15	2021-02-13	2021-02-28
39	39	2021-02-14	2021-03-15	2021-03-30
40	40	2021-03-16	2021-04-14	2021-04-29
41	41	2021-04-15	2021-05-14	2021-05-29
42	42	2021-05-15	2021-06-13	2021-06-28
43	43	2021-06-14	2021-07-13	2021-07-28
44	44	2021-07-14	2021-08-12	2021-08-27
45	45	2021-08-13	2021-09-11	2021-09-26
46	46	2021-09-12	2021-10-11	2021-10-26
47	47	2021-10-12	2021-11-10	2021-11-25
48	48	2021-11-11	2021-12-10	2021-12-25
49	49	2021-12-11	2022-01-09	2022-01-24
50	50	2022-01-10	2022-02-08	2022-02-23
51	51	2022-02-09	2022-03-10	2022-03-25
52	52	2022-03-11	2022-04-09	2022-04-24
53	53	2022-04-10	2022-05-09	2022-05-24
54	54	2022-05-10	2022-06-08	2022-06-23
55	55	2022-06-09	2022-07-08	2022-07-23
56	56	2022-07-09	2022-08-07	2022-08-22
57	57	2022-08-08	2022-09-06	2022-09-21
58	58	2022-09-07	2022-10-06	2022-10-21
59	59	2022-10-07	2022-11-05	2022-11-20
60	60	2022-11-06	2022-12-05	2022-12-20
61	61	2022-12-06	2023-01-04	2023-01-19
62	62	2023-01-05	2023-02-03	2023-02-18
63	63	2023-02-04	2023-03-05	2023-03-20
64	64	2023-03-06	2023-04-04	2023-04-19
65	65	2023-04-05	2023-05-04	2023-05-19
66	66	2023-05-05	2023-06-03	2023-06-18
67	67	2023-06-04	2023-07-03	2023-07-18
68	68	2023-07-04	2023-08-02	2023-08-17
69	69	2023-08-03	2023-09-01	2023-09-16
70	70	2023-09-02	2023-10-01	2023-10-16
71	71	2023-10-02	2023-10-31	2023-11-15
72	72	2023-11-01	2023-11-30	2023-12-15
73	73	2023-12-01	2023-12-30	2024-01-14
74	74	2023-12-31	2024-01-29	2024-02-13
75	75	2024-01-30	2024-02-28	2024-03-14
76	76	2024-02-29	2024-03-29	2024-04-13
77	77	2024-03-30	2024-04-28	2024-05-13
78	78	2024-04-29	2024-05-28	2024-06-12
79	79	2024-05-29	2024-06-27	2024-07-12
80	80	2024-06-28	2024-07-27	2024-08-11
81	81	2024-07-28	2024-08-26	2024-09-10
82	82	2024-08-27	2024-09-25	2024-10-10
83	83	2024-09-26	2024-10-25	2024-11-09
84	84	2024-10-26	2024-11-24	2024-12-09
85	85	2024-11-25	2024-12-24	2025-01-08
86	86	2024-12-25	2025-01-23	2025-02-07
87	87	2025-01-24	2025-02-22	2025-03-09
88	88	2025-02-23	2025-03-24	2025-04-08
89	89	2025-03-25	2025-04-23	2025-05-08
90	90	2025-04-24	2025-05-23	2025-06-07
91	91	2025-05-24	2025-06-22	2025-07-07
92	92	2025-06-23	2025-07-22	2025-08-06
93	93	2025-07-23	2025-08-21	2025-09-05
94	94	2025-08-22	2025-09-20	2025-10-05
95	95	2025-09-21	2025-10-20	2025-11-04
96	96	2025-10-21	2025-11-19	2025-12-04
97	97	2025-11-20	2025-12-19	2026-01-03
98	98	2025-12-20	2026-01-18	2026-02-02
99	99	2026-01-19	2026-02-17	2026-03-04
100	100	2026-02-18	2026-03-19	2026-04-03
\.


--
-- Data for Name: tax_refund; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_refund (refund_id, taxpayer_id, payment_id, refund_amount, refund_date) FROM stdin;
1	1	1	312354.00	2018-03-16
2	2	2	465804.00	2018-04-24
3	3	3	651222.00	2018-05-27
4	4	4	478764.00	2018-06-29
5	5	5	1350540.00	2018-08-01
6	6	6	1418004.00	2018-08-23
7	7	7	1487511.90	2018-10-06
8	8	8	955508.40	2018-11-08
9	9	9	2088354.00	2018-12-11
10	10	10	595080.00	2019-01-03
11	11	11	755118.00	2019-01-20
12	12	12	578556.00	2019-02-26
13	13	13	1388178.00	2019-03-31
14	14	14	1500899.40	2019-05-03
15	15	15	2623860.00	2019-05-21
16	16	16	1193583.60	2019-06-14
17	17	17	2344600.00	2019-07-26
18	18	18	3078684.00	2019-08-28
19	19	19	3600558.00	2019-09-30
20	20	20	1000800.00	2019-10-23
21	21	21	1055327.70	2019-11-11
22	22	22	1694196.00	2019-12-28
23	23	23	2193774.00	2020-01-30
24	24	24	1233975.60	2020-02-20
25	25	25	3296700.00	2020-03-24
26	26	26	786828.00	2020-04-19
27	27	27	926991.00	2020-05-29
28	28	28	593208.00	2020-07-01
29	29	29	1241931.00	2020-08-03
30	30	30	340200.00	2020-08-11
31	31	31	416283.00	2020-09-01
32	32	32	252331.20	2020-10-16
33	33	33	589743.00	2020-11-18
34	34	34	642200.00	2020-12-21
35	35	35	1063530.00	2021-01-23
36	36	36	578952.00	2021-02-08
37	37	37	1231599.00	2021-03-18
38	38	38	1423548.00	2021-04-20
39	39	39	1628883.00	2021-05-23
40	40	40	362880.00	2021-06-15
41	41	41	443667.00	2021-07-08
42	42	42	507562.20	2021-08-20
43	43	43	763191.00	2021-09-22
44	44	44	518232.00	2021-10-25
45	45	45	1361610.00	2021-11-12
46	46	46	1340892.00	2021-11-30
47	47	47	1561287.00	2022-01-17
48	48	48	808315.20	2022-02-07
49	49	49	1430062.95	2022-03-12
50	50	50	458280.00	2022-04-04
51	51	51	850150.00	2022-04-29
52	52	52	732996.00	2022-06-09
53	53	53	1695985.50	2022-07-12
54	54	54	2085174.00	2022-08-14
55	55	55	3001185.00	2022-09-16
56	56	56	1324857.60	2022-10-06
57	57	57	2808133.50	2022-11-21
58	58	58	3234294.00	2022-12-24
59	59	59	3688015.50	2023-01-26
60	60	60	1000800.00	2023-01-22
61	61	61	1213579.50	2023-02-18
62	62	62	1620486.00	2023-03-29
63	63	63	1747108.28	2023-05-01
64	64	64	1133589.60	2023-06-03
65	65	65	2972025.00	2023-07-06
66	66	66	2920566.00	2023-07-28
67	67	67	3393409.50	2023-09-10
68	68	68	1785630.00	2023-10-13
69	69	69	4428799.50	2023-11-15
70	70	70	1198260.00	2023-12-08
71	71	71	1448863.50	2023-12-25
72	72	72	868190.40	2024-01-31
73	73	73	2006713.50	2024-03-04
74	74	74	2464566.00	2024-04-06
75	75	75	3543345.00	2024-04-24
76	76	76	664224.00	2024-05-18
77	77	77	1189883.55	2024-06-29
78	78	78	1603476.00	2024-08-01
79	79	79	1818771.00	2024-09-03
80	80	80	401760.00	2024-09-26
81	81	81	487179.00	2024-10-15
82	82	82	650484.00	2024-12-01
83	83	83	824967.00	2025-01-03
84	84	84	555984.00	2025-01-24
85	85	85	1179000.00	2025-02-26
86	86	86	1418004.00	2025-03-24
87	87	87	1639719.00	2025-05-03
88	88	88	843242.40	2025-06-05
89	89	89	1743699.00	2025-07-08
90	90	90	471960.00	2025-07-16
91	91	91	485216.55	2025-08-06
92	92	92	418176.00	2025-09-20
93	93	93	961983.00	2025-10-23
94	94	94	1176084.00	2025-11-25
95	95	95	1683450.00	2025-12-28
96	96	96	739173.60	2026-01-13
97	97	97	1558551.00	2026-02-20
98	98	98	1518035.40	2026-03-25
99	99	99	2026323.00	2026-04-27
100	100	100	547200.00	2026-05-20
\.


--
-- Data for Name: tax_registration; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_registration (registration_id, taxpayer_id, tax_type_id, tax_centre_id, registration_date) FROM stdin;
1	1	1	3	2016-03-14
2	2	2	6	2016-03-27
3	3	3	9	2016-04-09
4	4	4	12	2016-04-22
5	5	5	15	2016-05-05
6	6	6	18	2016-05-18
7	7	7	21	2016-05-31
8	8	8	24	2016-06-13
9	9	9	27	2016-06-26
10	10	10	30	2016-07-09
11	11	11	33	2016-07-22
12	12	12	36	2016-08-04
13	13	13	39	2016-08-17
14	14	14	42	2016-08-30
15	15	15	45	2016-09-12
16	16	16	48	2016-09-25
17	17	17	51	2016-10-08
18	18	18	54	2016-10-21
19	19	19	57	2016-11-03
20	20	20	60	2016-11-16
21	21	21	63	2016-11-29
22	22	22	66	2016-12-12
23	23	23	69	2016-12-25
24	24	24	72	2017-01-07
25	25	25	75	2017-01-20
26	26	26	78	2017-02-02
27	27	27	81	2017-02-15
28	28	28	84	2017-02-28
29	29	29	87	2017-03-13
30	30	30	90	2017-03-26
31	31	31	93	2017-04-08
32	32	32	96	2017-04-21
33	33	33	99	2017-05-04
34	34	34	2	2017-05-17
35	35	35	5	2017-05-30
36	36	36	8	2017-06-12
37	37	37	11	2017-06-25
38	38	38	14	2017-07-08
39	39	39	17	2017-07-21
40	40	40	20	2017-08-03
41	41	41	23	2017-08-16
42	42	42	26	2017-08-29
43	43	43	29	2017-09-11
44	44	44	32	2017-09-24
45	45	45	35	2017-10-07
46	46	46	38	2017-10-20
47	47	47	41	2017-11-02
48	48	48	44	2017-11-15
49	49	49	47	2017-11-28
50	50	50	50	2017-12-11
51	51	51	53	2017-12-24
52	52	52	56	2018-01-06
53	53	53	59	2018-01-19
54	54	54	62	2018-02-01
55	55	55	65	2018-02-14
56	56	56	68	2018-02-27
57	57	57	71	2018-03-12
58	58	58	74	2018-03-25
59	59	59	77	2018-04-07
60	60	60	80	2018-04-20
61	61	61	83	2018-05-03
62	62	62	86	2018-05-16
63	63	63	89	2018-05-29
64	64	64	92	2018-06-11
65	65	65	95	2018-06-24
66	66	66	98	2018-07-07
67	67	67	1	2018-07-20
68	68	68	4	2018-08-02
69	69	69	7	2018-08-15
70	70	70	10	2018-08-28
71	71	71	13	2018-09-10
72	72	72	16	2018-09-23
73	73	73	19	2018-10-06
74	74	74	22	2018-10-19
75	75	75	25	2018-11-01
76	76	76	28	2018-11-14
77	77	77	31	2018-11-27
78	78	78	34	2018-12-10
79	79	79	37	2018-12-23
80	80	80	40	2019-01-05
81	81	81	43	2019-01-18
82	82	82	46	2019-01-31
83	83	83	49	2019-02-13
84	84	84	52	2019-02-26
85	85	85	55	2019-03-11
86	86	86	58	2019-03-24
87	87	87	61	2019-04-06
88	88	88	64	2019-04-19
89	89	89	67	2019-05-02
90	90	90	70	2019-05-15
91	91	91	73	2019-05-28
92	92	92	76	2019-06-10
93	93	93	79	2019-06-23
94	94	94	82	2019-07-06
95	95	95	85	2019-07-19
96	96	96	88	2019-08-01
97	97	97	91	2019-08-14
98	98	98	94	2019-08-27
99	99	99	97	2019-09-09
100	100	100	100	2019-09-22
\.


--
-- Data for Name: tax_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tax_type (tax_type_id, tax_type_name, tax_rate, filing_frequency, effective_date) FROM stdin;
1	VAT - Code 001	18.0000	Monthly	2012-01-15
2	PAYE - Code 002	30.0000	Quarterly	2012-01-29
3	Corporate Income Tax - Code 003	15.0000	Annually	2012-02-12
4	Withholding Tax - Code 004	10.0000	Monthly	2012-02-26
5	Excise Duty - Code 005	3.0000	Quarterly	2012-03-11
6	Customs Duty - Code 006	5.0000	Annually	2012-03-25
7	Property Tax - Code 007	2.5000	Monthly	2012-04-08
8	Motor Vehicle Tax - Code 008	12.0000	Quarterly	2012-04-22
9	Mining Royalty - Code 009	20.0000	Annually	2012-05-06
10	Capital Gains Tax - Code 010	8.0000	Monthly	2012-05-20
11	Turnover Tax - Code 011	18.0000	Quarterly	2012-06-03
12	Local Service Tax - Code 012	30.0000	Annually	2012-06-17
13	VAT - Code 013	15.0000	Monthly	2012-07-01
14	PAYE - Code 014	10.0000	Quarterly	2012-07-15
15	Corporate Income Tax - Code 015	3.0000	Annually	2012-07-29
16	Withholding Tax - Code 016	5.0000	Monthly	2012-08-12
17	Excise Duty - Code 017	2.5000	Quarterly	2012-08-26
18	Customs Duty - Code 018	12.0000	Annually	2012-09-09
19	Property Tax - Code 019	20.0000	Monthly	2012-09-23
20	Motor Vehicle Tax - Code 020	8.0000	Quarterly	2012-10-07
21	Mining Royalty - Code 021	18.0000	Annually	2012-10-21
22	Capital Gains Tax - Code 022	30.0000	Monthly	2012-11-04
23	Turnover Tax - Code 023	15.0000	Quarterly	2012-11-18
24	Local Service Tax - Code 024	10.0000	Annually	2012-12-02
25	VAT - Code 025	3.0000	Monthly	2012-12-16
26	PAYE - Code 026	5.0000	Quarterly	2012-12-30
27	Corporate Income Tax - Code 027	2.5000	Annually	2013-01-13
28	Withholding Tax - Code 028	12.0000	Monthly	2013-01-27
29	Excise Duty - Code 029	20.0000	Quarterly	2013-02-10
30	Customs Duty - Code 030	8.0000	Annually	2013-02-24
31	Property Tax - Code 031	18.0000	Monthly	2013-03-10
32	Motor Vehicle Tax - Code 032	30.0000	Quarterly	2013-03-24
33	Mining Royalty - Code 033	15.0000	Annually	2013-04-07
34	Capital Gains Tax - Code 034	10.0000	Monthly	2013-04-21
35	Turnover Tax - Code 035	3.0000	Quarterly	2013-05-05
36	Local Service Tax - Code 036	5.0000	Annually	2013-05-19
37	VAT - Code 037	2.5000	Monthly	2013-06-02
38	PAYE - Code 038	12.0000	Quarterly	2013-06-16
39	Corporate Income Tax - Code 039	20.0000	Annually	2013-06-30
40	Withholding Tax - Code 040	8.0000	Monthly	2013-07-14
41	Excise Duty - Code 041	18.0000	Quarterly	2013-07-28
42	Customs Duty - Code 042	30.0000	Annually	2013-08-11
43	Property Tax - Code 043	15.0000	Monthly	2013-08-25
44	Motor Vehicle Tax - Code 044	10.0000	Quarterly	2013-09-08
45	Mining Royalty - Code 045	3.0000	Annually	2013-09-22
46	Capital Gains Tax - Code 046	5.0000	Monthly	2013-10-06
47	Turnover Tax - Code 047	2.5000	Quarterly	2013-10-20
48	Local Service Tax - Code 048	12.0000	Annually	2013-11-03
49	VAT - Code 049	20.0000	Monthly	2013-11-17
50	PAYE - Code 050	8.0000	Quarterly	2013-12-01
51	Corporate Income Tax - Code 051	18.0000	Annually	2013-12-15
52	Withholding Tax - Code 052	30.0000	Monthly	2013-12-29
53	Excise Duty - Code 053	15.0000	Quarterly	2014-01-12
54	Customs Duty - Code 054	10.0000	Annually	2014-01-26
55	Property Tax - Code 055	3.0000	Monthly	2014-02-09
56	Motor Vehicle Tax - Code 056	5.0000	Quarterly	2014-02-23
57	Mining Royalty - Code 057	2.5000	Annually	2014-03-09
58	Capital Gains Tax - Code 058	12.0000	Monthly	2014-03-23
59	Turnover Tax - Code 059	20.0000	Quarterly	2014-04-06
60	Local Service Tax - Code 060	8.0000	Annually	2014-04-20
61	VAT - Code 061	18.0000	Monthly	2014-05-04
62	PAYE - Code 062	30.0000	Quarterly	2014-05-18
63	Corporate Income Tax - Code 063	15.0000	Annually	2014-06-01
64	Withholding Tax - Code 064	10.0000	Monthly	2014-06-15
65	Excise Duty - Code 065	3.0000	Quarterly	2014-06-29
66	Customs Duty - Code 066	5.0000	Annually	2014-07-13
67	Property Tax - Code 067	2.5000	Monthly	2014-07-27
68	Motor Vehicle Tax - Code 068	12.0000	Quarterly	2014-08-10
69	Mining Royalty - Code 069	20.0000	Annually	2014-08-24
70	Capital Gains Tax - Code 070	8.0000	Monthly	2014-09-07
71	Turnover Tax - Code 071	18.0000	Quarterly	2014-09-21
72	Local Service Tax - Code 072	30.0000	Annually	2014-10-05
73	VAT - Code 073	15.0000	Monthly	2014-10-19
74	PAYE - Code 074	10.0000	Quarterly	2014-11-02
75	Corporate Income Tax - Code 075	3.0000	Annually	2014-11-16
76	Withholding Tax - Code 076	5.0000	Monthly	2014-11-30
77	Excise Duty - Code 077	2.5000	Quarterly	2014-12-14
78	Customs Duty - Code 078	12.0000	Annually	2014-12-28
79	Property Tax - Code 079	20.0000	Monthly	2015-01-11
80	Motor Vehicle Tax - Code 080	8.0000	Quarterly	2015-01-25
81	Mining Royalty - Code 081	18.0000	Annually	2015-02-08
82	Capital Gains Tax - Code 082	30.0000	Monthly	2015-02-22
83	Turnover Tax - Code 083	15.0000	Quarterly	2015-03-08
84	Local Service Tax - Code 084	10.0000	Annually	2015-03-22
85	VAT - Code 085	3.0000	Monthly	2015-04-05
86	PAYE - Code 086	5.0000	Quarterly	2015-04-19
87	Corporate Income Tax - Code 087	2.5000	Annually	2015-05-03
88	Withholding Tax - Code 088	12.0000	Monthly	2015-05-17
89	Excise Duty - Code 089	20.0000	Quarterly	2015-05-31
90	Customs Duty - Code 090	8.0000	Annually	2015-06-14
91	Property Tax - Code 091	18.0000	Monthly	2015-06-28
92	Motor Vehicle Tax - Code 092	30.0000	Quarterly	2015-07-12
93	Mining Royalty - Code 093	15.0000	Annually	2015-07-26
94	Capital Gains Tax - Code 094	10.0000	Monthly	2015-08-09
95	Turnover Tax - Code 095	3.0000	Quarterly	2015-08-23
96	Local Service Tax - Code 096	5.0000	Annually	2015-09-06
97	VAT - Code 097	2.5000	Monthly	2015-09-20
98	PAYE - Code 098	12.0000	Quarterly	2015-10-04
99	Corporate Income Tax - Code 099	20.0000	Annually	2015-10-18
100	Withholding Tax - Code 100	8.0000	Monthly	2015-11-01
\.


--
-- Data for Name: taxpayer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.taxpayer (taxpayer_id, taxpayer_tin, taxpayer_name, taxpayer_type, registration_date) FROM stdin;
1	1100000001	Uwimana Jean T1	Individual	2015-01-21
2	1100000002	Habimana Marie T2	Individual	2015-02-01
3	1100000003	Bralirwa PLC Unit 3	Company	2015-02-12
4	1100000004	Niyonsenga Alice T4	Individual	2015-02-23
5	1100000005	Uwase Paul T5	Individual	2015-03-06
6	1100000006	Cimerwa PLC Unit 6	Company	2015-03-17
7	1100000007	Ingabire David T7	Individual	2015-03-28
8	1100000008	Nshimiyimana Ange T8	Individual	2015-04-08
9	1100000009	Crystal Ventures Ltd Unit 9	Company	2015-04-19
10	1100000010	Hategekimana Solange T10	Individual	2015-04-30
11	1100000011	Uwimana Jean T11	Individual	2015-05-11
12	1100000012	Ubumwe Enterprises Ltd Unit 12	Company	2015-05-22
13	1100000013	Mukandoli Eric T13	Individual	2015-06-02
14	1100000014	Nkurunziza Alice T14	Individual	2015-06-13
15	1100000015	Agaciro Partners Ltd Unit 15	Company	2015-06-24
16	1100000016	Mugisha Claire T16	Individual	2015-07-05
17	1100000017	Uwitonze David T17	Individual	2015-07-16
18	1100000018	Bralirwa PLC Unit 18	Company	2015-07-27
19	1100000019	Niyibizi Felix T19	Individual	2015-08-07
20	1100000020	Dushimimana Solange T20	Individual	2015-08-18
21	1100000021	Cimerwa PLC Unit 21	Company	2015-08-29
22	1100000022	Habimana Marie T22	Individual	2015-09-09
23	1100000023	Mukamana Eric T23	Individual	2015-09-20
24	1100000024	Crystal Ventures Ltd Unit 24	Company	2015-10-01
25	1100000025	Uwase Paul T25	Individual	2015-10-12
26	1100000026	Bizimana Claire T26	Individual	2015-10-23
27	1100000027	Ubumwe Enterprises Ltd Unit 27	Company	2015-11-03
28	1100000028	Nshimiyimana Ange T28	Individual	2015-11-14
29	1100000029	Mukeshimana Felix T29	Individual	2015-11-25
30	1100000030	Agaciro Partners Ltd Unit 30	Company	2015-12-06
31	1100000031	Uwimana Jean T31	Individual	2015-12-17
32	1100000032	Nsengimana Marie T32	Individual	2015-12-28
33	1100000033	Bralirwa PLC Unit 33	Company	2016-01-08
34	1100000034	Nkurunziza Alice T34	Individual	2016-01-19
35	1100000035	Iradukunda Paul T35	Individual	2016-01-30
36	1100000036	Cimerwa PLC Unit 36	Company	2016-02-10
37	1100000037	Uwitonze David T37	Individual	2016-02-21
38	1100000038	Kabera Ange T38	Individual	2016-03-03
39	1100000039	Crystal Ventures Ltd Unit 39	Company	2016-03-14
40	1100000040	Dushimimana Solange T40	Individual	2016-03-25
41	1100000041	Uwimana Jean T41	Individual	2016-04-05
42	1100000042	Ubumwe Enterprises Ltd Unit 42	Company	2016-04-16
43	1100000043	Mukamana Eric T43	Individual	2016-04-27
44	1100000044	Niyonsenga Alice T44	Individual	2016-05-08
45	1100000045	Agaciro Partners Ltd Unit 45	Company	2016-05-19
46	1100000046	Bizimana Claire T46	Individual	2016-05-30
47	1100000047	Ingabire David T47	Individual	2016-06-10
48	1100000048	Bralirwa PLC Unit 48	Company	2016-06-21
49	1100000049	Mukeshimana Felix T49	Individual	2016-07-02
50	1100000050	Hategekimana Solange T50	Individual	2016-07-13
51	1100000051	Cimerwa PLC Unit 51	Company	2016-07-24
52	1100000052	Nsengimana Marie T52	Individual	2016-08-04
53	1100000053	Mukandoli Eric T53	Individual	2016-08-15
54	1100000054	Crystal Ventures Ltd Unit 54	Company	2016-08-26
55	1100000055	Iradukunda Paul T55	Individual	2016-09-06
56	1100000056	Mugisha Claire T56	Individual	2016-09-17
57	1100000057	Ubumwe Enterprises Ltd Unit 57	Company	2016-09-28
58	1100000058	Kabera Ange T58	Individual	2016-10-09
59	1100000059	Niyibizi Felix T59	Individual	2016-10-20
60	1100000060	Agaciro Partners Ltd Unit 60	Company	2016-10-31
61	1100000061	Uwimana Jean T61	Individual	2016-11-11
62	1100000062	Habimana Marie T62	Individual	2016-11-22
63	1100000063	Bralirwa PLC Unit 63	Company	2016-12-03
64	1100000064	Niyonsenga Alice T64	Individual	2016-12-14
65	1100000065	Uwase Paul T65	Individual	2016-12-25
66	1100000066	Cimerwa PLC Unit 66	Company	2017-01-05
67	1100000067	Ingabire David T67	Individual	2017-01-16
68	1100000068	Nshimiyimana Ange T68	Individual	2017-01-27
69	1100000069	Crystal Ventures Ltd Unit 69	Company	2017-02-07
70	1100000070	Hategekimana Solange T70	Individual	2017-02-18
71	1100000071	Uwimana Jean T71	Individual	2017-03-01
72	1100000072	Ubumwe Enterprises Ltd Unit 72	Company	2017-03-12
73	1100000073	Mukandoli Eric T73	Individual	2017-03-23
74	1100000074	Nkurunziza Alice T74	Individual	2017-04-03
75	1100000075	Agaciro Partners Ltd Unit 75	Company	2017-04-14
76	1100000076	Mugisha Claire T76	Individual	2017-04-25
77	1100000077	Uwitonze David T77	Individual	2017-05-06
78	1100000078	Bralirwa PLC Unit 78	Company	2017-05-17
79	1100000079	Niyibizi Felix T79	Individual	2017-05-28
80	1100000080	Dushimimana Solange T80	Individual	2017-06-08
81	1100000081	Cimerwa PLC Unit 81	Company	2017-06-19
82	1100000082	Habimana Marie T82	Individual	2017-06-30
83	1100000083	Mukamana Eric T83	Individual	2017-07-11
84	1100000084	Crystal Ventures Ltd Unit 84	Company	2017-07-22
85	1100000085	Uwase Paul T85	Individual	2017-08-02
86	1100000086	Bizimana Claire T86	Individual	2017-08-13
87	1100000087	Ubumwe Enterprises Ltd Unit 87	Company	2017-08-24
88	1100000088	Nshimiyimana Ange T88	Individual	2017-09-04
89	1100000089	Mukeshimana Felix T89	Individual	2017-09-15
90	1100000090	Agaciro Partners Ltd Unit 90	Company	2017-09-26
91	1100000091	Uwimana Jean T91	Individual	2017-10-07
92	1100000092	Nsengimana Marie T92	Individual	2017-10-18
93	1100000093	Bralirwa PLC Unit 93	Company	2017-10-29
94	1100000094	Nkurunziza Alice T94	Individual	2017-11-09
95	1100000095	Iradukunda Paul T95	Individual	2017-11-20
96	1100000096	Cimerwa PLC Unit 96	Company	2017-12-01
97	1100000097	Uwitonze David T97	Individual	2017-12-12
98	1100000098	Kabera Ange T98	Individual	2017-12-23
99	1100000099	Crystal Ventures Ltd Unit 99	Company	2018-01-03
100	1100000100	Dushimimana Solange T100	Individual	2018-01-14
\.


--
-- Data for Name: vehicle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vehicle (vehicle_id, taxpayer_id, plate_number, vehicle_value, registration_date) FROM stdin;
1	1	RAC 1001	8350000.00	2015-07-17
2	2	RAC 1002	11700000.00	2015-08-02
3	3	RAC 1003	15050000.00	2015-08-18
4	4	RAC 1004	18400000.00	2015-09-03
5	5	RAC 1005	9250000.00	2015-09-19
6	6	RAC 1006	12600000.00	2015-10-05
7	7	RAC 1007	15950000.00	2015-10-21
8	8	RAC 1008	19300000.00	2015-11-06
9	9	RAC 1009	22650000.00	2015-11-22
10	10	RAC 1010	13500000.00	2015-12-08
11	11	RAC 1011	16850000.00	2015-12-24
12	12	RAC 1012	20200000.00	2016-01-09
13	13	RAC 1013	23550000.00	2016-01-25
14	14	RAC 1014	26900000.00	2016-02-10
15	15	RAC 1015	17750000.00	2016-02-26
16	16	RAC 1016	21100000.00	2016-03-13
17	17	RAC 1017	24450000.00	2016-03-29
18	18	RAC 1018	27800000.00	2016-04-14
19	19	RAC 1019	31150000.00	2016-04-30
20	20	RAC 1020	22000000.00	2016-05-16
21	21	RAC 1021	25350000.00	2016-06-01
22	22	RAC 1022	28700000.00	2016-06-17
23	23	RAC 1023	32050000.00	2016-07-03
24	24	RAC 1024	35400000.00	2016-07-19
25	25	RAC 1025	26250000.00	2016-08-04
26	26	RAC 1026	29600000.00	2016-08-20
27	27	RAC 1027	32950000.00	2016-09-05
28	28	RAC 1028	36300000.00	2016-09-21
29	29	RAC 1029	39650000.00	2016-10-07
30	30	RAC 1030	30500000.00	2016-10-23
31	31	RAC 1031	33850000.00	2016-11-08
32	32	RAC 1032	37200000.00	2016-11-24
33	33	RAC 1033	40550000.00	2016-12-10
34	34	RAC 1034	43900000.00	2016-12-26
35	35	RAC 1035	34750000.00	2017-01-11
36	36	RAC 1036	38100000.00	2017-01-27
37	37	RAC 1037	41450000.00	2017-02-12
38	38	RAC 1038	44800000.00	2017-02-28
39	39	RAC 1039	48150000.00	2017-03-16
40	40	RAC 1040	39000000.00	2017-04-01
41	41	RAC 1041	42350000.00	2017-04-17
42	42	RAC 1042	45700000.00	2017-05-03
43	43	RAC 1043	49050000.00	2017-05-19
44	44	RAC 1044	52400000.00	2017-06-04
45	45	RAC 1045	43250000.00	2017-06-20
46	46	RAC 1046	46600000.00	2017-07-06
47	47	RAC 1047	49950000.00	2017-07-22
48	48	RAC 1048	53300000.00	2017-08-07
49	49	RAC 1049	56650000.00	2017-08-23
50	50	RAC 1050	47500000.00	2017-09-08
51	51	RAC 1051	50850000.00	2017-09-24
52	52	RAC 1052	54200000.00	2017-10-10
53	53	RAC 1053	57550000.00	2017-10-26
54	54	RAC 1054	60900000.00	2017-11-11
55	55	RAC 1055	51750000.00	2017-11-27
56	56	RAC 1056	55100000.00	2017-12-13
57	57	RAC 1057	58450000.00	2017-12-29
58	58	RAC 1058	61800000.00	2018-01-14
59	59	RAC 1059	65150000.00	2018-01-30
60	60	RAC 1060	56000000.00	2018-02-15
61	61	RAC 1061	59350000.00	2018-03-03
62	62	RAC 1062	62700000.00	2018-03-19
63	63	RAC 1063	66050000.00	2018-04-04
64	64	RAC 1064	69400000.00	2018-04-20
65	65	RAC 1065	60250000.00	2018-05-06
66	66	RAC 1066	63600000.00	2018-05-22
67	67	RAC 1067	66950000.00	2018-06-07
68	68	RAC 1068	70300000.00	2018-06-23
69	69	RAC 1069	73650000.00	2018-07-09
70	70	RAC 1070	64500000.00	2018-07-25
71	71	RAC 1071	67850000.00	2018-08-10
72	72	RAC 1072	71200000.00	2018-08-26
73	73	RAC 1073	74550000.00	2018-09-11
74	74	RAC 1074	77900000.00	2018-09-27
75	75	RAC 1075	68750000.00	2018-10-13
76	76	RAC 1076	72100000.00	2018-10-29
77	77	RAC 1077	75450000.00	2018-11-14
78	78	RAC 1078	78800000.00	2018-11-30
79	79	RAC 1079	82150000.00	2018-12-16
80	80	RAC 1080	73000000.00	2019-01-01
81	81	RAC 1081	76350000.00	2019-01-17
82	82	RAC 1082	79700000.00	2019-02-02
83	83	RAC 1083	83050000.00	2019-02-18
84	84	RAC 1084	86400000.00	2019-03-06
85	85	RAC 1085	77250000.00	2019-03-22
86	86	RAC 1086	80600000.00	2019-04-07
87	87	RAC 1087	83950000.00	2019-04-23
88	88	RAC 1088	87300000.00	2019-05-09
89	89	RAC 1089	90650000.00	2019-05-25
90	90	RAC 1090	81500000.00	2019-06-10
91	91	RAC 1091	84850000.00	2019-06-26
92	92	RAC 1092	88200000.00	2019-07-12
93	93	RAC 1093	91550000.00	2019-07-28
94	94	RAC 1094	94900000.00	2019-08-13
95	95	RAC 1095	85750000.00	2019-08-29
96	96	RAC 1096	89100000.00	2019-09-14
97	97	RAC 1097	92450000.00	2019-09-30
98	98	RAC 1098	95800000.00	2019-10-16
99	99	RAC 1099	99150000.00	2019-11-01
100	100	RAC 1100	90000000.00	2019-11-17
\.


--
-- Name: audit_finding_finding_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.audit_finding_finding_id_seq', 100, true);


--
-- Name: bank_bank_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bank_bank_id_seq', 100, true);


--
-- Name: business_business_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.business_business_id_seq', 100, true);


--
-- Name: enforcement_case_enforcement_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enforcement_case_enforcement_id_seq', 100, true);


--
-- Name: penalty_penalty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.penalty_penalty_id_seq', 100, true);


--
-- Name: property_property_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.property_property_id_seq', 100, true);


--
-- Name: revenue_target_target_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.revenue_target_target_id_seq', 100, true);


--
-- Name: tax_assessment_assessment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_assessment_assessment_id_seq', 100, true);


--
-- Name: tax_audit_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_audit_audit_id_seq', 100, true);


--
-- Name: tax_centre_tax_centre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_centre_tax_centre_id_seq', 100, true);


--
-- Name: tax_declaration_declaration_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_declaration_declaration_id_seq', 100, true);


--
-- Name: tax_objection_objection_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_objection_objection_id_seq', 100, true);


--
-- Name: tax_officer_officer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_officer_officer_id_seq', 100, true);


--
-- Name: tax_payment_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_payment_payment_id_seq', 100, true);


--
-- Name: tax_period_tax_period_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_period_tax_period_id_seq', 100, true);


--
-- Name: tax_refund_refund_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_refund_refund_id_seq', 100, true);


--
-- Name: tax_registration_registration_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_registration_registration_id_seq', 100, true);


--
-- Name: tax_type_tax_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tax_type_tax_type_id_seq', 100, true);


--
-- Name: taxpayer_taxpayer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.taxpayer_taxpayer_id_seq', 100, true);


--
-- Name: vehicle_vehicle_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vehicle_vehicle_id_seq', 100, true);


--
-- Name: audit_finding audit_finding_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_finding
    ADD CONSTRAINT audit_finding_pkey PRIMARY KEY (finding_id);


--
-- Name: bank bank_bank_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank
    ADD CONSTRAINT bank_bank_code_key UNIQUE (bank_code);


--
-- Name: bank bank_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank
    ADD CONSTRAINT bank_pkey PRIMARY KEY (bank_id);


--
-- Name: business business_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.business
    ADD CONSTRAINT business_pkey PRIMARY KEY (business_id);


--
-- Name: enforcement_case enforcement_case_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enforcement_case
    ADD CONSTRAINT enforcement_case_pkey PRIMARY KEY (enforcement_id);


--
-- Name: penalty penalty_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penalty
    ADD CONSTRAINT penalty_pkey PRIMARY KEY (penalty_id);


--
-- Name: property property_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.property
    ADD CONSTRAINT property_pkey PRIMARY KEY (property_id);


--
-- Name: revenue_target revenue_target_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revenue_target
    ADD CONSTRAINT revenue_target_pkey PRIMARY KEY (target_id);


--
-- Name: revenue_target revenue_target_tax_centre_id_tax_type_id_target_year_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revenue_target
    ADD CONSTRAINT revenue_target_tax_centre_id_tax_type_id_target_year_key UNIQUE (tax_centre_id, tax_type_id, target_year);


--
-- Name: tax_assessment tax_assessment_declaration_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_assessment
    ADD CONSTRAINT tax_assessment_declaration_id_key UNIQUE (declaration_id);


--
-- Name: tax_assessment tax_assessment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_assessment
    ADD CONSTRAINT tax_assessment_pkey PRIMARY KEY (assessment_id);


--
-- Name: tax_audit tax_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_audit
    ADD CONSTRAINT tax_audit_pkey PRIMARY KEY (audit_id);


--
-- Name: tax_centre tax_centre_centre_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_centre
    ADD CONSTRAINT tax_centre_centre_name_key UNIQUE (centre_name);


--
-- Name: tax_centre tax_centre_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_centre
    ADD CONSTRAINT tax_centre_pkey PRIMARY KEY (tax_centre_id);


--
-- Name: tax_declaration tax_declaration_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_declaration
    ADD CONSTRAINT tax_declaration_pkey PRIMARY KEY (declaration_id);


--
-- Name: tax_objection tax_objection_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_objection
    ADD CONSTRAINT tax_objection_pkey PRIMARY KEY (objection_id);


--
-- Name: tax_officer tax_officer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_officer
    ADD CONSTRAINT tax_officer_pkey PRIMARY KEY (officer_id);


--
-- Name: tax_payment tax_payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_payment
    ADD CONSTRAINT tax_payment_pkey PRIMARY KEY (payment_id);


--
-- Name: tax_period tax_period_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_period
    ADD CONSTRAINT tax_period_pkey PRIMARY KEY (tax_period_id);


--
-- Name: tax_refund tax_refund_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_refund
    ADD CONSTRAINT tax_refund_pkey PRIMARY KEY (refund_id);


--
-- Name: tax_registration tax_registration_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_registration
    ADD CONSTRAINT tax_registration_pkey PRIMARY KEY (registration_id);


--
-- Name: tax_registration tax_registration_taxpayer_id_tax_type_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_registration
    ADD CONSTRAINT tax_registration_taxpayer_id_tax_type_id_key UNIQUE (taxpayer_id, tax_type_id);


--
-- Name: tax_type tax_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_type
    ADD CONSTRAINT tax_type_pkey PRIMARY KEY (tax_type_id);


--
-- Name: tax_type tax_type_tax_type_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_type
    ADD CONSTRAINT tax_type_tax_type_name_key UNIQUE (tax_type_name);


--
-- Name: taxpayer taxpayer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.taxpayer
    ADD CONSTRAINT taxpayer_pkey PRIMARY KEY (taxpayer_id);


--
-- Name: taxpayer taxpayer_taxpayer_tin_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.taxpayer
    ADD CONSTRAINT taxpayer_taxpayer_tin_key UNIQUE (taxpayer_tin);


--
-- Name: vehicle vehicle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_pkey PRIMARY KEY (vehicle_id);


--
-- Name: vehicle vehicle_plate_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_plate_number_key UNIQUE (plate_number);


--
-- Name: audit_finding audit_finding_audit_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_finding
    ADD CONSTRAINT audit_finding_audit_id_fkey FOREIGN KEY (audit_id) REFERENCES public.tax_audit(audit_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: audit_finding audit_finding_tax_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_finding
    ADD CONSTRAINT audit_finding_tax_type_id_fkey FOREIGN KEY (tax_type_id) REFERENCES public.tax_type(tax_type_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: business business_taxpayer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.business
    ADD CONSTRAINT business_taxpayer_id_fkey FOREIGN KEY (taxpayer_id) REFERENCES public.taxpayer(taxpayer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: enforcement_case enforcement_case_officer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enforcement_case
    ADD CONSTRAINT enforcement_case_officer_id_fkey FOREIGN KEY (officer_id) REFERENCES public.tax_officer(officer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: enforcement_case enforcement_case_taxpayer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enforcement_case
    ADD CONSTRAINT enforcement_case_taxpayer_id_fkey FOREIGN KEY (taxpayer_id) REFERENCES public.taxpayer(taxpayer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: penalty penalty_assessment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penalty
    ADD CONSTRAINT penalty_assessment_id_fkey FOREIGN KEY (assessment_id) REFERENCES public.tax_assessment(assessment_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: property property_taxpayer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.property
    ADD CONSTRAINT property_taxpayer_id_fkey FOREIGN KEY (taxpayer_id) REFERENCES public.taxpayer(taxpayer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: revenue_target revenue_target_tax_centre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revenue_target
    ADD CONSTRAINT revenue_target_tax_centre_id_fkey FOREIGN KEY (tax_centre_id) REFERENCES public.tax_centre(tax_centre_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: revenue_target revenue_target_tax_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revenue_target
    ADD CONSTRAINT revenue_target_tax_type_id_fkey FOREIGN KEY (tax_type_id) REFERENCES public.tax_type(tax_type_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_assessment tax_assessment_declaration_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_assessment
    ADD CONSTRAINT tax_assessment_declaration_id_fkey FOREIGN KEY (declaration_id) REFERENCES public.tax_declaration(declaration_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_assessment tax_assessment_officer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_assessment
    ADD CONSTRAINT tax_assessment_officer_id_fkey FOREIGN KEY (officer_id) REFERENCES public.tax_officer(officer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_audit tax_audit_officer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_audit
    ADD CONSTRAINT tax_audit_officer_id_fkey FOREIGN KEY (officer_id) REFERENCES public.tax_officer(officer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_audit tax_audit_taxpayer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_audit
    ADD CONSTRAINT tax_audit_taxpayer_id_fkey FOREIGN KEY (taxpayer_id) REFERENCES public.taxpayer(taxpayer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_declaration tax_declaration_registration_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_declaration
    ADD CONSTRAINT tax_declaration_registration_id_fkey FOREIGN KEY (registration_id) REFERENCES public.tax_registration(registration_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_declaration tax_declaration_tax_period_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_declaration
    ADD CONSTRAINT tax_declaration_tax_period_id_fkey FOREIGN KEY (tax_period_id) REFERENCES public.tax_period(tax_period_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_objection tax_objection_assessment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_objection
    ADD CONSTRAINT tax_objection_assessment_id_fkey FOREIGN KEY (assessment_id) REFERENCES public.tax_assessment(assessment_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_objection tax_objection_taxpayer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_objection
    ADD CONSTRAINT tax_objection_taxpayer_id_fkey FOREIGN KEY (taxpayer_id) REFERENCES public.taxpayer(taxpayer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_officer tax_officer_tax_centre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_officer
    ADD CONSTRAINT tax_officer_tax_centre_id_fkey FOREIGN KEY (tax_centre_id) REFERENCES public.tax_centre(tax_centre_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_payment tax_payment_assessment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_payment
    ADD CONSTRAINT tax_payment_assessment_id_fkey FOREIGN KEY (assessment_id) REFERENCES public.tax_assessment(assessment_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_payment tax_payment_bank_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_payment
    ADD CONSTRAINT tax_payment_bank_id_fkey FOREIGN KEY (bank_id) REFERENCES public.bank(bank_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_period tax_period_tax_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_period
    ADD CONSTRAINT tax_period_tax_type_id_fkey FOREIGN KEY (tax_type_id) REFERENCES public.tax_type(tax_type_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_refund tax_refund_payment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_refund
    ADD CONSTRAINT tax_refund_payment_id_fkey FOREIGN KEY (payment_id) REFERENCES public.tax_payment(payment_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_refund tax_refund_taxpayer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_refund
    ADD CONSTRAINT tax_refund_taxpayer_id_fkey FOREIGN KEY (taxpayer_id) REFERENCES public.taxpayer(taxpayer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_registration tax_registration_tax_centre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_registration
    ADD CONSTRAINT tax_registration_tax_centre_id_fkey FOREIGN KEY (tax_centre_id) REFERENCES public.tax_centre(tax_centre_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_registration tax_registration_tax_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_registration
    ADD CONSTRAINT tax_registration_tax_type_id_fkey FOREIGN KEY (tax_type_id) REFERENCES public.tax_type(tax_type_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tax_registration tax_registration_taxpayer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tax_registration
    ADD CONSTRAINT tax_registration_taxpayer_id_fkey FOREIGN KEY (taxpayer_id) REFERENCES public.taxpayer(taxpayer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: vehicle vehicle_taxpayer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_taxpayer_id_fkey FOREIGN KEY (taxpayer_id) REFERENCES public.taxpayer(taxpayer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict IIJqaQ2Dmw3wp1IxjAbcAN7KJgZGLv75lIBs9FgopCW9mcYImVLj3uWb6GcIXDr

