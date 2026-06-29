--
-- PostgreSQL database dump
--

\restrict Ww4D9ggKgH3NR56GJvpvTHYjDYIcGrvCaAayqd1woWCtWgJGhvxn1hU0zlyIKlH

-- Dumped from database version 17.6 (Homebrew)
-- Dumped by pg_dump version 17.6 (Homebrew)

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
-- Name: administracion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.administracion (
    id_administracionad integer NOT NULL,
    nombread character varying(255) NOT NULL
);


ALTER TABLE public.administracion OWNER TO alex_ojitos;

--
-- Name: administracion_id_administracionad_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.administracion_id_administracionad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.administracion_id_administracionad_seq OWNER TO alex_ojitos;

--
-- Name: administracion_id_administracionad_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.administracion_id_administracionad_seq OWNED BY public.administracion.id_administracionad;


--
-- Name: alergenos; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.alergenos (
    id_alergeno integer NOT NULL,
    descripcion_alergeno character varying(255) NOT NULL,
    clasificacion_alergenosid_clasificacion_alergia integer NOT NULL
);


ALTER TABLE public.alergenos OWNER TO alex_ojitos;

--
-- Name: alergenos_id_alergeno_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.alergenos_id_alergeno_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alergenos_id_alergeno_seq OWNER TO alex_ojitos;

--
-- Name: alergenos_id_alergeno_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.alergenos_id_alergeno_seq OWNED BY public.alergenos.id_alergeno;


--
-- Name: area; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.area (
    id_area integer NOT NULL,
    nombre_area character varying(255) NOT NULL
);


ALTER TABLE public.area OWNER TO alex_ojitos;

--
-- Name: asentamiento; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.asentamiento (
    id_asentamiento integer NOT NULL,
    nombre_asentamiento character varying(255) NOT NULL,
    codigo_postal_asentamiento character varying(255) NOT NULL,
    entidad_federativaid_entidad integer NOT NULL,
    municipioid_municipio integer NOT NULL,
    tipo_asentamientoid_tipo_asentamiento integer NOT NULL
);


ALTER TABLE public.asentamiento OWNER TO alex_ojitos;

--
-- Name: asentamiento_id_asentamiento_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.asentamiento_id_asentamiento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asentamiento_id_asentamiento_seq OWNER TO alex_ojitos;

--
-- Name: asentamiento_id_asentamiento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.asentamiento_id_asentamiento_seq OWNED BY public.asentamiento.id_asentamiento;


--
-- Name: bitacora_paseo; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.bitacora_paseo (
    id_paseo integer NOT NULL,
    ruta_recorrida character varying(255) NOT NULL,
    kilometros numeric(19,2) NOT NULL,
    hora_inicio_paseo timestamp without time zone,
    hora_fin_paseo timestamp without time zone,
    observaciones_paseo character varying(255),
    orden_servicioid_orden integer NOT NULL
);


ALTER TABLE public.bitacora_paseo OWNER TO alex_ojitos;

--
-- Name: bitacora_paseo_id_paseo_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.bitacora_paseo_id_paseo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bitacora_paseo_id_paseo_seq OWNER TO alex_ojitos;

--
-- Name: bitacora_paseo_id_paseo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.bitacora_paseo_id_paseo_seq OWNED BY public.bitacora_paseo.id_paseo;


--
-- Name: clasificacion_alergenos; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.clasificacion_alergenos (
    id_clasificacion_alergia integer NOT NULL,
    nombre_clasificacion_alergia character varying(255) NOT NULL
);


ALTER TABLE public.clasificacion_alergenos OWNER TO alex_ojitos;

--
-- Name: clasificacion_alergenos_id_clasificacion_alergia_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.clasificacion_alergenos_id_clasificacion_alergia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clasificacion_alergenos_id_clasificacion_alergia_seq OWNER TO alex_ojitos;

--
-- Name: clasificacion_alergenos_id_clasificacion_alergia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.clasificacion_alergenos_id_clasificacion_alergia_seq OWNED BY public.clasificacion_alergenos.id_clasificacion_alergia;


--
-- Name: color_combinacion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.color_combinacion (
    id_color_combinacion integer NOT NULL,
    nombre_color_combinacion character varying(255) NOT NULL
);


ALTER TABLE public.color_combinacion OWNER TO alex_ojitos;

--
-- Name: color_combinacion_id_color_combinacion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.color_combinacion_id_color_combinacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.color_combinacion_id_color_combinacion_seq OWNER TO alex_ojitos;

--
-- Name: color_combinacion_id_color_combinacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.color_combinacion_id_color_combinacion_seq OWNED BY public.color_combinacion.id_color_combinacion;


--
-- Name: color_ojos; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.color_ojos (
    id_color_ojos integer NOT NULL,
    nombre_color_ojos character varying(255) NOT NULL
);


ALTER TABLE public.color_ojos OWNER TO alex_ojitos;

--
-- Name: color_ojos_id_color_ojos_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.color_ojos_id_color_ojos_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.color_ojos_id_color_ojos_seq OWNER TO alex_ojitos;

--
-- Name: color_ojos_id_color_ojos_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.color_ojos_id_color_ojos_seq OWNED BY public.color_ojos.id_color_ojos;


--
-- Name: color_principal; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.color_principal (
    id_color_principal integer NOT NULL,
    nombre_color_principal character varying(255) NOT NULL
);


ALTER TABLE public.color_principal OWNER TO alex_ojitos;

--
-- Name: color_principal_id_color_principal_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.color_principal_id_color_principal_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.color_principal_id_color_principal_seq OWNER TO alex_ojitos;

--
-- Name: color_principal_id_color_principal_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.color_principal_id_color_principal_seq OWNED BY public.color_principal.id_color_principal;


--
-- Name: compuesto; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.compuesto (
    id_compuesto integer NOT NULL,
    compuesto_activo character varying(255) NOT NULL
);


ALTER TABLE public.compuesto OWNER TO alex_ojitos;

--
-- Name: compuesto_id_compuesto_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.compuesto_id_compuesto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.compuesto_id_compuesto_seq OWNER TO alex_ojitos;

--
-- Name: compuesto_id_compuesto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.compuesto_id_compuesto_seq OWNED BY public.compuesto.id_compuesto;


--
-- Name: condicionespecial; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.condicionespecial (
    id_condicioncond integer NOT NULL,
    nombrecond character varying(255) NOT NULL
);


ALTER TABLE public.condicionespecial OWNER TO alex_ojitos;

--
-- Name: condicionespecial_id_condicioncond_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.condicionespecial_id_condicioncond_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.condicionespecial_id_condicioncond_seq OWNER TO alex_ojitos;

--
-- Name: condicionespecial_id_condicioncond_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.condicionespecial_id_condicioncond_seq OWNED BY public.condicionespecial.id_condicioncond;


--
-- Name: contacto_emergencia; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.contacto_emergencia (
    id_contemer integer NOT NULL,
    nombre_contemer character varying(255) NOT NULL,
    apellido_contemer character varying(255) NOT NULL,
    telefono_contemer character varying(255) NOT NULL,
    parentesco_contemer character varying(255) NOT NULL,
    duenoid_dueno integer NOT NULL
);


ALTER TABLE public.contacto_emergencia OWNER TO alex_ojitos;

--
-- Name: contacto_emergencia_id_contemer_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.contacto_emergencia_id_contemer_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contacto_emergencia_id_contemer_seq OWNER TO alex_ojitos;

--
-- Name: contacto_emergencia_id_contemer_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.contacto_emergencia_id_contemer_seq OWNED BY public.contacto_emergencia.id_contemer;


--
-- Name: contenido_paquete; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.contenido_paquete (
    id_contenido_paquete integer NOT NULL,
    cantidad integer NOT NULL,
    paquetesid_paquete integer NOT NULL,
    serviciosid_servicio integer NOT NULL,
    es_servicio_diario boolean NOT NULL
);


ALTER TABLE public.contenido_paquete OWNER TO alex_ojitos;

--
-- Name: contenido_paquete_id_contenido_paquete_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.contenido_paquete_id_contenido_paquete_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contenido_paquete_id_contenido_paquete_seq OWNER TO alex_ojitos;

--
-- Name: contenido_paquete_id_contenido_paquete_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.contenido_paquete_id_contenido_paquete_seq OWNED BY public.contenido_paquete.id_contenido_paquete;


--
-- Name: datos_facturacion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.datos_facturacion (
    id_datos_facturacion integer NOT NULL,
    rfc_fact character varying(255) NOT NULL,
    razon_social_fact character varying(255) NOT NULL,
    codigo_postal character varying(255) NOT NULL,
    regimen_fiscalclave_sat_regimen character varying(255) NOT NULL,
    duenoid_dueno integer NOT NULL,
    predeterminado_fact boolean NOT NULL
);


ALTER TABLE public.datos_facturacion OWNER TO alex_ojitos;

--
-- Name: datos_facturacion_id_datos_facturacion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.datos_facturacion_id_datos_facturacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.datos_facturacion_id_datos_facturacion_seq OWNER TO alex_ojitos;

--
-- Name: datos_facturacion_id_datos_facturacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.datos_facturacion_id_datos_facturacion_seq OWNED BY public.datos_facturacion.id_datos_facturacion;


--
-- Name: detalle_estancia; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.detalle_estancia (
    id_estancia integer NOT NULL,
    fecha_hora_entrada_real timestamp without time zone,
    fecha_hora_salida_real timestamp without time zone,
    reservacionid_reservacion integer NOT NULL,
    mascotaid_mascotamasc integer NOT NULL,
    habitacionid_habitacion integer NOT NULL
);


ALTER TABLE public.detalle_estancia OWNER TO alex_ojitos;

--
-- Name: detalle_estancia_id_estancia_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.detalle_estancia_id_estancia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.detalle_estancia_id_estancia_seq OWNER TO alex_ojitos;

--
-- Name: detalle_estancia_id_estancia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.detalle_estancia_id_estancia_seq OWNED BY public.detalle_estancia.id_estancia;


--
-- Name: direccion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.direccion (
    id_direccion integer NOT NULL,
    calle_direccion character varying(255) NOT NULL,
    num_ext_direccion character varying(255) NOT NULL,
    num_int_direccion character varying(255),
    referencias_direccion character varying(500),
    asentamientoid_asentamiento integer NOT NULL,
    principal_direccion boolean NOT NULL,
    alias_direccion character varying(255) NOT NULL,
    duenoid_dueno integer NOT NULL
);


ALTER TABLE public.direccion OWNER TO alex_ojitos;

--
-- Name: direccion_id_direccion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.direccion_id_direccion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.direccion_id_direccion_seq OWNER TO alex_ojitos;

--
-- Name: direccion_id_direccion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.direccion_id_direccion_seq OWNED BY public.direccion.id_direccion;


--
-- Name: dueno; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.dueno (
    id_dueno integer NOT NULL,
    nombre_dueno character varying(255) NOT NULL,
    apellido1_dueno character varying(255) NOT NULL,
    apellido2_dueno character varying(255),
    fechanac_dueno date NOT NULL,
    correo_dueno character varying(255) NOT NULL,
    url_foto_dueno character varying(500),
    permite_fotos_pub_dueno boolean NOT NULL,
    usuario_sistemaid_usuario_sistema integer NOT NULL,
    sexoid_sexo integer
);


ALTER TABLE public.dueno OWNER TO alex_ojitos;

--
-- Name: dueno_id_dueno_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.dueno_id_dueno_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dueno_id_dueno_seq OWNER TO alex_ojitos;

--
-- Name: dueno_id_dueno_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.dueno_id_dueno_seq OWNED BY public.dueno.id_dueno;


--
-- Name: empleado; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.empleado (
    id_empleado integer NOT NULL,
    nombre_empleado character varying(255) NOT NULL,
    rol_empleadoid_rol integer NOT NULL,
    sucursalid_sucursal integer NOT NULL,
    usuario_sistemaid_usuario_sistema integer NOT NULL,
    hora_entrada time without time zone DEFAULT '09:00:00'::time without time zone,
    hora_salida time without time zone DEFAULT '18:00:00'::time without time zone
);


ALTER TABLE public.empleado OWNER TO alex_ojitos;

--
-- Name: empleado_id_empleado_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.empleado_id_empleado_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.empleado_id_empleado_seq OWNER TO alex_ojitos;

