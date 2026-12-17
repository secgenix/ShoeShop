--
-- PostgreSQL database dump
--

\restrict XVIt9dGdXPaMXnG6U0heonguGUIADagdv5VstoSPOxrJ04BNEHANhZ0dRtyC9Jz

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-17 18:23:22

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
-- TOC entry 226 (class 1259 OID 130652)
-- Name: categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name character varying(100) NOT NULL
);


--
-- TOC entry 225 (class 1259 OID 130651)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5135 (class 0 OID 0)
-- Dependencies: 225
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 230 (class 1259 OID 130707)
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.manufacturers (
    id integer NOT NULL,
    name character varying(100) NOT NULL
);


--
-- TOC entry 229 (class 1259 OID 130706)
-- Name: manufacturers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.manufacturers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5136 (class 0 OID 0)
-- Dependencies: 229
-- Name: manufacturers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.manufacturers_id_seq OWNED BY public.manufacturers.id;


--
-- TOC entry 240 (class 1259 OID 130794)
-- Name: order_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_items (
    id integer NOT NULL,
    order_id integer NOT NULL,
    stock_item_id integer NOT NULL,
    quantity integer NOT NULL,
    price numeric(10,2) NOT NULL,
    CONSTRAINT order_items_price_check CHECK ((price >= (0)::numeric)),
    CONSTRAINT order_items_quantity_check CHECK ((quantity > 0))
);


--
-- TOC entry 239 (class 1259 OID 130793)
-- Name: order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.order_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5137 (class 0 OID 0)
-- Dependencies: 239
-- Name: order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.id;


--
-- TOC entry 238 (class 1259 OID 130778)
-- Name: orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    user_id integer NOT NULL,
    order_date date DEFAULT CURRENT_DATE NOT NULL
);


--
-- TOC entry 237 (class 1259 OID 130777)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5138 (class 0 OID 0)
-- Dependencies: 237
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 234 (class 1259 OID 130729)
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    subcategory_id integer NOT NULL,
    manufacturer_id integer NOT NULL,
    description text,
    composition text,
    image character varying(255),
    price numeric(10,2) NOT NULL,
    CONSTRAINT products_price_check CHECK ((price >= (0)::numeric))
);


--
-- TOC entry 233 (class 1259 OID 130728)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5139 (class 0 OID 0)
-- Dependencies: 233
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 222 (class 1259 OID 130622)
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);


--
-- TOC entry 221 (class 1259 OID 130621)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5140 (class 0 OID 0)
-- Dependencies: 221
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 232 (class 1259 OID 130718)
-- Name: sizes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sizes (
    id integer NOT NULL,
    size numeric(4,1) NOT NULL
);


--
-- TOC entry 231 (class 1259 OID 130717)
-- Name: sizes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sizes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5141 (class 0 OID 0)
-- Dependencies: 231
-- Name: sizes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sizes_id_seq OWNED BY public.sizes.id;


--
-- TOC entry 236 (class 1259 OID 130754)
-- Name: stock_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stock_items (
    id integer NOT NULL,
    product_id integer NOT NULL,
    size_id integer NOT NULL,
    stock integer NOT NULL,
    CONSTRAINT stock_items_stock_check CHECK ((stock >= 0))
);


--
-- TOC entry 235 (class 1259 OID 130753)
-- Name: stock_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stock_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5142 (class 0 OID 0)
-- Dependencies: 235
-- Name: stock_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stock_items_id_seq OWNED BY public.stock_items.id;


--
-- TOC entry 228 (class 1259 OID 130690)
-- Name: subcategories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.subcategories (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    category_id integer NOT NULL
);


--
-- TOC entry 227 (class 1259 OID 130689)
-- Name: subcategories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.subcategories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5143 (class 0 OID 0)
-- Dependencies: 227
-- Name: subcategories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.subcategories_id_seq OWNED BY public.subcategories.id;


--
-- TOC entry 224 (class 1259 OID 130633)
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    last_name character varying(100) NOT NULL,
    first_name character varying(100) NOT NULL,
    middle_name character varying(100),
    login character varying(100) NOT NULL,
    role_id integer NOT NULL
);


--
-- TOC entry 223 (class 1259 OID 130632)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 5144 (class 0 OID 0)
-- Dependencies: 223
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4905 (class 2604 OID 130655)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 4907 (class 2604 OID 130710)
-- Name: manufacturers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.manufacturers ALTER COLUMN id SET DEFAULT nextval('public.manufacturers_id_seq'::regclass);