--
-- Name: empleado_id_empleado_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.empleado_id_empleado_seq OWNED BY public.empleado.id_empleado;


--
-- Name: enfermedad; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.enfermedad (
    id_enfermedadenf integer NOT NULL,
    nombreenf character varying(255) NOT NULL,
    descripcion_enf character varying(255) NOT NULL,
    transmision_enf character varying(255) NOT NULL,
    tratamiento_enf character varying(255) NOT NULL,
    patogeno_enf character varying(255) NOT NULL,
    tipo_patogenoid_patogeno integer NOT NULL
);


ALTER TABLE public.enfermedad OWNER TO alex_ojitos;

--
-- Name: enfermedad_especie; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.enfermedad_especie (
    enfermedadid_enfermedadenf integer NOT NULL,
    especieid_especie integer NOT NULL
);


ALTER TABLE public.enfermedad_especie OWNER TO alex_ojitos;

--
-- Name: enfermedad_id_enfermedadenf_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.enfermedad_id_enfermedadenf_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enfermedad_id_enfermedadenf_seq OWNER TO alex_ojitos;

--
-- Name: enfermedad_id_enfermedadenf_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.enfermedad_id_enfermedadenf_seq OWNED BY public.enfermedad.id_enfermedadenf;


--
-- Name: entidad_federativa; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.entidad_federativa (
    id_entidad integer NOT NULL,
    entidad_federativa character varying(255) NOT NULL
);


ALTER TABLE public.entidad_federativa OWNER TO alex_ojitos;

--
-- Name: entidad_federativa_id_entidad_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.entidad_federativa_id_entidad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.entidad_federativa_id_entidad_seq OWNER TO alex_ojitos;

--
-- Name: entidad_federativa_id_entidad_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.entidad_federativa_id_entidad_seq OWNED BY public.entidad_federativa.id_entidad;


--
-- Name: especie; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.especie (
    id_especie integer NOT NULL,
    nombre_especie character varying(255) NOT NULL,
    grupo_animalid_grupo_animal integer NOT NULL
);


ALTER TABLE public.especie OWNER TO alex_ojitos;

--
-- Name: especie_id_especie_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.especie_id_especie_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.especie_id_especie_seq OWNER TO alex_ojitos;

--
-- Name: especie_id_especie_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.especie_id_especie_seq OWNED BY public.especie.id_especie;


--
-- Name: esquema; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.esquema (
    id_esquemaesq integer NOT NULL,
    id_vacunavac integer NOT NULL,
    id_estadoestado integer NOT NULL,
    edadprimeraaplicesq numeric(4,2),
    numerodosisprimeraaplicesq numeric(2,0),
    frecuenciadosisprimeraplicesq character varying(255),
    intervalodosisprimeraplicesq numeric(2,0),
    edadrefuerzoesq numeric(4,2),
    numerodosisrefuerzoesq numeric(2,0),
    frecuenciadosisrefuerzoesq character varying(255),
    intervalodosisrefuerzoesq numeric(2,0),
    especieid_especie integer
);


ALTER TABLE public.esquema OWNER TO alex_ojitos;

--
-- Name: esquema_id_esquemaesq_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.esquema_id_esquemaesq_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.esquema_id_esquemaesq_seq OWNER TO alex_ojitos;

--
-- Name: esquema_id_esquemaesq_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.esquema_id_esquemaesq_seq OWNED BY public.esquema.id_esquemaesq;


--
-- Name: estado; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.estado (
    id_estadoestado integer NOT NULL,
    nombreestado character varying(255) NOT NULL
);


ALTER TABLE public.estado OWNER TO alex_ojitos;

--
-- Name: estado_id_estadoestado_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.estado_id_estadoestado_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estado_id_estadoestado_seq OWNER TO alex_ojitos;

--
-- Name: estado_id_estadoestado_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.estado_id_estadoestado_seq OWNED BY public.estado.id_estadoestado;


--
-- Name: estado_pago; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.estado_pago (
    id_estado_pago integer NOT NULL,
    nombre_estado_pago character varying(255) NOT NULL
);


ALTER TABLE public.estado_pago OWNER TO alex_ojitos;

--
-- Name: estado_pago_id_estado_pago_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.estado_pago_id_estado_pago_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estado_pago_id_estado_pago_seq OWNER TO alex_ojitos;

--
-- Name: estado_pago_id_estado_pago_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.estado_pago_id_estado_pago_seq OWNED BY public.estado_pago.id_estado_pago;


--
-- Name: estado_reservacion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.estado_reservacion (
    id_estado_reservacion integer NOT NULL,
    nombre_estado_reservacion character varying(255) NOT NULL
);


ALTER TABLE public.estado_reservacion OWNER TO alex_ojitos;

--
-- Name: estado_reservacion_id_estado_reservacion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.estado_reservacion_id_estado_reservacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estado_reservacion_id_estado_reservacion_seq OWNER TO alex_ojitos;

--
-- Name: estado_reservacion_id_estado_reservacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.estado_reservacion_id_estado_reservacion_seq OWNED BY public.estado_reservacion.id_estado_reservacion;


--
-- Name: estado_servicio; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.estado_servicio (
    id_estado_servicio integer NOT NULL,
    nombre_estado_servicio character varying(255) NOT NULL
);


ALTER TABLE public.estado_servicio OWNER TO alex_ojitos;

--
-- Name: estado_servicio_id_estado_servicio_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.estado_servicio_id_estado_servicio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estado_servicio_id_estado_servicio_seq OWNER TO alex_ojitos;

--
-- Name: estado_servicio_id_estado_servicio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.estado_servicio_id_estado_servicio_seq OWNED BY public.estado_servicio.id_estado_servicio;


--
-- Name: estandares_iso; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.estandares_iso (
    id_estandar integer NOT NULL,
    codigo_estandar character varying(255) NOT NULL
);


ALTER TABLE public.estandares_iso OWNER TO alex_ojitos;

--
-- Name: estandares_iso_id_estandar_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.estandares_iso_id_estandar_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estandares_iso_id_estandar_seq OWNER TO alex_ojitos;

--
-- Name: estandares_iso_id_estandar_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.estandares_iso_id_estandar_seq OWNED BY public.estandares_iso.id_estandar;


--
-- Name: grupo; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.grupo (
    id_grupo integer NOT NULL,
    nombre_grupo character varying(255) NOT NULL
);


ALTER TABLE public.grupo OWNER TO alex_ojitos;

--
-- Name: grupo_animal; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.grupo_animal (
    id_grupo_animal integer NOT NULL,
    nombre_grupo_animal character varying(255) NOT NULL
);


ALTER TABLE public.grupo_animal OWNER TO alex_ojitos;

--
-- Name: grupo_animal_id_grupo_animal_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.grupo_animal_id_grupo_animal_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.grupo_animal_id_grupo_animal_seq OWNER TO alex_ojitos;

--
-- Name: grupo_animal_id_grupo_animal_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.grupo_animal_id_grupo_animal_seq OWNED BY public.grupo_animal.id_grupo_animal;


--
-- Name: grupo_id_grupo_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.grupo_id_grupo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.grupo_id_grupo_seq OWNER TO alex_ojitos;

--
-- Name: grupo_id_grupo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.grupo_id_grupo_seq OWNED BY public.grupo.id_grupo;


--
-- Name: habitacion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.habitacion (
    id_habitacion integer NOT NULL,
    numero_habitacion character varying(255) NOT NULL,
    disponibilidad character varying(255) NOT NULL,
    tipos_habitacionid_tipo_habitacion integer NOT NULL,
    sucursalid_sucursal integer NOT NULL
);


ALTER TABLE public.habitacion OWNER TO alex_ojitos;

--
-- Name: habitacion_id_habitacion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.habitacion_id_habitacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.habitacion_id_habitacion_seq OWNER TO alex_ojitos;

--
-- Name: habitacion_id_habitacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.habitacion_id_habitacion_seq OWNED BY public.habitacion.id_habitacion;


--
-- Name: laboratorio; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.laboratorio (
    id_laboratorio integer NOT NULL,
    razon_social_laboratorio character varying(255) NOT NULL
);


ALTER TABLE public.laboratorio OWNER TO alex_ojitos;

--
-- Name: laboratorio_id_laboratorio_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.laboratorio_id_laboratorio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.laboratorio_id_laboratorio_seq OWNER TO alex_ojitos;

--
-- Name: laboratorio_id_laboratorio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.laboratorio_id_laboratorio_seq OWNED BY public.laboratorio.id_laboratorio;


--
-- Name: mascota; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.mascota (
    id_mascotamasc integer NOT NULL,
    nombremasc character varying(255) NOT NULL,
    url_foto_masc character varying(500),
    ruac_masc character varying(255),
    duenoid_dueno integer NOT NULL,
    especieid_especie integer NOT NULL,
    color_ojosid_color_ojos integer NOT NULL,
    color_principalid_color_principal integer NOT NULL,
    color_combinacionid_color_combinacion integer NOT NULL,
    mascota_funcionid_mascota_funcion integer NOT NULL,
    mascota_llegoid_mascota_llego integer NOT NULL,
    mascota_patron_pelajeid_mascota_patron integer NOT NULL,
    mascota_tipoid_mascota_tipo integer NOT NULL,
    mascota_identificadorid_mascota_identificador integer,
    codigo_chip character varying(255),
    mascota_chipsid_chip integer,
    tiene_alergias boolean NOT NULL,
    tiene_enfermedades boolean NOT NULL,
    sexo_mascotaid_sexo_mascota integer,
    razaid_raza integer,
    fecha_nacimiento date
);


ALTER TABLE public.mascota OWNER TO alex_ojitos;

--
-- Name: mascota_alergia; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.mascota_alergia (
    id_mascota_alergia integer NOT NULL,
    reaccion_observada character varying(255) NOT NULL,
    mascotaid_mascotamasc integer NOT NULL,
    alergenosid_alergeno integer NOT NULL,
    severidadid_severidad integer
);


ALTER TABLE public.mascota_alergia OWNER TO alex_ojitos;

--
-- Name: mascota_alergia_id_mascota_alergia_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.mascota_alergia_id_mascota_alergia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mascota_alergia_id_mascota_alergia_seq OWNER TO alex_ojitos;

--
-- Name: mascota_alergia_id_mascota_alergia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.mascota_alergia_id_mascota_alergia_seq OWNED BY public.mascota_alergia.id_mascota_alergia;


--
-- Name: mascota_chips; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.mascota_chips (
    id_chip integer NOT NULL,
    frecuencia_khz character varying(255) NOT NULL,
    rango_lectura_cm integer NOT NULL,
    descripcion_chip character varying(500) NOT NULL,
    estandares_isoid_estandar integer NOT NULL,
    tipo_chipid_tipo_chip integer NOT NULL,
    grupo_animalid_grupo_animal integer NOT NULL
);


ALTER TABLE public.mascota_chips OWNER TO alex_ojitos;

--
-- Name: mascota_chips_id_chip_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.mascota_chips_id_chip_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mascota_chips_id_chip_seq OWNER TO alex_ojitos;

--
-- Name: mascota_chips_id_chip_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.mascota_chips_id_chip_seq OWNED BY public.mascota_chips.id_chip;


--
-- Name: mascota_enfermedad; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.mascota_enfermedad (
    id_mascota_enfermedad integer NOT NULL,
    cronica boolean NOT NULL,
    fecha_diagnostico date NOT NULL,
    tratamiento_actual character varying(255) NOT NULL,
    mascotaid_mascotamasc integer NOT NULL,
    enfermedadid_enfermedadenf integer NOT NULL
);


ALTER TABLE public.mascota_enfermedad OWNER TO alex_ojitos;

--
-- Name: mascota_enfermedad_id_mascota_enfermedad_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.mascota_enfermedad_id_mascota_enfermedad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mascota_enfermedad_id_mascota_enfermedad_seq OWNER TO alex_ojitos;

--
-- Name: mascota_enfermedad_id_mascota_enfermedad_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.mascota_enfermedad_id_mascota_enfermedad_seq OWNED BY public.mascota_enfermedad.id_mascota_enfermedad;


--
-- Name: mascota_funcion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.mascota_funcion (
    id_mascota_funcion integer NOT NULL,
    nombre_mascota_funcion character varying(255) NOT NULL
);


ALTER TABLE public.mascota_funcion OWNER TO alex_ojitos;

--
-- Name: mascota_funcion_id_mascota_funcion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.mascota_funcion_id_mascota_funcion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mascota_funcion_id_mascota_funcion_seq OWNER TO alex_ojitos;

--
-- Name: mascota_funcion_id_mascota_funcion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.mascota_funcion_id_mascota_funcion_seq OWNED BY public.mascota_funcion.id_mascota_funcion;


--
-- Name: mascota_id_mascotamasc_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.mascota_id_mascotamasc_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mascota_id_mascotamasc_seq OWNER TO alex_ojitos;

--
-- Name: mascota_id_mascotamasc_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.mascota_id_mascotamasc_seq OWNED BY public.mascota.id_mascotamasc;


--
-- Name: mascota_identificador; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.mascota_identificador (
    id_mascota_identificador integer NOT NULL,
    nombre_mascota_identificador character varying(255) NOT NULL
);


ALTER TABLE public.mascota_identificador OWNER TO alex_ojitos;

--
-- Name: mascota_identificador_id_mascota_identificador_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.mascota_identificador_id_mascota_identificador_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mascota_identificador_id_mascota_identificador_seq OWNER TO alex_ojitos;

--
-- Name: mascota_identificador_id_mascota_identificador_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.mascota_identificador_id_mascota_identificador_seq OWNED BY public.mascota_identificador.id_mascota_identificador;


--
-- Name: mascota_llego; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.mascota_llego (
    id_mascota_llego integer NOT NULL,
    nombre_mascota_llego character varying(255) NOT NULL
);


ALTER TABLE public.mascota_llego OWNER TO alex_ojitos;

--
-- Name: mascota_llego_id_mascota_llego_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.mascota_llego_id_mascota_llego_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mascota_llego_id_mascota_llego_seq OWNER TO alex_ojitos;

--
-- Name: mascota_llego_id_mascota_llego_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.mascota_llego_id_mascota_llego_seq OWNED BY public.mascota_llego.id_mascota_llego;


--
-- Name: mascota_patron_pelaje; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.mascota_patron_pelaje (
    id_mascota_patron integer NOT NULL,
    nombre_mascota_patron character varying(255) NOT NULL
);


ALTER TABLE public.mascota_patron_pelaje OWNER TO alex_ojitos;

--
-- Name: mascota_patron_pelaje_id_mascota_patron_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.mascota_patron_pelaje_id_mascota_patron_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mascota_patron_pelaje_id_mascota_patron_seq OWNER TO alex_ojitos;

--
-- Name: mascota_patron_pelaje_id_mascota_patron_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.mascota_patron_pelaje_id_mascota_patron_seq OWNED BY public.mascota_patron_pelaje.id_mascota_patron;


--
-- Name: mascota_tipo; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.mascota_tipo (
    id_mascota_tipo integer NOT NULL,
    nombre_mascota_tipo character varying(255) NOT NULL
);


ALTER TABLE public.mascota_tipo OWNER TO alex_ojitos;

--
-- Name: mascota_tipo_id_mascota_tipo_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.mascota_tipo_id_mascota_tipo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mascota_tipo_id_mascota_tipo_seq OWNER TO alex_ojitos;

--
-- Name: mascota_tipo_id_mascota_tipo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.mascota_tipo_id_mascota_tipo_seq OWNED BY public.mascota_tipo.id_mascota_tipo;


--
-- Name: medicamento; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.medicamento (
    id_medicamento integer NOT NULL,
    numero_registro_medicamento character varying(255) NOT NULL,
    laboratorioid_laboratorio integer NOT NULL,
    productomid_productom integer NOT NULL,
    compuestoid_compuesto integer NOT NULL
);


ALTER TABLE public.medicamento OWNER TO alex_ojitos;

--
-- Name: medicamento_id_medicamento_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.medicamento_id_medicamento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.medicamento_id_medicamento_seq OWNER TO alex_ojitos;

--
-- Name: medicamento_id_medicamento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.medicamento_id_medicamento_seq OWNED BY public.medicamento.id_medicamento;


--
-- Name: metodo_pago; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.metodo_pago (
    id_metodo_pago integer NOT NULL,
    nombre_metodo_pago character varying(255) NOT NULL,
    visible_para_cliente boolean DEFAULT true
);


ALTER TABLE public.metodo_pago OWNER TO alex_ojitos;

--
-- Name: metodo_pago_id_metodo_pago_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.metodo_pago_id_metodo_pago_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.metodo_pago_id_metodo_pago_seq OWNER TO alex_ojitos;

--
-- Name: metodo_pago_id_metodo_pago_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.metodo_pago_id_metodo_pago_seq OWNED BY public.metodo_pago.id_metodo_pago;


--
-- Name: municipio; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.municipio (
    id_municipio integer NOT NULL,
    municipio character varying(255) NOT NULL
);


ALTER TABLE public.municipio OWNER TO alex_ojitos;

--
-- Name: municipio_id_municipio_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.municipio_id_municipio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.municipio_id_municipio_seq OWNER TO alex_ojitos;

--
-- Name: municipio_id_municipio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.municipio_id_municipio_seq OWNED BY public.municipio.id_municipio;


--
-- Name: orden_servicio; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.orden_servicio (
    id_orden integer NOT NULL,
    fecha_hora_programada timestamp without time zone,
    fecha_hora_realizacion timestamp without time zone,
    precio_cobrado numeric(19,2) NOT NULL,
    estado_servicioid_estado_servicio integer NOT NULL,
    empleadoid_empleado integer,
    serviciosid_servicio integer,
    paquetesid_paquete integer,
    detalle_estanciaid_estancia integer,
    reservacionid_reservacion integer
);


ALTER TABLE public.orden_servicio OWNER TO alex_ojitos;

--
-- Name: orden_servicio_id_orden_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.orden_servicio_id_orden_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orden_servicio_id_orden_seq OWNER TO alex_ojitos;

--
-- Name: orden_servicio_id_orden_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.orden_servicio_id_orden_seq OWNED BY public.orden_servicio.id_orden;


--
-- Name: paquetes; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.paquetes (
    id_paquete integer NOT NULL,
    nombre_paquete character varying(255) NOT NULL,
    precio_paquete numeric(19,2) NOT NULL,
    descripcion_paquete text NOT NULL,
    tipos_habitacionid_tipo_habitacion integer
);


ALTER TABLE public.paquetes OWNER TO alex_ojitos;

--
-- Name: paquetes_id_paquete_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.paquetes_id_paquete_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.paquetes_id_paquete_seq OWNER TO alex_ojitos;

--
-- Name: paquetes_id_paquete_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.paquetes_id_paquete_seq OWNED BY public.paquetes.id_paquete;


--
-- Name: productom; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.productom (
    id_productom integer NOT NULL,
    nombre_productom character varying(255) NOT NULL
);


ALTER TABLE public.productom OWNER TO alex_ojitos;

--
-- Name: productom_id_productom_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.productom_id_productom_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.productom_id_productom_seq OWNER TO alex_ojitos;

--
-- Name: productom_id_productom_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.productom_id_productom_seq OWNED BY public.productom.id_productom;


--
-- Name: raza; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.raza (
    id_raza integer NOT NULL,
    nombre_raza character varying(255) NOT NULL,
    especieid_especie integer NOT NULL,
    grupoid_grupo integer NOT NULL
);


ALTER TABLE public.raza OWNER TO alex_ojitos;

--
-- Name: raza_id_raza_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.raza_id_raza_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.raza_id_raza_seq OWNER TO alex_ojitos;

--
-- Name: raza_id_raza_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.raza_id_raza_seq OWNED BY public.raza.id_raza;


--
-- Name: regimen_fiscal; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.regimen_fiscal (
    clave_sat_regimen character varying(255) NOT NULL,
    descripcion_regimen character varying(255) NOT NULL
);


ALTER TABLE public.regimen_fiscal OWNER TO alex_ojitos;

--
-- Name: regimen_fiscal_uso_cfdi; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.regimen_fiscal_uso_cfdi (
    regimen_fiscalclave_sat_regimen character varying(255) NOT NULL,
    uso_cfdiclave_sat_cfdi character varying(255) NOT NULL
);


ALTER TABLE public.regimen_fiscal_uso_cfdi OWNER TO alex_ojitos;

--
-- Name: registro_alimentacion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.registro_alimentacion (
    id_alimentacion integer NOT NULL,
    fecha_hora_alimentacion timestamp without time zone NOT NULL,
    observaciones_alimentacion character varying(255),
    detalle_estanciaid_estancia integer NOT NULL,
    empleadoid_empleado integer NOT NULL,
    tipo_alimentoid_tipo_alimento integer NOT NULL
);


ALTER TABLE public.registro_alimentacion OWNER TO alex_ojitos;

--
-- Name: registro_alimentacion_id_alimentacion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.registro_alimentacion_id_alimentacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.registro_alimentacion_id_alimentacion_seq OWNER TO alex_ojitos;

--
-- Name: registro_alimentacion_id_alimentacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.registro_alimentacion_id_alimentacion_seq OWNED BY public.registro_alimentacion.id_alimentacion;


--
-- Name: registro_limpieza; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.registro_limpieza (
    id_limpieza integer NOT NULL,
    fecha_hora_limpieza timestamp without time zone NOT NULL,
    observaciones_limpieza character varying(255),
    habitacionid_habitacion integer NOT NULL,
    empleadoid_empleado integer NOT NULL
);


ALTER TABLE public.registro_limpieza OWNER TO alex_ojitos;

--
-- Name: registro_limpieza_id_limpieza_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.registro_limpieza_id_limpieza_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.registro_limpieza_id_limpieza_seq OWNER TO alex_ojitos;

--
-- Name: registro_limpieza_id_limpieza_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.registro_limpieza_id_limpieza_seq OWNED BY public.registro_limpieza.id_limpieza;


--
-- Name: registro_vacunacion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.registro_vacunacion (
    id_registro_vacunacion integer NOT NULL,
    fecha_aplicacion date NOT NULL,
    mascotaid_mascotamasc integer NOT NULL,
    vacunaid_vacunavac integer NOT NULL,
    numero_dosis integer NOT NULL,
    es_primera_aplicacion boolean NOT NULL,
    fecha_vencimiento date GENERATED ALWAYS AS ((fecha_aplicacion + '1 year'::interval)) STORED
);


ALTER TABLE public.registro_vacunacion OWNER TO alex_ojitos;

--
-- Name: registro_vacunacion_id_registro_vacunacion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.registro_vacunacion_id_registro_vacunacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.registro_vacunacion_id_registro_vacunacion_seq OWNER TO alex_ojitos;

--
-- Name: registro_vacunacion_id_registro_vacunacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.registro_vacunacion_id_registro_vacunacion_seq OWNED BY public.registro_vacunacion.id_registro_vacunacion;


--
-- Name: reservacion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.reservacion (
    id_reservacion integer NOT NULL,
    fecha_solicitud timestamp without time zone NOT NULL,
    fecha_checkin date NOT NULL,
    fecha_checkout date NOT NULL,
    estado_reservacionid_estado_reservacion integer NOT NULL,
    duenoid_dueno integer NOT NULL,
    monto_total numeric(19,2) NOT NULL,
    monto_pagado numeric(19,2),
    metodo_pagoid_metodo_pago integer NOT NULL,
    estado_pagoid_estado_pago integer NOT NULL,
    sucursalid_sucursal integer NOT NULL
);


ALTER TABLE public.reservacion OWNER TO alex_ojitos;

--
-- Name: reservacion_id_reservacion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.reservacion_id_reservacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reservacion_id_reservacion_seq OWNER TO alex_ojitos;

--
-- Name: reservacion_id_reservacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.reservacion_id_reservacion_seq OWNED BY public.reservacion.id_reservacion;


--
-- Name: revision_ingreso; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.revision_ingreso (
    id_revision integer NOT NULL,
    condicion_fisica character varying(255) NOT NULL,
    tiene_parasitos boolean NOT NULL,
    vacunacion_completa boolean NOT NULL,
    aprueba_ingreso boolean NOT NULL,
    detalle_estanciaid_estancia integer NOT NULL,
    empleadoid_empleado integer NOT NULL
);


ALTER TABLE public.revision_ingreso OWNER TO alex_ojitos;