--
-- TOC entry 4913 (class 2604 OID 130797)
-- Name: order_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id SET DEFAULT nextval('public.order_items_id_seq'::regclass);


--
-- TOC entry 4911 (class 2604 OID 130781)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 4909 (class 2604 OID 130732)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 4903 (class 2604 OID 130625)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 4908 (class 2604 OID 130721)
-- Name: sizes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sizes ALTER COLUMN id SET DEFAULT nextval('public.sizes_id_seq'::regclass);


--
-- TOC entry 4910 (class 2604 OID 130757)
-- Name: stock_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_items ALTER COLUMN id SET DEFAULT nextval('public.stock_items_id_seq'::regclass);


--
-- TOC entry 4906 (class 2604 OID 130693)
-- Name: subcategories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subcategories ALTER COLUMN id SET DEFAULT nextval('public.subcategories_id_seq'::regclass);


--
-- TOC entry 4904 (class 2604 OID 130636)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 5115 (class 0 OID 130652)
-- Dependencies: 226
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.categories (id, name) FROM stdin;
1	Женская обувь
2	Мужская обувь
3	Детская обувь
\.


--
-- TOC entry 5119 (class 0 OID 130707)
-- Dependencies: 230
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.manufacturers (id, name) FROM stdin;
1	Здоровый шаг
2	Кожевенные традиции
3	Карапуз
4	Малыш-Спорт
5	Топ-Топ
6	Твой комфорт
7	Модный силуэт
8	Стиль и комфорт
9	Тёплые ножки
10	Барбари
11	Лапушка
12	Весна
13	Северята
14	Берестов
15	Азимут
16	Маленький франт
\.


--
-- TOC entry 5129 (class 0 OID 130794)
-- Dependencies: 240
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.order_items (id, order_id, stock_item_id, quantity, price) FROM stdin;
1	1	1	1	2190.00
2	1	20	1	2790.00
3	2	30	1	25000.00
4	2	39	1	7500.00
5	3	34	1	17000.00
6	3	57	1	8565.00
7	3	65	1	7795.00
8	4	50	1	7757.00
9	4	48	1	12340.00
10	4	44	1	7130.00
11	4	62	1	8765.00
12	4	32	1	15000.00
13	5	77	1	9567.00
14	5	87	1	21500.00
15	5	73	1	7890.00
16	6	80	1	24569.00
17	6	89	1	14567.00
18	6	91	1	15670.00
19	7	16	1	4290.00
20	7	2	2	2190.00
21	7	24	1	1690.00
22	8	86	1	25625.00
23	8	75	3	7890.00
24	8	70	2	6550.00
25	9	7	1	2490.00
26	9	14	2	3190.00
27	10	53	1	7550.00
28	10	43	1	7130.00
29	10	46	1	12340.00
30	10	61	2	8765.00
\.


--
-- TOC entry 5127 (class 0 OID 130778)
-- Dependencies: 238
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.orders (id, user_id, order_date) FROM stdin;
8	21	2026-04-28
2	18	2026-04-05
5	13	2026-04-18
1	4	2026-04-02
9	6	2026-05-05
6	10	2026-04-22
4	16	2026-04-12
7	15	2026-04-25
3	8	2026-04-08
10	18	2026-05-08
\.