--
-- Name: revision_ingreso_id_revision_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.revision_ingreso_id_revision_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.revision_ingreso_id_revision_seq OWNER TO alex_ojitos;

--
-- Name: revision_ingreso_id_revision_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.revision_ingreso_id_revision_seq OWNED BY public.revision_ingreso.id_revision;


--
-- Name: rol_empleado; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.rol_empleado (
    id_rol integer NOT NULL,
    nombre_rol character varying(255) NOT NULL
);


ALTER TABLE public.rol_empleado OWNER TO alex_ojitos;

--
-- Name: rol_empleado_id_rol_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.rol_empleado_id_rol_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rol_empleado_id_rol_seq OWNER TO alex_ojitos;

--
-- Name: rol_empleado_id_rol_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.rol_empleado_id_rol_seq OWNED BY public.rol_empleado.id_rol;


--
-- Name: rol_sistema; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.rol_sistema (
    id_rol_sistema integer NOT NULL,
    nombre_rol character varying(255) NOT NULL
);


ALTER TABLE public.rol_sistema OWNER TO alex_ojitos;

--
-- Name: rol_sistema_id_rol_sistema_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.rol_sistema_id_rol_sistema_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rol_sistema_id_rol_sistema_seq OWNER TO alex_ojitos;

--
-- Name: rol_sistema_id_rol_sistema_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.rol_sistema_id_rol_sistema_seq OWNED BY public.rol_sistema.id_rol_sistema;


--
-- Name: servicios; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.servicios (
    id_servicio integer NOT NULL,
    nombre_servicio character varying(255) NOT NULL,
    precio_unitario numeric(19,2) NOT NULL,
    requiere_agenda boolean NOT NULL,
    areaid_area integer
);


ALTER TABLE public.servicios OWNER TO alex_ojitos;

--
-- Name: servicios_id_servicio_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.servicios_id_servicio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.servicios_id_servicio_seq OWNER TO alex_ojitos;

--
-- Name: servicios_id_servicio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.servicios_id_servicio_seq OWNED BY public.servicios.id_servicio;


--
-- Name: severidad; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.severidad (
    id_severidad integer NOT NULL,
    categoria_severidad character varying(50) NOT NULL
);


ALTER TABLE public.severidad OWNER TO alex_ojitos;

--
-- Name: sexo; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.sexo (
    id_sexo integer NOT NULL,
    nombre_sexo character varying(20) NOT NULL
);


ALTER TABLE public.sexo OWNER TO alex_ojitos;

--
-- Name: sexo_mascota; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.sexo_mascota (
    id_sexo_mascota integer NOT NULL,
    descripcion_sexo character varying(20) NOT NULL
);


ALTER TABLE public.sexo_mascota OWNER TO alex_ojitos;

--
-- Name: sucursal; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.sucursal (
    id_sucursal integer NOT NULL,
    nombre_sucursal character varying(255) NOT NULL,
    direccion_sucursal character varying(255) NOT NULL,
    telefono_sucursal character varying(255) NOT NULL
);


ALTER TABLE public.sucursal OWNER TO alex_ojitos;

--
-- Name: sucursal_id_sucursal_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.sucursal_id_sucursal_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sucursal_id_sucursal_seq OWNER TO alex_ojitos;

--
-- Name: sucursal_id_sucursal_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.sucursal_id_sucursal_seq OWNED BY public.sucursal.id_sucursal;


--
-- Name: tamano; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.tamano (
    id_tamano integer NOT NULL,
    categoria_tamano character varying(255) NOT NULL
);


ALTER TABLE public.tamano OWNER TO alex_ojitos;

--
-- Name: tamano_id_tamano_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.tamano_id_tamano_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tamano_id_tamano_seq OWNER TO alex_ojitos;

--
-- Name: tamano_id_tamano_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.tamano_id_tamano_seq OWNED BY public.tamano.id_tamano;


--
-- Name: tamano_raza; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.tamano_raza (
    tamanoid_tamano integer NOT NULL,
    razaid_raza integer NOT NULL
);


ALTER TABLE public.tamano_raza OWNER TO alex_ojitos;

--
-- Name: telefono; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.telefono (
    id_telefono integer NOT NULL,
    num_telefono character varying(255) NOT NULL,
    duenoid_dueno integer NOT NULL
);


ALTER TABLE public.telefono OWNER TO alex_ojitos;

--
-- Name: telefono_id_telefono_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.telefono_id_telefono_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.telefono_id_telefono_seq OWNER TO alex_ojitos;

--
-- Name: telefono_id_telefono_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.telefono_id_telefono_seq OWNED BY public.telefono.id_telefono;


--
-- Name: tipo_alimento; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.tipo_alimento (
    id_tipo_alimento integer NOT NULL,
    nombre_tipo_alimento character varying(255) NOT NULL
);


ALTER TABLE public.tipo_alimento OWNER TO alex_ojitos;

--
-- Name: tipo_alimento_id_tipo_alimento_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.tipo_alimento_id_tipo_alimento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipo_alimento_id_tipo_alimento_seq OWNER TO alex_ojitos;

--
-- Name: tipo_alimento_id_tipo_alimento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.tipo_alimento_id_tipo_alimento_seq OWNED BY public.tipo_alimento.id_tipo_alimento;


--
-- Name: tipo_asentamiento; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.tipo_asentamiento (
    id_tipo_asentamiento integer NOT NULL,
    tipo_asentamiento character varying(255) NOT NULL
);


ALTER TABLE public.tipo_asentamiento OWNER TO alex_ojitos;

--
-- Name: tipo_asentamiento_id_tipo_asentamiento_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.tipo_asentamiento_id_tipo_asentamiento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipo_asentamiento_id_tipo_asentamiento_seq OWNER TO alex_ojitos;

--
-- Name: tipo_asentamiento_id_tipo_asentamiento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.tipo_asentamiento_id_tipo_asentamiento_seq OWNED BY public.tipo_asentamiento.id_tipo_asentamiento;


--
-- Name: tipo_chip; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.tipo_chip (
    id_tipo_chip integer NOT NULL,
    nombre_tipo_chip character varying(255) NOT NULL
);


ALTER TABLE public.tipo_chip OWNER TO alex_ojitos;

--
-- Name: tipo_chip_id_tipo_chip_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.tipo_chip_id_tipo_chip_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipo_chip_id_tipo_chip_seq OWNER TO alex_ojitos;

--
-- Name: tipo_chip_id_tipo_chip_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.tipo_chip_id_tipo_chip_seq OWNED BY public.tipo_chip.id_tipo_chip;


--
-- Name: tipo_patogeno; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.tipo_patogeno (
    id_patogeno integer NOT NULL,
    nombre_patogeno character varying(255) NOT NULL
);


ALTER TABLE public.tipo_patogeno OWNER TO alex_ojitos;

--
-- Name: tipo_patogeno_id_patogeno_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.tipo_patogeno_id_patogeno_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipo_patogeno_id_patogeno_seq OWNER TO alex_ojitos;

--
-- Name: tipo_patogeno_id_patogeno_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.tipo_patogeno_id_patogeno_seq OWNED BY public.tipo_patogeno.id_patogeno;


--
-- Name: tipo_vacuna; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.tipo_vacuna (
    id_tipotipo integer NOT NULL,
    tipo_vacunatipo character varying(255) NOT NULL
);


ALTER TABLE public.tipo_vacuna OWNER TO alex_ojitos;

--
-- Name: tipo_vacuna_id_tipotipo_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.tipo_vacuna_id_tipotipo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipo_vacuna_id_tipotipo_seq OWNER TO alex_ojitos;

--
-- Name: tipo_vacuna_id_tipotipo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.tipo_vacuna_id_tipotipo_seq OWNED BY public.tipo_vacuna.id_tipotipo;


--
-- Name: tipos_habitacion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.tipos_habitacion (
    id_tipo_habitacion integer NOT NULL,
    nombre_tipo_habitacion character varying(255) NOT NULL,
    precio_base_noche numeric(19,2) NOT NULL,
    capacidad_max integer NOT NULL,
    descripcion_tipo_habitacion character varying(255) NOT NULL,
    especieid_especie integer NOT NULL
);


ALTER TABLE public.tipos_habitacion OWNER TO alex_ojitos;

--
-- Name: tipos_habitacion_id_tipo_habitacion_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.tipos_habitacion_id_tipo_habitacion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipos_habitacion_id_tipo_habitacion_seq OWNER TO alex_ojitos;

--
-- Name: tipos_habitacion_id_tipo_habitacion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.tipos_habitacion_id_tipo_habitacion_seq OWNED BY public.tipos_habitacion.id_tipo_habitacion;


--
-- Name: tratamiento; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.tratamiento (
    id_tratamiento integer NOT NULL,
    dosis_tratamiento character varying(255) NOT NULL,
    frecuencia_tratamiento character varying(255) NOT NULL,
    fecha_inicio_tratamiento date NOT NULL,
    fecha_fin_tratamiento date,
    proporcionado_por_dueno boolean NOT NULL,
    cantidad_recibida integer,
    cantidad_restante integer,
    mascotaid_mascotamasc integer NOT NULL,
    medicamentoid_medicamento integer NOT NULL
);


ALTER TABLE public.tratamiento OWNER TO alex_ojitos;

--
-- Name: tratamiento_id_tratamiento_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.tratamiento_id_tratamiento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tratamiento_id_tratamiento_seq OWNER TO alex_ojitos;

--
-- Name: tratamiento_id_tratamiento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.tratamiento_id_tratamiento_seq OWNED BY public.tratamiento.id_tratamiento;


--
-- Name: uso_cfdi; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.uso_cfdi (
    clave_sat_cfdi character varying(255) NOT NULL,
    descripcion_cfdi character varying(255) NOT NULL,
    aplica_fisica_cfdi boolean NOT NULL,
    aplica_moral_cfdi boolean NOT NULL
);


ALTER TABLE public.uso_cfdi OWNER TO alex_ojitos;

--
-- Name: usuario_sistema; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.usuario_sistema (
    id_usuario_sistema integer NOT NULL,
    correo_usuario character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    activo boolean NOT NULL,
    rol_sistemaid_rol_sistema integer NOT NULL
);


ALTER TABLE public.usuario_sistema OWNER TO alex_ojitos;

--
-- Name: usuario_sistema_id_usuario_sistema_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.usuario_sistema_id_usuario_sistema_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_sistema_id_usuario_sistema_seq OWNER TO alex_ojitos;

--
-- Name: usuario_sistema_id_usuario_sistema_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.usuario_sistema_id_usuario_sistema_seq OWNED BY public.usuario_sistema.id_usuario_sistema;


--
-- Name: vacuna; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.vacuna (
    id_vacunavac integer NOT NULL,
    nombrevac character varying(255) NOT NULL,
    escencialvac boolean NOT NULL,
    recomendadavac boolean NOT NULL,
    esquemacontinuovac boolean,
    condicionespecialid_condicioncond integer
);


ALTER TABLE public.vacuna OWNER TO alex_ojitos;

--
-- Name: vacuna_administracion; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.vacuna_administracion (
    vacunaid_vacunavac integer NOT NULL,
    administracionid_administracionad integer NOT NULL
);


ALTER TABLE public.vacuna_administracion OWNER TO alex_ojitos;

--
-- Name: vacuna_enfermedad; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.vacuna_enfermedad (
    vacunaid_vacunavac integer NOT NULL,
    enfermedadid_enfermedadenf integer NOT NULL
);


ALTER TABLE public.vacuna_enfermedad OWNER TO alex_ojitos;

--
-- Name: vacuna_id_vacunavac_seq; Type: SEQUENCE; Schema: public; Owner: alex_ojitos
--

CREATE SEQUENCE public.vacuna_id_vacunavac_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vacuna_id_vacunavac_seq OWNER TO alex_ojitos;

--
-- Name: vacuna_id_vacunavac_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: alex_ojitos
--

ALTER SEQUENCE public.vacuna_id_vacunavac_seq OWNED BY public.vacuna.id_vacunavac;


--
-- Name: vacuna_tipo_vacuna; Type: TABLE; Schema: public; Owner: alex_ojitos
--

CREATE TABLE public.vacuna_tipo_vacuna (
    vacunaid_vacunavac integer NOT NULL,
    tipo_vacunaid_tipotipo integer NOT NULL
);


ALTER TABLE public.vacuna_tipo_vacuna OWNER TO alex_ojitos;

--
-- Name: administracion id_administracionad; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.administracion ALTER COLUMN id_administracionad SET DEFAULT nextval('public.administracion_id_administracionad_seq'::regclass);


--
-- Name: alergenos id_alergeno; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.alergenos ALTER COLUMN id_alergeno SET DEFAULT nextval('public.alergenos_id_alergeno_seq'::regclass);


--
-- Name: asentamiento id_asentamiento; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.asentamiento ALTER COLUMN id_asentamiento SET DEFAULT nextval('public.asentamiento_id_asentamiento_seq'::regclass);


--
-- Name: bitacora_paseo id_paseo; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.bitacora_paseo ALTER COLUMN id_paseo SET DEFAULT nextval('public.bitacora_paseo_id_paseo_seq'::regclass);


--
-- Name: clasificacion_alergenos id_clasificacion_alergia; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.clasificacion_alergenos ALTER COLUMN id_clasificacion_alergia SET DEFAULT nextval('public.clasificacion_alergenos_id_clasificacion_alergia_seq'::regclass);


--
-- Name: color_combinacion id_color_combinacion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.color_combinacion ALTER COLUMN id_color_combinacion SET DEFAULT nextval('public.color_combinacion_id_color_combinacion_seq'::regclass);


--
-- Name: color_ojos id_color_ojos; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.color_ojos ALTER COLUMN id_color_ojos SET DEFAULT nextval('public.color_ojos_id_color_ojos_seq'::regclass);


--
-- Name: color_principal id_color_principal; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.color_principal ALTER COLUMN id_color_principal SET DEFAULT nextval('public.color_principal_id_color_principal_seq'::regclass);


--
-- Name: compuesto id_compuesto; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.compuesto ALTER COLUMN id_compuesto SET DEFAULT nextval('public.compuesto_id_compuesto_seq'::regclass);


--
-- Name: condicionespecial id_condicioncond; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.condicionespecial ALTER COLUMN id_condicioncond SET DEFAULT nextval('public.condicionespecial_id_condicioncond_seq'::regclass);


--
-- Name: contacto_emergencia id_contemer; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.contacto_emergencia ALTER COLUMN id_contemer SET DEFAULT nextval('public.contacto_emergencia_id_contemer_seq'::regclass);


--
-- Name: contenido_paquete id_contenido_paquete; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.contenido_paquete ALTER COLUMN id_contenido_paquete SET DEFAULT nextval('public.contenido_paquete_id_contenido_paquete_seq'::regclass);


--
-- Name: datos_facturacion id_datos_facturacion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.datos_facturacion ALTER COLUMN id_datos_facturacion SET DEFAULT nextval('public.datos_facturacion_id_datos_facturacion_seq'::regclass);


--
-- Name: detalle_estancia id_estancia; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.detalle_estancia ALTER COLUMN id_estancia SET DEFAULT nextval('public.detalle_estancia_id_estancia_seq'::regclass);


--
-- Name: direccion id_direccion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.direccion ALTER COLUMN id_direccion SET DEFAULT nextval('public.direccion_id_direccion_seq'::regclass);


--
-- Name: dueno id_dueno; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.dueno ALTER COLUMN id_dueno SET DEFAULT nextval('public.dueno_id_dueno_seq'::regclass);


--
-- Name: empleado id_empleado; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.empleado ALTER COLUMN id_empleado SET DEFAULT nextval('public.empleado_id_empleado_seq'::regclass);


--
-- Name: enfermedad id_enfermedadenf; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.enfermedad ALTER COLUMN id_enfermedadenf SET DEFAULT nextval('public.enfermedad_id_enfermedadenf_seq'::regclass);


--
-- Name: entidad_federativa id_entidad; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.entidad_federativa ALTER COLUMN id_entidad SET DEFAULT nextval('public.entidad_federativa_id_entidad_seq'::regclass);


--
-- Name: especie id_especie; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.especie ALTER COLUMN id_especie SET DEFAULT nextval('public.especie_id_especie_seq'::regclass);


--
-- Name: esquema id_esquemaesq; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.esquema ALTER COLUMN id_esquemaesq SET DEFAULT nextval('public.esquema_id_esquemaesq_seq'::regclass);


--
-- Name: estado id_estadoestado; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estado ALTER COLUMN id_estadoestado SET DEFAULT nextval('public.estado_id_estadoestado_seq'::regclass);


--
-- Name: estado_pago id_estado_pago; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estado_pago ALTER COLUMN id_estado_pago SET DEFAULT nextval('public.estado_pago_id_estado_pago_seq'::regclass);


--
-- Name: estado_reservacion id_estado_reservacion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estado_reservacion ALTER COLUMN id_estado_reservacion SET DEFAULT nextval('public.estado_reservacion_id_estado_reservacion_seq'::regclass);


--
-- Name: estado_servicio id_estado_servicio; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estado_servicio ALTER COLUMN id_estado_servicio SET DEFAULT nextval('public.estado_servicio_id_estado_servicio_seq'::regclass);


--
-- Name: estandares_iso id_estandar; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estandares_iso ALTER COLUMN id_estandar SET DEFAULT nextval('public.estandares_iso_id_estandar_seq'::regclass);


--
-- Name: grupo id_grupo; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.grupo ALTER COLUMN id_grupo SET DEFAULT nextval('public.grupo_id_grupo_seq'::regclass);


--
-- Name: grupo_animal id_grupo_animal; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.grupo_animal ALTER COLUMN id_grupo_animal SET DEFAULT nextval('public.grupo_animal_id_grupo_animal_seq'::regclass);


--
-- Name: habitacion id_habitacion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.habitacion ALTER COLUMN id_habitacion SET DEFAULT nextval('public.habitacion_id_habitacion_seq'::regclass);


--
-- Name: laboratorio id_laboratorio; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.laboratorio ALTER COLUMN id_laboratorio SET DEFAULT nextval('public.laboratorio_id_laboratorio_seq'::regclass);


--
-- Name: mascota id_mascotamasc; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota ALTER COLUMN id_mascotamasc SET DEFAULT nextval('public.mascota_id_mascotamasc_seq'::regclass);


--
-- Name: mascota_alergia id_mascota_alergia; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_alergia ALTER COLUMN id_mascota_alergia SET DEFAULT nextval('public.mascota_alergia_id_mascota_alergia_seq'::regclass);


--
-- Name: mascota_chips id_chip; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_chips ALTER COLUMN id_chip SET DEFAULT nextval('public.mascota_chips_id_chip_seq'::regclass);


--
-- Name: mascota_enfermedad id_mascota_enfermedad; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_enfermedad ALTER COLUMN id_mascota_enfermedad SET DEFAULT nextval('public.mascota_enfermedad_id_mascota_enfermedad_seq'::regclass);


--
-- Name: mascota_funcion id_mascota_funcion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_funcion ALTER COLUMN id_mascota_funcion SET DEFAULT nextval('public.mascota_funcion_id_mascota_funcion_seq'::regclass);


--
-- Name: mascota_identificador id_mascota_identificador; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_identificador ALTER COLUMN id_mascota_identificador SET DEFAULT nextval('public.mascota_identificador_id_mascota_identificador_seq'::regclass);


--
-- Name: mascota_llego id_mascota_llego; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_llego ALTER COLUMN id_mascota_llego SET DEFAULT nextval('public.mascota_llego_id_mascota_llego_seq'::regclass);


--
-- Name: mascota_patron_pelaje id_mascota_patron; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_patron_pelaje ALTER COLUMN id_mascota_patron SET DEFAULT nextval('public.mascota_patron_pelaje_id_mascota_patron_seq'::regclass);


--
-- Name: mascota_tipo id_mascota_tipo; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_tipo ALTER COLUMN id_mascota_tipo SET DEFAULT nextval('public.mascota_tipo_id_mascota_tipo_seq'::regclass);


--
-- Name: medicamento id_medicamento; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.medicamento ALTER COLUMN id_medicamento SET DEFAULT nextval('public.medicamento_id_medicamento_seq'::regclass);


--
-- Name: metodo_pago id_metodo_pago; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.metodo_pago ALTER COLUMN id_metodo_pago SET DEFAULT nextval('public.metodo_pago_id_metodo_pago_seq'::regclass);


--
-- Name: municipio id_municipio; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.municipio ALTER COLUMN id_municipio SET DEFAULT nextval('public.municipio_id_municipio_seq'::regclass);


--
-- Name: orden_servicio id_orden; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.orden_servicio ALTER COLUMN id_orden SET DEFAULT nextval('public.orden_servicio_id_orden_seq'::regclass);


--
-- Name: paquetes id_paquete; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.paquetes ALTER COLUMN id_paquete SET DEFAULT nextval('public.paquetes_id_paquete_seq'::regclass);


--
-- Name: productom id_productom; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.productom ALTER COLUMN id_productom SET DEFAULT nextval('public.productom_id_productom_seq'::regclass);


--
-- Name: raza id_raza; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.raza ALTER COLUMN id_raza SET DEFAULT nextval('public.raza_id_raza_seq'::regclass);


--
-- Name: registro_alimentacion id_alimentacion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_alimentacion ALTER COLUMN id_alimentacion SET DEFAULT nextval('public.registro_alimentacion_id_alimentacion_seq'::regclass);


--
-- Name: registro_limpieza id_limpieza; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_limpieza ALTER COLUMN id_limpieza SET DEFAULT nextval('public.registro_limpieza_id_limpieza_seq'::regclass);


--
-- Name: registro_vacunacion id_registro_vacunacion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_vacunacion ALTER COLUMN id_registro_vacunacion SET DEFAULT nextval('public.registro_vacunacion_id_registro_vacunacion_seq'::regclass);


--
-- Name: reservacion id_reservacion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.reservacion ALTER COLUMN id_reservacion SET DEFAULT nextval('public.reservacion_id_reservacion_seq'::regclass);


--
-- Name: revision_ingreso id_revision; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.revision_ingreso ALTER COLUMN id_revision SET DEFAULT nextval('public.revision_ingreso_id_revision_seq'::regclass);


--
-- Name: rol_empleado id_rol; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.rol_empleado ALTER COLUMN id_rol SET DEFAULT nextval('public.rol_empleado_id_rol_seq'::regclass);


--
-- Name: rol_sistema id_rol_sistema; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.rol_sistema ALTER COLUMN id_rol_sistema SET DEFAULT nextval('public.rol_sistema_id_rol_sistema_seq'::regclass);


--
-- Name: servicios id_servicio; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.servicios ALTER COLUMN id_servicio SET DEFAULT nextval('public.servicios_id_servicio_seq'::regclass);


--
-- Name: sucursal id_sucursal; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.sucursal ALTER COLUMN id_sucursal SET DEFAULT nextval('public.sucursal_id_sucursal_seq'::regclass);


--
-- Name: tamano id_tamano; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tamano ALTER COLUMN id_tamano SET DEFAULT nextval('public.tamano_id_tamano_seq'::regclass);


--
-- Name: telefono id_telefono; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.telefono ALTER COLUMN id_telefono SET DEFAULT nextval('public.telefono_id_telefono_seq'::regclass);


--
-- Name: tipo_alimento id_tipo_alimento; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_alimento ALTER COLUMN id_tipo_alimento SET DEFAULT nextval('public.tipo_alimento_id_tipo_alimento_seq'::regclass);


--
-- Name: tipo_asentamiento id_tipo_asentamiento; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_asentamiento ALTER COLUMN id_tipo_asentamiento SET DEFAULT nextval('public.tipo_asentamiento_id_tipo_asentamiento_seq'::regclass);


--
-- Name: tipo_chip id_tipo_chip; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_chip ALTER COLUMN id_tipo_chip SET DEFAULT nextval('public.tipo_chip_id_tipo_chip_seq'::regclass);


--
-- Name: tipo_patogeno id_patogeno; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_patogeno ALTER COLUMN id_patogeno SET DEFAULT nextval('public.tipo_patogeno_id_patogeno_seq'::regclass);


--
-- Name: tipo_vacuna id_tipotipo; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_vacuna ALTER COLUMN id_tipotipo SET DEFAULT nextval('public.tipo_vacuna_id_tipotipo_seq'::regclass);