--
-- TOC entry 5123 (class 0 OID 130729)
-- Dependencies: 234
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.products (id, name, subcategory_id, manufacturer_id, description, composition, image, price) FROM stdin;
1	Кроссовки детские «Звёздочка» экокожа	1	4	Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск	Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ	IMG_KS_195217.png	2190.00
2	Кроссовки детские «Гонщик» экокожа	1	5	Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров	Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)	IMG_KS_195213.png	2490.00
3	Кроссовки детские «Радуга» экокожа перфорированная	1	11	Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда	Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА	IMG_KS_195222.png	1990.00
4	Сапожки детские «Снежинка» зимние на меху	9	9	Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск	Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)	IMG_KB_185501.png	3490.00
5	Сапожки детские «Медвежонок» демисезонные непромокаемые	9	13	Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск	Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина	IMG_KB_164816.png	3190.00
6	Сапожки детские «Принцесса» кожаные	9	12	Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула	Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан	IMG_KB_164811.png	4290.00
7	Сандалии детские «Пчёлка» ортопедические летние	2	1	Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж	Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук	IMG_KSd_195207.png	2790.00
8	Сандалии детские «Морячок» текстильные с фиксатором	2	3	Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар	Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая	IMG_KSd_185508.png	1690.00
9	Туфли детские «Бантик» лаковые праздничные	8	16	Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва	Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан	IMG_KSho_185512.png	2390.00
10	Сапоги зимние натуральная кожа	4	10	Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск	Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина	IMG_WB_170905.png	25000.00
11	Сапоги осенние натуральная кожа	4	10	Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск	Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР	IMG_WB_170859.png	15000.00
12	Сапоги трубы демисезонные замшевые	4	6	Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль	Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина	IMG_WB_170906.png	17000.00
13	Босоножки «Песчаный берег» коричневые	10	8	Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург	Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа	IMG_WSd_174332.png	7500.00
14	Женские босоножки «Черный кофе» со скульптурным каблуком	10	2	Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка	Верх — кожа собственного производств, подкладка — кожа; подошва: резина	IMG_WSd_185156.png	5600.00
15	Босоножки женские «Летний бриз»	10	7	Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома	Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа	IMG_WSd_185551.png	7130.00
16	Демисезонные туфли натуральная кожа	3	7	Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома	Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина	IMG_WSho_174409.png	12340.00
17	Туфли женские натуральная кожа с металлическими вставками	3	2	Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка	Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина	IMG_WSho_185202.png	7757.00
18	Туфли классические лодочки натуральная кожа	3	8	Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург	Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит	IMG_WSho_185545.png	7550.00
19	Кроссовки белые с оранжевым и красным	7	5	Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров	Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина	IMG_WS_174110.png	9450.00
20	Кроссовки летние кожаные	7	5	Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров	Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик	IMG_WS_185528.png	8565.00
21	Кроссовки кожаные	7	8	Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург	Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан	IMG_WS_185535.png	8765.00
22	Кроссовки «Стиль и комфорт»	7	8	Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург	Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ	IMG_WS_185538.png	7795.00
23	Кроссовки для бега «Драйв»	11	15	Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург	Верх —  сетка, подкладка — текстиль, подошва —  резина	IMG_MS_185531.png	6550.00
24	Кроссовки «Азимут Бег»	11	15	Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург	Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина	IMG_MS_185532.png	7890.00
25	Кроссовки	11	5	Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров	Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина	IMG_MS_185533.png	9567.00
26	Черные туфли в классическом стиле — база для деловых образов	6	10	Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск	Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина	IMG_MSho_190514.png	24569.00
27	Туфли мужские светлые классика демисезонные	6	14	Туфли на низком каблуке кожаные	Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП	IMG_MSho_190518.png	10155.00
28	Туфли из натуральной кожи	6	14	Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва	Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина	IMG_MSho_191612.png	25625.00
29	Ботинки мужские демисезонные	5	10	Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва	Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал	IMG_MB_174349.png	21500.00
30	Ботинки черные из натуральной кожи	5	2	Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка	Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит	IMG_MB_191200.png	14567.00
31	Ботинки зимние классические	5	10	Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск	Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП	IMG_MB_191205.png	15670.00
\.


--
-- TOC entry 5111 (class 0 OID 130622)
-- Dependencies: 222
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.roles (id, name) FROM stdin;
1	Администратор
2	Менеджер
3	Авторизованный пользователь
\.


--
-- TOC entry 5121 (class 0 OID 130718)
-- Dependencies: 232
-- Data for Name: sizes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.sizes (id, size) FROM stdin;
1	18.0
2	19.0
3	20.0
4	21.0
5	22.0
6	23.0
7	24.0
8	25.0
9	26.0
10	27.0
11	28.0
12	29.0
13	30.0
14	31.0
15	32.0
16	33.0
17	34.0
18	35.0
19	36.0
20	36.5
21	37.0
22	37.5
23	38.0
24	38.5
25	39.0
26	39.5
27	40.0
28	40.5
29	41.0
30	41.5
31	42.0
32	42.5
33	43.0
34	44.0
35	45.0
\.