--
-- Name: tipos_habitacion id_tipo_habitacion; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipos_habitacion ALTER COLUMN id_tipo_habitacion SET DEFAULT nextval('public.tipos_habitacion_id_tipo_habitacion_seq'::regclass);


--
-- Name: tratamiento id_tratamiento; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tratamiento ALTER COLUMN id_tratamiento SET DEFAULT nextval('public.tratamiento_id_tratamiento_seq'::regclass);


--
-- Name: usuario_sistema id_usuario_sistema; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.usuario_sistema ALTER COLUMN id_usuario_sistema SET DEFAULT nextval('public.usuario_sistema_id_usuario_sistema_seq'::regclass);


--
-- Name: vacuna id_vacunavac; Type: DEFAULT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna ALTER COLUMN id_vacunavac SET DEFAULT nextval('public.vacuna_id_vacunavac_seq'::regclass);


--
-- Name: administracion administracion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.administracion
    ADD CONSTRAINT administracion_pkey PRIMARY KEY (id_administracionad);


--
-- Name: alergenos alergenos_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.alergenos
    ADD CONSTRAINT alergenos_pkey PRIMARY KEY (id_alergeno);


--
-- Name: area area_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.area
    ADD CONSTRAINT area_pkey PRIMARY KEY (id_area);


--
-- Name: asentamiento asentamiento_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.asentamiento
    ADD CONSTRAINT asentamiento_pkey PRIMARY KEY (id_asentamiento);


--
-- Name: bitacora_paseo bitacora_paseo_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.bitacora_paseo
    ADD CONSTRAINT bitacora_paseo_pkey PRIMARY KEY (id_paseo);


--
-- Name: clasificacion_alergenos clasificacion_alergenos_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.clasificacion_alergenos
    ADD CONSTRAINT clasificacion_alergenos_pkey PRIMARY KEY (id_clasificacion_alergia);


--
-- Name: color_combinacion color_combinacion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.color_combinacion
    ADD CONSTRAINT color_combinacion_pkey PRIMARY KEY (id_color_combinacion);


--
-- Name: color_ojos color_ojos_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.color_ojos
    ADD CONSTRAINT color_ojos_pkey PRIMARY KEY (id_color_ojos);


--
-- Name: color_principal color_principal_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.color_principal
    ADD CONSTRAINT color_principal_pkey PRIMARY KEY (id_color_principal);


--
-- Name: compuesto compuesto_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.compuesto
    ADD CONSTRAINT compuesto_pkey PRIMARY KEY (id_compuesto);


--
-- Name: condicionespecial condicionespecial_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.condicionespecial
    ADD CONSTRAINT condicionespecial_pkey PRIMARY KEY (id_condicioncond);


--
-- Name: contacto_emergencia contacto_emergencia_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.contacto_emergencia
    ADD CONSTRAINT contacto_emergencia_pkey PRIMARY KEY (id_contemer);


--
-- Name: contenido_paquete contenido_paquete_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.contenido_paquete
    ADD CONSTRAINT contenido_paquete_pkey PRIMARY KEY (id_contenido_paquete);


--
-- Name: datos_facturacion datos_facturacion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.datos_facturacion
    ADD CONSTRAINT datos_facturacion_pkey PRIMARY KEY (id_datos_facturacion);


--
-- Name: detalle_estancia detalle_estancia_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.detalle_estancia
    ADD CONSTRAINT detalle_estancia_pkey PRIMARY KEY (id_estancia);


--
-- Name: direccion direccion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.direccion
    ADD CONSTRAINT direccion_pkey PRIMARY KEY (id_direccion);


--
-- Name: dueno dueno_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.dueno
    ADD CONSTRAINT dueno_pkey PRIMARY KEY (id_dueno);


--
-- Name: dueno dueno_usuario_sistemaid_usuario_sistema_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.dueno
    ADD CONSTRAINT dueno_usuario_sistemaid_usuario_sistema_key UNIQUE (usuario_sistemaid_usuario_sistema);


--
-- Name: empleado empleado_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT empleado_pkey PRIMARY KEY (id_empleado);


--
-- Name: empleado empleado_usuario_sistemaid_usuario_sistema_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT empleado_usuario_sistemaid_usuario_sistema_key UNIQUE (usuario_sistemaid_usuario_sistema);


--
-- Name: enfermedad_especie enfermedad_especie_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.enfermedad_especie
    ADD CONSTRAINT enfermedad_especie_pkey PRIMARY KEY (enfermedadid_enfermedadenf, especieid_especie);


--
-- Name: enfermedad enfermedad_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.enfermedad
    ADD CONSTRAINT enfermedad_pkey PRIMARY KEY (id_enfermedadenf);


--
-- Name: entidad_federativa entidad_federativa_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.entidad_federativa
    ADD CONSTRAINT entidad_federativa_pkey PRIMARY KEY (id_entidad);


--
-- Name: especie especie_nombre_especie_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.especie
    ADD CONSTRAINT especie_nombre_especie_key UNIQUE (nombre_especie);


--
-- Name: especie especie_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.especie
    ADD CONSTRAINT especie_pkey PRIMARY KEY (id_especie);


--
-- Name: esquema esquema_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.esquema
    ADD CONSTRAINT esquema_pkey PRIMARY KEY (id_esquemaesq);


--
-- Name: estado_pago estado_pago_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estado_pago
    ADD CONSTRAINT estado_pago_pkey PRIMARY KEY (id_estado_pago);


--
-- Name: estado estado_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estado
    ADD CONSTRAINT estado_pkey PRIMARY KEY (id_estadoestado);


--
-- Name: estado_reservacion estado_reservacion_nombre_estado_reservacion_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estado_reservacion
    ADD CONSTRAINT estado_reservacion_nombre_estado_reservacion_key UNIQUE (nombre_estado_reservacion);


--
-- Name: estado_reservacion estado_reservacion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estado_reservacion
    ADD CONSTRAINT estado_reservacion_pkey PRIMARY KEY (id_estado_reservacion);


--
-- Name: estado_servicio estado_servicio_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estado_servicio
    ADD CONSTRAINT estado_servicio_pkey PRIMARY KEY (id_estado_servicio);


--
-- Name: estandares_iso estandares_iso_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.estandares_iso
    ADD CONSTRAINT estandares_iso_pkey PRIMARY KEY (id_estandar);


--
-- Name: grupo_animal grupo_animal_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.grupo_animal
    ADD CONSTRAINT grupo_animal_pkey PRIMARY KEY (id_grupo_animal);


--
-- Name: grupo grupo_nombre_grupo_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.grupo
    ADD CONSTRAINT grupo_nombre_grupo_key UNIQUE (nombre_grupo);


--
-- Name: grupo grupo_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.grupo
    ADD CONSTRAINT grupo_pkey PRIMARY KEY (id_grupo);


--
-- Name: habitacion habitacion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.habitacion
    ADD CONSTRAINT habitacion_pkey PRIMARY KEY (id_habitacion);


--
-- Name: laboratorio laboratorio_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.laboratorio
    ADD CONSTRAINT laboratorio_pkey PRIMARY KEY (id_laboratorio);


--
-- Name: mascota_alergia mascota_alergia_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_alergia
    ADD CONSTRAINT mascota_alergia_pkey PRIMARY KEY (id_mascota_alergia);


--
-- Name: mascota_chips mascota_chips_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_chips
    ADD CONSTRAINT mascota_chips_pkey PRIMARY KEY (id_chip);


--
-- Name: mascota mascota_codigo_chip_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT mascota_codigo_chip_key UNIQUE (codigo_chip);


--
-- Name: mascota_enfermedad mascota_enfermedad_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_enfermedad
    ADD CONSTRAINT mascota_enfermedad_pkey PRIMARY KEY (id_mascota_enfermedad);


--
-- Name: mascota_funcion mascota_funcion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_funcion
    ADD CONSTRAINT mascota_funcion_pkey PRIMARY KEY (id_mascota_funcion);


--
-- Name: mascota_identificador mascota_identificador_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_identificador
    ADD CONSTRAINT mascota_identificador_pkey PRIMARY KEY (id_mascota_identificador);


--
-- Name: mascota_llego mascota_llego_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_llego
    ADD CONSTRAINT mascota_llego_pkey PRIMARY KEY (id_mascota_llego);


--
-- Name: mascota_patron_pelaje mascota_patron_pelaje_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_patron_pelaje
    ADD CONSTRAINT mascota_patron_pelaje_pkey PRIMARY KEY (id_mascota_patron);


--
-- Name: mascota mascota_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT mascota_pkey PRIMARY KEY (id_mascotamasc);


--
-- Name: mascota mascota_ruac_masc_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT mascota_ruac_masc_key UNIQUE (ruac_masc);


--
-- Name: mascota_tipo mascota_tipo_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_tipo
    ADD CONSTRAINT mascota_tipo_pkey PRIMARY KEY (id_mascota_tipo);


--
-- Name: medicamento medicamento_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.medicamento
    ADD CONSTRAINT medicamento_pkey PRIMARY KEY (id_medicamento);


--
-- Name: metodo_pago metodo_pago_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.metodo_pago
    ADD CONSTRAINT metodo_pago_pkey PRIMARY KEY (id_metodo_pago);


--
-- Name: municipio municipio_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.municipio
    ADD CONSTRAINT municipio_pkey PRIMARY KEY (id_municipio);


--
-- Name: orden_servicio orden_servicio_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.orden_servicio
    ADD CONSTRAINT orden_servicio_pkey PRIMARY KEY (id_orden);


--
-- Name: paquetes paquetes_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.paquetes
    ADD CONSTRAINT paquetes_pkey PRIMARY KEY (id_paquete);


--
-- Name: productom productom_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.productom
    ADD CONSTRAINT productom_pkey PRIMARY KEY (id_productom);


--
-- Name: raza raza_nombre_raza_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.raza
    ADD CONSTRAINT raza_nombre_raza_key UNIQUE (nombre_raza);


--
-- Name: raza raza_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.raza
    ADD CONSTRAINT raza_pkey PRIMARY KEY (id_raza);


--
-- Name: regimen_fiscal regimen_fiscal_descripcion_regimen_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.regimen_fiscal
    ADD CONSTRAINT regimen_fiscal_descripcion_regimen_key UNIQUE (descripcion_regimen);


--
-- Name: regimen_fiscal regimen_fiscal_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.regimen_fiscal
    ADD CONSTRAINT regimen_fiscal_pkey PRIMARY KEY (clave_sat_regimen);


--
-- Name: regimen_fiscal_uso_cfdi regimen_fiscal_uso_cfdi_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.regimen_fiscal_uso_cfdi
    ADD CONSTRAINT regimen_fiscal_uso_cfdi_pkey PRIMARY KEY (regimen_fiscalclave_sat_regimen, uso_cfdiclave_sat_cfdi);


--
-- Name: registro_alimentacion registro_alimentacion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_alimentacion
    ADD CONSTRAINT registro_alimentacion_pkey PRIMARY KEY (id_alimentacion);


--
-- Name: registro_limpieza registro_limpieza_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_limpieza
    ADD CONSTRAINT registro_limpieza_pkey PRIMARY KEY (id_limpieza);


--
-- Name: registro_vacunacion registro_vacunacion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_vacunacion
    ADD CONSTRAINT registro_vacunacion_pkey PRIMARY KEY (id_registro_vacunacion);


--
-- Name: reservacion reservacion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.reservacion
    ADD CONSTRAINT reservacion_pkey PRIMARY KEY (id_reservacion);


--
-- Name: revision_ingreso revision_ingreso_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.revision_ingreso
    ADD CONSTRAINT revision_ingreso_pkey PRIMARY KEY (id_revision);


--
-- Name: rol_empleado rol_empleado_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.rol_empleado
    ADD CONSTRAINT rol_empleado_pkey PRIMARY KEY (id_rol);


--
-- Name: rol_sistema rol_sistema_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.rol_sistema
    ADD CONSTRAINT rol_sistema_pkey PRIMARY KEY (id_rol_sistema);


--
-- Name: servicios servicios_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.servicios
    ADD CONSTRAINT servicios_pkey PRIMARY KEY (id_servicio);


--
-- Name: severidad severidad_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.severidad
    ADD CONSTRAINT severidad_pkey PRIMARY KEY (id_severidad);


--
-- Name: sexo_mascota sexo_mascota_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.sexo_mascota
    ADD CONSTRAINT sexo_mascota_pkey PRIMARY KEY (id_sexo_mascota);


--
-- Name: sexo sexo_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.sexo
    ADD CONSTRAINT sexo_pkey PRIMARY KEY (id_sexo);


--
-- Name: sucursal sucursal_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.sucursal
    ADD CONSTRAINT sucursal_pkey PRIMARY KEY (id_sucursal);


--
-- Name: tamano tamano_categoria_tamano_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tamano
    ADD CONSTRAINT tamano_categoria_tamano_key UNIQUE (categoria_tamano);


--
-- Name: tamano tamano_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tamano
    ADD CONSTRAINT tamano_pkey PRIMARY KEY (id_tamano);


--
-- Name: tamano_raza tamano_raza_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tamano_raza
    ADD CONSTRAINT tamano_raza_pkey PRIMARY KEY (tamanoid_tamano, razaid_raza);


--
-- Name: telefono telefono_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.telefono
    ADD CONSTRAINT telefono_pkey PRIMARY KEY (id_telefono);


--
-- Name: tipo_alimento tipo_alimento_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_alimento
    ADD CONSTRAINT tipo_alimento_pkey PRIMARY KEY (id_tipo_alimento);


--
-- Name: tipo_asentamiento tipo_asentamiento_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_asentamiento
    ADD CONSTRAINT tipo_asentamiento_pkey PRIMARY KEY (id_tipo_asentamiento);


--
-- Name: tipo_chip tipo_chip_nombre_tipo_chip_key; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_chip
    ADD CONSTRAINT tipo_chip_nombre_tipo_chip_key UNIQUE (nombre_tipo_chip);


--
-- Name: tipo_chip tipo_chip_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_chip
    ADD CONSTRAINT tipo_chip_pkey PRIMARY KEY (id_tipo_chip);


--
-- Name: tipo_patogeno tipo_patogeno_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_patogeno
    ADD CONSTRAINT tipo_patogeno_pkey PRIMARY KEY (id_patogeno);


--
-- Name: tipo_vacuna tipo_vacuna_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipo_vacuna
    ADD CONSTRAINT tipo_vacuna_pkey PRIMARY KEY (id_tipotipo);


--
-- Name: tipos_habitacion tipos_habitacion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipos_habitacion
    ADD CONSTRAINT tipos_habitacion_pkey PRIMARY KEY (id_tipo_habitacion);


--
-- Name: tratamiento tratamiento_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tratamiento
    ADD CONSTRAINT tratamiento_pkey PRIMARY KEY (id_tratamiento);


--
-- Name: usuario_sistema uq_correo_unico; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.usuario_sistema
    ADD CONSTRAINT uq_correo_unico UNIQUE (correo_usuario);


--
-- Name: uso_cfdi uso_cfdi_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.uso_cfdi
    ADD CONSTRAINT uso_cfdi_pkey PRIMARY KEY (clave_sat_cfdi);


--
-- Name: usuario_sistema usuario_sistema_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.usuario_sistema
    ADD CONSTRAINT usuario_sistema_pkey PRIMARY KEY (id_usuario_sistema);


--
-- Name: vacuna_administracion vacuna_administracion_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna_administracion
    ADD CONSTRAINT vacuna_administracion_pkey PRIMARY KEY (vacunaid_vacunavac, administracionid_administracionad);


--
-- Name: vacuna_enfermedad vacuna_enfermedad_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna_enfermedad
    ADD CONSTRAINT vacuna_enfermedad_pkey PRIMARY KEY (vacunaid_vacunavac, enfermedadid_enfermedadenf);


--
-- Name: vacuna vacuna_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna
    ADD CONSTRAINT vacuna_pkey PRIMARY KEY (id_vacunavac);


--
-- Name: vacuna_tipo_vacuna vacuna_tipo_vacuna_pkey; Type: CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna_tipo_vacuna
    ADD CONSTRAINT vacuna_tipo_vacuna_pkey PRIMARY KEY (vacunaid_vacunavac, tipo_vacunaid_tipotipo);


--
-- Name: mascota_alergia alergeno; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_alergia
    ADD CONSTRAINT alergeno FOREIGN KEY (alergenosid_alergeno) REFERENCES public.alergenos(id_alergeno);


--
-- Name: registro_alimentacion alimenta; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_alimentacion
    ADD CONSTRAINT alimenta FOREIGN KEY (empleadoid_empleado) REFERENCES public.empleado(id_empleado);


--
-- Name: mascota_chips aplica para; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_chips
    ADD CONSTRAINT "aplica para" FOREIGN KEY (grupo_animalid_grupo_animal) REFERENCES public.grupo_animal(id_grupo_animal);


--
-- Name: usuario_sistema asignado a; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.usuario_sistema
    ADD CONSTRAINT "asignado a" FOREIGN KEY (rol_sistemaid_rol_sistema) REFERENCES public.rol_sistema(id_rol_sistema);


--
-- Name: dueno autogenerado; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.dueno
    ADD CONSTRAINT autogenerado FOREIGN KEY (usuario_sistemaid_usuario_sistema) REFERENCES public.usuario_sistema(id_usuario_sistema);


--
-- Name: mascota chips; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT chips FOREIGN KEY (mascota_chipsid_chip) REFERENCES public.mascota_chips(id_chip);


--
-- Name: tipos_habitacion clasificadas por; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tipos_habitacion
    ADD CONSTRAINT "clasificadas por" FOREIGN KEY (especieid_especie) REFERENCES public.especie(id_especie);


--
-- Name: telefono comunicarse con; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.telefono
    ADD CONSTRAINT "comunicarse con" FOREIGN KEY (duenoid_dueno) REFERENCES public.dueno(id_dueno);


--
-- Name: registro_alimentacion conlleva; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_alimentacion
    ADD CONSTRAINT conlleva FOREIGN KEY (detalle_estanciaid_estancia) REFERENCES public.detalle_estancia(id_estancia);


--
-- Name: tratamiento consiste en; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tratamiento
    ADD CONSTRAINT "consiste en" FOREIGN KEY (medicamentoid_medicamento) REFERENCES public.medicamento(id_medicamento);


--
-- Name: raza contenido en; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.raza
    ADD CONSTRAINT "contenido en" FOREIGN KEY (grupoid_grupo) REFERENCES public.grupo(id_grupo);


--
-- Name: medicamento contiene; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.medicamento
    ADD CONSTRAINT contiene FOREIGN KEY (compuestoid_compuesto) REFERENCES public.compuesto(id_compuesto);


--
-- Name: mascota_chips cumple; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_chips
    ADD CONSTRAINT cumple FOREIGN KEY (estandares_isoid_estandar) REFERENCES public.estandares_iso(id_estandar);


--
-- Name: revision_ingreso debe realizarse; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.revision_ingreso
    ADD CONSTRAINT "debe realizarse" FOREIGN KEY (detalle_estanciaid_estancia) REFERENCES public.detalle_estancia(id_estancia);


--
-- Name: orden_servicio ejecuta; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.orden_servicio
    ADD CONSTRAINT ejecuta FOREIGN KEY (empleadoid_empleado) REFERENCES public.empleado(id_empleado);


--
-- Name: mascota_enfermedad enfermedad; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_enfermedad
    ADD CONSTRAINT enfermedad FOREIGN KEY (enfermedadid_enfermedadenf) REFERENCES public.enfermedad(id_enfermedadenf);


--
-- Name: mascota_chips es de; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_chips
    ADD CONSTRAINT "es de" FOREIGN KEY (tipo_chipid_tipo_chip) REFERENCES public.tipo_chip(id_tipo_chip);


--
-- Name: orden_servicio es parte de un; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.orden_servicio
    ADD CONSTRAINT "es parte de un" FOREIGN KEY (paquetesid_paquete) REFERENCES public.paquetes(id_paquete);


--
-- Name: asentamiento esta en; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.asentamiento
    ADD CONSTRAINT "esta en" FOREIGN KEY (entidad_federativaid_entidad) REFERENCES public.entidad_federativa(id_entidad);


--
-- Name: orden_servicio estado servicio; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.orden_servicio
    ADD CONSTRAINT "estado servicio" FOREIGN KEY (estado_servicioid_estado_servicio) REFERENCES public.estado_servicio(id_estado_servicio);


--
-- Name: especie existe en un grupo; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.especie
    ADD CONSTRAINT "existe en un grupo" FOREIGN KEY (grupo_animalid_grupo_animal) REFERENCES public.grupo_animal(id_grupo_animal);


--
-- Name: raza existen; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.raza
    ADD CONSTRAINT existen FOREIGN KEY (especieid_especie) REFERENCES public.especie(id_especie);


--
-- Name: datos_facturacion factura con; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.datos_facturacion
    ADD CONSTRAINT "factura con" FOREIGN KEY (duenoid_dueno) REFERENCES public.dueno(id_dueno);


--
-- Name: mascota_alergia fk_alergia_severidad; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_alergia
    ADD CONSTRAINT fk_alergia_severidad FOREIGN KEY (severidadid_severidad) REFERENCES public.severidad(id_severidad);


--
-- Name: dueno fk_dueno_sexo; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.dueno
    ADD CONSTRAINT fk_dueno_sexo FOREIGN KEY (sexoid_sexo) REFERENCES public.sexo(id_sexo);


--
-- Name: enfermedad_especie fk_enfesp_enfermedad; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.enfermedad_especie
    ADD CONSTRAINT fk_enfesp_enfermedad FOREIGN KEY (enfermedadid_enfermedadenf) REFERENCES public.enfermedad(id_enfermedadenf);


--
-- Name: enfermedad_especie fk_enfesp_especie; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.enfermedad_especie
    ADD CONSTRAINT fk_enfesp_especie FOREIGN KEY (especieid_especie) REFERENCES public.especie(id_especie);


--
-- Name: esquema fk_esquema_especie; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.esquema
    ADD CONSTRAINT fk_esquema_especie FOREIGN KEY (especieid_especie) REFERENCES public.especie(id_especie);


--
-- Name: mascota fk_mascota_raza; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT fk_mascota_raza FOREIGN KEY (razaid_raza) REFERENCES public.raza(id_raza);


--
-- Name: mascota fk_mascota_sexomascota; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT fk_mascota_sexomascota FOREIGN KEY (sexo_mascotaid_sexo_mascota) REFERENCES public.sexo_mascota(id_sexo_mascota);


--
-- Name: orden_servicio fk_orden_reserva; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.orden_servicio
    ADD CONSTRAINT fk_orden_reserva FOREIGN KEY (reservacionid_reservacion) REFERENCES public.reservacion(id_reservacion);


--
-- Name: paquetes fk_paquete_tipohabitacion; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.paquetes
    ADD CONSTRAINT fk_paquete_tipohabitacion FOREIGN KEY (tipos_habitacionid_tipo_habitacion) REFERENCES public.tipos_habitacion(id_tipo_habitacion);


--
-- Name: servicios fk_servicio_area; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.servicios
    ADD CONSTRAINT fk_servicio_area FOREIGN KEY (areaid_area) REFERENCES public.area(id_area);


--
-- Name: esquema fkesquema207082; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.esquema
    ADD CONSTRAINT fkesquema207082 FOREIGN KEY (id_vacunavac) REFERENCES public.vacuna(id_vacunavac);


--
-- Name: esquema fkesquema557222; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.esquema
    ADD CONSTRAINT fkesquema557222 FOREIGN KEY (id_estadoestado) REFERENCES public.estado(id_estadoestado);


--
-- Name: mascota fkmascota919294; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT fkmascota919294 FOREIGN KEY (especieid_especie) REFERENCES public.especie(id_especie);


--
-- Name: regimen_fiscal_uso_cfdi fkregimen_fi379960; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.regimen_fiscal_uso_cfdi
    ADD CONSTRAINT fkregimen_fi379960 FOREIGN KEY (regimen_fiscalclave_sat_regimen) REFERENCES public.regimen_fiscal(clave_sat_regimen);


--
-- Name: regimen_fiscal_uso_cfdi fkregimen_fi969785; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.regimen_fiscal_uso_cfdi
    ADD CONSTRAINT fkregimen_fi969785 FOREIGN KEY (uso_cfdiclave_sat_cfdi) REFERENCES public.uso_cfdi(clave_sat_cfdi);