--
-- TOC entry 5125 (class 0 OID 130754)
-- Dependencies: 236
-- Data for Name: stock_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.stock_items (id, product_id, size_id, stock) FROM stdin;
1	1	3	20
2	1	4	20
3	1	5	20
4	1	6	20
5	1	7	20
6	1	8	20
7	2	16	2
8	2	17	2
9	3	2	30
10	3	3	30
11	4	2	15
12	4	3	15
13	5	4	5
14	5	5	5
15	5	6	5
16	6	1	4
17	6	2	4
18	6	3	4
19	7	4	4
20	7	5	4
21	7	6	4
22	7	7	4
23	8	10	7
24	8	11	7
25	8	12	7
26	8	13	7
27	9	1	7
28	9	2	7
29	9	3	7
30	10	19	12
31	10	21	12
32	11	25	2
33	11	27	2
34	12	21	5
35	12	25	5
36	12	27	5
37	13	19	10
38	13	21	10
39	13	23	10
40	13	25	10
41	13	27	10
42	14	18	3
43	15	21	23
44	15	25	23
45	15	27	23
46	16	19	25
47	16	21	25
48	16	23	25
49	17	19	4
50	17	23	4
51	17	25	4
52	17	27	4
53	18	18	9
54	18	23	9
55	19	18	2
56	19	19	2
57	20	21	5
58	20	22	5
59	20	23	5
60	20	24	5
61	21	18	16
62	21	19	16
63	21	23	16
64	21	25	16
65	22	18	3
66	22	23	3
67	23	30	18
68	23	31	18
69	23	32	18
70	23	33	18
71	24	23	50
72	24	24	50
73	24	25	50
74	24	26	50
75	24	27	50
76	24	29	50
77	25	29	3
78	25	31	3
79	25	34	3
80	26	27	23
81	26	29	23
82	26	33	23
83	27	31	15
84	27	33	15
85	27	34	15
86	28	34	3
87	29	29	1
88	29	31	1
89	30	31	20
90	30	33	20
91	31	29	30
92	31	31	30
\.


--
-- TOC entry 5117 (class 0 OID 130690)
-- Dependencies: 228
-- Data for Name: subcategories; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.subcategories (id, name, category_id) FROM stdin;
1	Кроссовки	3
2	Босоножки	3
3	Туфли	1
4	Сапоги	1
5	Ботинки	2
6	Туфли	2
7	Кроссовки	1
8	Туфли	3
9	Сапоги	3
10	Босоножки	1
11	Кроссовки	2
\.


--
-- TOC entry 5113 (class 0 OID 130633)
-- Dependencies: 224
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, last_name, first_name, middle_name, login, role_id) FROM stdin;
1	Иванов	Иван	Сергеевич	isivanov	1
3	Петров	Пётр	Алексеевич	papetrov	2
4	Сидорова	Анна	Дмитриевна	asidorova	3
5	Кузнецова	Екатерина	Андреевна	ekuznetsova	2
6	Смирнов	Дмитрий	Владимирович	dsmirnov	3
7	Попов	Алексей	Николаевич	apopov	1
8	Васильева	Ольга	Игоревна	ovasileva	3
9	Соколов	Павел	Викторович	psokolov	2
10	Михайлова	Татьяна	Юрьевна	tmikhailova	3
11	Новикова	Наталья	Сергеевна	nnovikova	2
12	Фёдоров	Андрей	Максимович	afedorov	1
13	Морозов	Сергей	Павлович	smorozov	3
14	Волкова	Юлия	Александровна	jvolkova	2
15	Алексеев	Артём	Евгеньевич	aalekseev	3
16	Лебедева	Ирина	Владимировна	ilebedeva	3
17	Егоров	Никита	Денисович	negorov	2
18	Павлова	Елена	Петровна	epavlova	3
19	Козлов	Роман	Олегович	rkozlov	1
20	Степанова	Виктория	Романовна	vstepanova	2
21	Николаев	Владимир	Иванович	vnikolaev	3
\.


--
-- TOC entry 5145 (class 0 OID 0)
-- Dependencies: 225
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.categories_id_seq', 3, true);


--
-- TOC entry 5146 (class 0 OID 0)
-- Dependencies: 229
-- Name: manufacturers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.manufacturers_id_seq', 16, true);


--
-- TOC entry 5147 (class 0 OID 0)
-- Dependencies: 239
-- Name: order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.order_items_id_seq', 30, true);


--
-- TOC entry 5148 (class 0 OID 0)
-- Dependencies: 237
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.orders_id_seq', 11, false);


--
-- TOC entry 5149 (class 0 OID 0)
-- Dependencies: 233
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.products_id_seq', 31, true);


--
-- TOC entry 5150 (class 0 OID 0)
-- Dependencies: 221
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roles_id_seq', 6, true);


--
-- TOC entry 5151 (class 0 OID 0)
-- Dependencies: 231
-- Name: sizes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.sizes_id_seq', 35, true);


--
-- TOC entry 5152 (class 0 OID 0)
-- Dependencies: 235
-- Name: stock_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.stock_items_id_seq', 92, true);


--
-- TOC entry 5153 (class 0 OID 0)
-- Dependencies: 227
-- Name: subcategories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.subcategories_id_seq', 11, true);


--
-- TOC entry 5154 (class 0 OID 0)
-- Dependencies: 223
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 21, true);


--
-- TOC entry 4927 (class 2606 OID 130661)
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- TOC entry 4929 (class 2606 OID 130659)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 4935 (class 2606 OID 130716)
-- Name: manufacturers manufacturers_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_name_key UNIQUE (name);


--
-- TOC entry 4937 (class 2606 OID 130714)
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (id);


--
-- TOC entry 4951 (class 2606 OID 130808)
-- Name: order_items order_items_order_id_stock_item_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_stock_item_id_key UNIQUE (order_id, stock_item_id);


--
-- TOC entry 4953 (class 2606 OID 130806)
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- TOC entry 4949 (class 2606 OID 130787)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4943 (class 2606 OID 130742)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- TOC entry 4919 (class 2606 OID 130631)
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- TOC entry 4921 (class 2606 OID 130629)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 4939 (class 2606 OID 130725)
-- Name: sizes sizes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sizes
    ADD CONSTRAINT sizes_pkey PRIMARY KEY (id);


--
-- TOC entry 4941 (class 2606 OID 130820)
-- Name: sizes sizes_size_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sizes
    ADD CONSTRAINT sizes_size_key UNIQUE (size);


--
-- TOC entry 4945 (class 2606 OID 130764)
-- Name: stock_items stock_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_items
    ADD CONSTRAINT stock_items_pkey PRIMARY KEY (id);


--
-- TOC entry 4947 (class 2606 OID 130766)
-- Name: stock_items stock_items_product_id_size_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_items
    ADD CONSTRAINT stock_items_product_id_size_id_key UNIQUE (product_id, size_id);


--
-- TOC entry 4931 (class 2606 OID 130700)
-- Name: subcategories subcategories_name_category_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_name_category_id_key UNIQUE (name, category_id);


--
-- TOC entry 4933 (class 2606 OID 130698)
-- Name: subcategories subcategories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_pkey PRIMARY KEY (id);


--
-- TOC entry 4923 (class 2606 OID 130645)
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- TOC entry 4925 (class 2606 OID 130643)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4961 (class 2606 OID 130809)
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- TOC entry 4962 (class 2606 OID 130814)
-- Name: order_items order_items_stock_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_stock_item_id_fkey FOREIGN KEY (stock_item_id) REFERENCES public.stock_items(id);


--
-- TOC entry 4960 (class 2606 OID 130788)
-- Name: orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 4956 (class 2606 OID 130748)
-- Name: products products_manufacturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_manufacturer_id_fkey FOREIGN KEY (manufacturer_id) REFERENCES public.manufacturers(id);


--
-- TOC entry 4957 (class 2606 OID 130743)
-- Name: products products_subcategory_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_subcategory_id_fkey FOREIGN KEY (subcategory_id) REFERENCES public.subcategories(id);


--
-- TOC entry 4958 (class 2606 OID 130767)
-- Name: stock_items stock_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_items
    ADD CONSTRAINT stock_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id);


--
-- TOC entry 4959 (class 2606 OID 130772)
-- Name: stock_items stock_items_size_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_items
    ADD CONSTRAINT stock_items_size_id_fkey FOREIGN KEY (size_id) REFERENCES public.sizes(id);


--
-- TOC entry 4955 (class 2606 OID 130701)
-- Name: subcategories subcategories_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id);


--
-- TOC entry 4954 (class 2606 OID 130646)
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id);


-- Completed on 2026-12-17 18:23:22

--
-- PostgreSQL database dump complete
--

\unrestrict XVIt9dGdXPaMXnG6U0heonguGUIADagdv5VstoSPOxrJ04BNEHANhZ0dRtyC9Jz