--
-- Name: reservacion fkreservacio323973; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.reservacion
    ADD CONSTRAINT fkreservacio323973 FOREIGN KEY (estado_reservacionid_estado_reservacion) REFERENCES public.estado_reservacion(id_estado_reservacion);


--
-- Name: tamano_raza fktamano_raz537033; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tamano_raza
    ADD CONSTRAINT fktamano_raz537033 FOREIGN KEY (tamanoid_tamano) REFERENCES public.tamano(id_tamano);


--
-- Name: tamano_raza fktamano_raz845778; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tamano_raza
    ADD CONSTRAINT fktamano_raz845778 FOREIGN KEY (razaid_raza) REFERENCES public.raza(id_raza);


--
-- Name: vacuna fkvacuna940896; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna
    ADD CONSTRAINT fkvacuna940896 FOREIGN KEY (condicionespecialid_condicioncond) REFERENCES public.condicionespecial(id_condicioncond);


--
-- Name: vacuna_administracion fkvacuna_adm49114; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna_administracion
    ADD CONSTRAINT fkvacuna_adm49114 FOREIGN KEY (vacunaid_vacunavac) REFERENCES public.vacuna(id_vacunavac);


--
-- Name: vacuna_administracion fkvacuna_adm595636; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna_administracion
    ADD CONSTRAINT fkvacuna_adm595636 FOREIGN KEY (administracionid_administracionad) REFERENCES public.administracion(id_administracionad);


--
-- Name: vacuna_enfermedad fkvacuna_enf854881; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna_enfermedad
    ADD CONSTRAINT fkvacuna_enf854881 FOREIGN KEY (enfermedadid_enfermedadenf) REFERENCES public.enfermedad(id_enfermedadenf);


--
-- Name: vacuna_enfermedad fkvacuna_enf940514; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna_enfermedad
    ADD CONSTRAINT fkvacuna_enf940514 FOREIGN KEY (vacunaid_vacunavac) REFERENCES public.vacuna(id_vacunavac);


--
-- Name: vacuna_tipo_vacuna fkvacuna_tip530404; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna_tipo_vacuna
    ADD CONSTRAINT fkvacuna_tip530404 FOREIGN KEY (vacunaid_vacunavac) REFERENCES public.vacuna(id_vacunavac);


--
-- Name: vacuna_tipo_vacuna fkvacuna_tip96028; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.vacuna_tipo_vacuna
    ADD CONSTRAINT fkvacuna_tip96028 FOREIGN KEY (tipo_vacunaid_tipotipo) REFERENCES public.tipo_vacuna(id_tipotipo);


--
-- Name: mascota funcion; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT funcion FOREIGN KEY (mascota_funcionid_mascota_funcion) REFERENCES public.mascota_funcion(id_mascota_funcion);


--
-- Name: detalle_estancia genera; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.detalle_estancia
    ADD CONSTRAINT genera FOREIGN KEY (reservacionid_reservacion) REFERENCES public.reservacion(id_reservacion);


--
-- Name: empleado generado por admin; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT "generado por admin" FOREIGN KEY (usuario_sistemaid_usuario_sistema) REFERENCES public.usuario_sistema(id_usuario_sistema);


--
-- Name: registro_alimentacion incluye; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_alimentacion
    ADD CONSTRAINT incluye FOREIGN KEY (tipo_alimentoid_tipo_alimento) REFERENCES public.tipo_alimento(id_tipo_alimento);


--
-- Name: registro_limpieza limpia; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_limpieza
    ADD CONSTRAINT limpia FOREIGN KEY (empleadoid_empleado) REFERENCES public.empleado(id_empleado);


--
-- Name: contacto_emergencia llamar a ; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.contacto_emergencia
    ADD CONSTRAINT "llamar a " FOREIGN KEY (duenoid_dueno) REFERENCES public.dueno(id_dueno);


--
-- Name: mascota mmuestra otro; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT "mmuestra otro" FOREIGN KEY (color_combinacionid_color_combinacion) REFERENCES public.color_combinacion(id_color_combinacion);


--
-- Name: mascota muestra princialmente; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT "muestra princialmente" FOREIGN KEY (color_principalid_color_principal) REFERENCES public.color_principal(id_color_principal);


--
-- Name: reservacion ocurrira en; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.reservacion
    ADD CONSTRAINT "ocurrira en" FOREIGN KEY (sucursalid_sucursal) REFERENCES public.sucursal(id_sucursal);


--
-- Name: mascota_enfermedad padecen; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_enfermedad
    ADD CONSTRAINT padecen FOREIGN KEY (mascotaid_mascotamasc) REFERENCES public.mascota(id_mascotamasc);


--
-- Name: reservacion pasa por; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.reservacion
    ADD CONSTRAINT "pasa por" FOREIGN KEY (estado_pagoid_estado_pago) REFERENCES public.estado_pago(id_estado_pago);


--
-- Name: detalle_estancia pasa una; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.detalle_estancia
    ADD CONSTRAINT "pasa una" FOREIGN KEY (mascotaid_mascotamasc) REFERENCES public.mascota(id_mascotamasc);


--
-- Name: enfermedad patogeno; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.enfermedad
    ADD CONSTRAINT patogeno FOREIGN KEY (tipo_patogenoid_patogeno) REFERENCES public.tipo_patogeno(id_patogeno);


--
-- Name: mascota pelaje; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT pelaje FOREIGN KEY (mascota_patron_pelajeid_mascota_patron) REFERENCES public.mascota_patron_pelaje(id_mascota_patron);


--
-- Name: direccion pertenece a; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.direccion
    ADD CONSTRAINT "pertenece a" FOREIGN KEY (asentamientoid_asentamiento) REFERENCES public.asentamiento(id_asentamiento);


--
-- Name: habitacion pertenece a la sucursal; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.habitacion
    ADD CONSTRAINT "pertenece a la sucursal" FOREIGN KEY (sucursalid_sucursal) REFERENCES public.sucursal(id_sucursal);


--
-- Name: medicamento producido por; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.medicamento
    ADD CONSTRAINT "producido por" FOREIGN KEY (laboratorioid_laboratorio) REFERENCES public.laboratorio(id_laboratorio);


--
-- Name: mascota propietario de ; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT "propietario de " FOREIGN KEY (duenoid_dueno) REFERENCES public.dueno(id_dueno);


--
-- Name: mascota_alergia puede padecer; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota_alergia
    ADD CONSTRAINT "puede padecer" FOREIGN KEY (mascotaid_mascotamasc) REFERENCES public.mascota(id_mascotamasc);


--
-- Name: reservacion realiza; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.reservacion
    ADD CONSTRAINT realiza FOREIGN KEY (duenoid_dueno) REFERENCES public.dueno(id_dueno);


--
-- Name: datos_facturacion regimen; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.datos_facturacion
    ADD CONSTRAINT regimen FOREIGN KEY (regimen_fiscalclave_sat_regimen) REFERENCES public.regimen_fiscal(clave_sat_regimen);


--
-- Name: reservacion requiere; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.reservacion
    ADD CONSTRAINT requiere FOREIGN KEY (metodo_pagoid_metodo_pago) REFERENCES public.metodo_pago(id_metodo_pago);


--
-- Name: revision_ingreso revisa; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.revision_ingreso
    ADD CONSTRAINT revisa FOREIGN KEY (empleadoid_empleado) REFERENCES public.empleado(id_empleado);


--
-- Name: empleado rol; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT rol FOREIGN KEY (rol_empleadoid_rol) REFERENCES public.rol_empleado(id_rol);


--
-- Name: mascota se adquirió; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT "se adquirió" FOREIGN KEY (mascota_llegoid_mascota_llego) REFERENCES public.mascota_llego(id_mascota_llego);


--
-- Name: registro_vacunacion se aplica; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_vacunacion
    ADD CONSTRAINT "se aplica" FOREIGN KEY (vacunaid_vacunavac) REFERENCES public.vacuna(id_vacunavac);


--
-- Name: alergenos se clasifica en ; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.alergenos
    ADD CONSTRAINT "se clasifica en " FOREIGN KEY (clasificacion_alergenosid_clasificacion_alergia) REFERENCES public.clasificacion_alergenos(id_clasificacion_alergia);


--
-- Name: contenido_paquete se compone de varios; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.contenido_paquete
    ADD CONSTRAINT "se compone de varios" FOREIGN KEY (serviciosid_servicio) REFERENCES public.servicios(id_servicio);


--
-- Name: contenido_paquete se forma con; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.contenido_paquete
    ADD CONSTRAINT "se forma con" FOREIGN KEY (paquetesid_paquete) REFERENCES public.paquetes(id_paquete);


--
-- Name: mascota se identifica con; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT "se identifica con" FOREIGN KEY (mascota_identificadorid_mascota_identificador) REFERENCES public.mascota_identificador(id_mascota_identificador);


--
-- Name: registro_vacunacion se le aplica; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_vacunacion
    ADD CONSTRAINT "se le aplica" FOREIGN KEY (mascotaid_mascotamasc) REFERENCES public.mascota(id_mascotamasc);


--
-- Name: orden_servicio se le proporciona; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.orden_servicio
    ADD CONSTRAINT "se le proporciona" FOREIGN KEY (detalle_estanciaid_estancia) REFERENCES public.detalle_estancia(id_estancia);


--
-- Name: registro_limpieza se limpia; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.registro_limpieza
    ADD CONSTRAINT "se limpia" FOREIGN KEY (habitacionid_habitacion) REFERENCES public.habitacion(id_habitacion);


--
-- Name: medicamento se nombrapor; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.medicamento
    ADD CONSTRAINT "se nombrapor" FOREIGN KEY (productomid_productom) REFERENCES public.productom(id_productom);


--
-- Name: bitacora_paseo se registra en una; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.bitacora_paseo
    ADD CONSTRAINT "se registra en una" FOREIGN KEY (orden_servicioid_orden) REFERENCES public.orden_servicio(id_orden);


--
-- Name: asentamiento se ubica en; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.asentamiento
    ADD CONSTRAINT "se ubica en" FOREIGN KEY (municipioid_municipio) REFERENCES public.municipio(id_municipio);


--
-- Name: orden_servicio servicios; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.orden_servicio
    ADD CONSTRAINT servicios FOREIGN KEY (serviciosid_servicio) REFERENCES public.servicios(id_servicio);


--
-- Name: habitacion son de; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.habitacion
    ADD CONSTRAINT "son de" FOREIGN KEY (tipos_habitacionid_tipo_habitacion) REFERENCES public.tipos_habitacion(id_tipo_habitacion);


--
-- Name: mascota tiene; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT tiene FOREIGN KEY (color_ojosid_color_ojos) REFERENCES public.color_ojos(id_color_ojos);


--
-- Name: asentamiento tipo de asentamiento; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.asentamiento
    ADD CONSTRAINT "tipo de asentamiento" FOREIGN KEY (tipo_asentamientoid_tipo_asentamiento) REFERENCES public.tipo_asentamiento(id_tipo_asentamiento);


--
-- Name: mascota tipo mascota; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.mascota
    ADD CONSTRAINT "tipo mascota" FOREIGN KEY (mascota_tipoid_mascota_tipo) REFERENCES public.mascota_tipo(id_mascota_tipo);


--
-- Name: empleado trabaja en; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT "trabaja en" FOREIGN KEY (sucursalid_sucursal) REFERENCES public.sucursal(id_sucursal);


--
-- Name: detalle_estancia transcurre en; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.detalle_estancia
    ADD CONSTRAINT "transcurre en" FOREIGN KEY (habitacionid_habitacion) REFERENCES public.habitacion(id_habitacion);


--
-- Name: tratamiento tratamiento; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.tratamiento
    ADD CONSTRAINT tratamiento FOREIGN KEY (mascotaid_mascotamasc) REFERENCES public.mascota(id_mascotamasc);


--
-- Name: direccion vive en; Type: FK CONSTRAINT; Schema: public; Owner: alex_ojitos
--

ALTER TABLE ONLY public.direccion
    ADD CONSTRAINT "vive en" FOREIGN KEY (duenoid_dueno) REFERENCES public.dueno(id_dueno);


--
-- PostgreSQL database dump complete
--

\unrestrict Ww4D9ggKgH3NR56GJvpvTHYjDYIcGrvCaAayqd1woWCtWgJGhvxn1hU0zlyIKlH

