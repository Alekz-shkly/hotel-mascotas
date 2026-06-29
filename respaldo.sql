--
-- PostgreSQL database dump
--

\restrict dAEHWU7K9EyZeH9l079I9B4n7BsJW6zs00It28ipZUT9z2W823EnvAoBx5P7ccJ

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
-- Data for Name: administracion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.administracion (id_administracionad, nombread) FROM stdin;
1	Intranasal
2	Oral
3	Parenteral
4	Pulverización Gruesa
5	SC
\.


--
-- Data for Name: alergenos; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.alergenos (id_alergeno, descripcion_alergeno, clasificacion_alergenosid_clasificacion_alergia) FROM stdin;
1	Picadura de la pulga Ctenocephalides felis o C. canis.	1
2	Proteinas animales	2
3	Cereales	2
4	Aditivos, colorantes o  conservadores	2
5	Semillas	2
6	Proteina de huevo	2
7	Proteina de soya	2
8	Polen de arboles	3
9	Pasto	3
10	Moho	3
11	Esporas de Hongos	3
12	Polvo domestico	3
13	Acaros	3
14	Caspa de otros animales	3
15	Vacunas	4
16	Antibioticos	4
17	AINEs	4
18	Antiparasitarios	4
19	Anestesicos	4
20	Antipulgas	4
21	Farmacos tópicos	4
22	Adyuvantes	4
23	Picadura de abeja	5
24	Picadura de avispa	5
25	Picadura de mosquito	5
26	Picadura de mosca	5
27	Shampoo	6
28	Perfume	6
29	Lociones	6
30	Desinfectantes	6
31	Aerosoles	6
32	Repelentes	6
33	Productos de limpieza del hogar	6
34	Polen de pastos durante primavera y verano	7
35	Polen de arboles durante primavera y verano	7
36	Polen de flores durante primavera y verano	7
37	Plasticos	8
38	Gomas	8
39	Latex	8
40	Telas sintéticas en general	8
41	Colorantes textiles	8
42	Caucho	8
43	Nylon	8
44	Pinturas no seguras	8
45	Pegamentos	8
46	Resinas sinteticas	8
47	Alimentos almacenados en ambiente humedo	9
48	Alimentos contaminados por hongos	9
49	Piojos	10
50	Acaros	10
51	Cheyletiella spp	10
52	Sarcoptes	10
53	Polvo domestico	11
54	Polen	11
55	Cosmeticos	11
56	Humo	11
57	Aerosoles	11
58	Aromas sintéticos	12
59	Ambientadores	12
60	Sprays	12
61	Velas perfumadas	12
62	Virutas de pino	13
63	Virutas de cedro	13
64	Arena fina	13
65	Papel	13
66	Arena	13
67	Exposicion prolongada al sol	14
68	Esposición a lámparas muy potentes	14
\.


--
-- Data for Name: area; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.area (id_area, nombre_area) FROM stdin;
1	Consultorio Veterinario
2	SPA
3	Estetica
4	Ruta de Paseo
\.


--
-- Data for Name: asentamiento; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.asentamiento (id_asentamiento, nombre_asentamiento, codigo_postal_asentamiento, entidad_federativaid_entidad, municipioid_municipio, tipo_asentamientoid_tipo_asentamiento) FROM stdin;
1	Toluca De Lerdo Centro	50000	15	15106	4
2	Celanese	50010	15	15106	4
3	Club Jardin	50010	15	15106	4
4	Guadalupe	50010	15	15106	4
5	La Cruz Comalco	50010	15	15106	4
6	La Magdalena	50010	15	15106	4
7	Los Girasoles	50010	15	15106	10
8	Los Girasoles Ii	50010	15	15106	10
9	Los Girasoles Iii	50010	15	15106	10
10	Los Girasoles Iv	50010	15	15106	10
11	San Lorenzo Tepaltitlan Centro	50010	15	15106	14
12	Tlacopa	50010	15	15106	2
13	Universidad	50010	15	15106	10
14	Las Flores	50010	15	15106	10
15	San Angelin	50010	15	15106	2
16	Galaxias De San Lorenzo	50010	15	15106	10
17	El Tejocote	50010	15	15106	4
18	El Balcon	50010	15	15106	4
19	Los Girasoles I	50010	15	15106	10
20	San Juan De La Cruz	50010	15	15106	2
21	Hacienda San Agustin	50010	15	15106	10
22	La Loma	50010	15	15106	2
23	Del Panteon	50010	15	15106	2
24	Villas Tepaltitlan	50010	15	15106	10
25	Gran Morada	50010	15	15106	10
26	Jardines De La Crespa	50016	15	15106	17
27	Parque Industrial San Antonio	50016	15	15106	20
28	De La Crespa	50016	15	15106	2
29	Brisas	50017	15	15106	10
30	Rincon De San Lorenzo	50017	15	15106	4
31	Bosques De La Mora	50020	15	15106	10
32	Los Angeles	50020	15	15106	4
33	Rancho La Mora	50020	15	15106	4
34	Rinconada De La Mora	50020	15	15106	10
35	Santiago Miltepec	50020	15	15106	14
36	3 Caminos	50020	15	15106	4
37	Valle De Santiago Residencial	50020	15	15106	10
38	Los Frailes	50026	15	15106	10
39	Carlos Hank Gonzalez	50026	15	15106	4
40	La Retama	50040	15	15106	2
41	La Teresona	50040	15	15106	2
42	Union	50040	15	15106	4
43	San Luis Obispo	50040	15	15106	2
44	San Miguel Apinahuizco	50040	15	15106	2
45	Sector Popular	50040	15	15106	4
46	Sor Juana Ines De La Cruz	50040	15	15106	4
47	Electricistas Locales	50040	15	15106	4
48	El Coporo	50050	15	15106	2
49	Santa Barbara	50050	15	15106	2
50	Zopilocalco Sur	50050	15	15106	2
51	Zopilocalco Norte	50050	15	15106	2
52	Doctores	50060	15	15106	4
53	Lomas Altas	50060	15	15106	10
54	Ninos Heroes (Pensiones)	50060	15	15106	4
55	San Juan Buenavista	50060	15	15106	4
56	Huitzila	50060	15	15106	2
57	Independencia	50070	15	15106	4
58	Meteoro	50070	15	15106	4
59	Villas Fontana I	50070	15	15106	10
60	Villas Fontana Ii	50070	15	15106	10
61	Fidel Velazquez	50070	15	15106	17
62	Reforma Y Ferrocarriles Nacionales	50070	15	15106	4
63	Toluca	50071	15	15106	20
64	Las Torres	50075	15	15106	10
65	Cientificos	50075	15	15106	4
66	La Merced (Alameda)	50080	15	15106	2
67	San Bernardino	50080	15	15106	2
68	5 De Mayo	50090	15	15106	4
69	Santa Clara	50090	15	15106	2
70	Bosques De San Mateo	50100	15	15106	4
71	14 De Diciembre	50100	15	15106	4
72	El Trigo	50100	15	15106	10
73	La Joya	50100	15	15106	4
74	La Ribera I	50100	15	15106	10
75	La Ribera Ii	50100	15	15106	10
76	La Ribera Iii	50100	15	15106	10
77	Miguel Hidalgo (Corralitos)	50100	15	15106	4
78	Ninos Heroes	50100	15	15106	4
79	Nueva Oxtotitlan	50100	15	15106	4
80	Parque De San Mateo	50100	15	15106	10
81	Parques Nacionales	50100	15	15106	4
82	Protinbos	50100	15	15106	4
83	Rincon Del Parque	50100	15	15106	4
84	San Mateo Oxtotitlan	50100	15	15106	4
85	Ex-Hacienda San Jorge	50100	15	15106	10
86	Tlayaca	50100	15	15106	2
87	Tlanepantla	50100	15	15106	2
88	Atotonilco	50100	15	15106	2
89	Lomas De San Mateo	50100	15	15106	10
90	Cultural	50110	15	15106	4
91	Del Deporte	50110	15	15106	4
92	Guadalupe San Buenaventura	50110	15	15106	4
93	Plazas De San Buenaventura	50110	15	15106	10
94	San Buenaventura	50110	15	15106	4
95	Vicente Guerrero	50110	15	15106	4
96	Villas De San Buenaventura	50110	15	15106	10
97	Real Del Bosque	50110	15	15106	10
98	Loma Bonita	50115	15	15106	4
99	Cipres	50120	15	15106	4
100	Federal (Adolfo Lopez Mateos)	50120	15	15106	4
101	Granjas	50120	15	15106	4
102	Morelos 1A Seccion	50120	15	15106	4
103	Morelos 2A Secc	50120	15	15106	4
104	Residencial Colon	50120	15	15106	10
105	Tollocan Infonavit	50120	15	15106	10
106	Zona Militar	50122	15	15106	19
107	Altamirano	50130	15	15106	4
108	Americas	50130	15	15106	4
109	Cuauhtemoc	50130	15	15106	4
110	Francisco Murguia El Ranchito	50130	15	15106	4
111	Universidad	50130	15	15106	4
112	Nueva Santa Maria De Las Rosas	50140	15	15106	4
113	Nueva Santa Maria	50140	15	15106	4
114	Santa Maria De Las Rosas	50140	15	15106	4
115	Valle Don Camilo	50140	15	15106	10
116	Valle Verde	50140	15	15106	4
117	Villas Florencia	50140	15	15106	10
118	Terminal	50140	15	15106	4
119	San Sebastian	50150	15	15106	2
120	Izcalli Ipiem	50150	15	15106	4
121	Izcalli Toluca	50150	15	15106	4
122	Juan Beltran	50150	15	15106	6
123	Progreso	50150	15	15106	4
124	Salvador Sanchez Colin	50150	15	15106	4
125	Vertice	50150	15	15106	10
126	Comision Federal De Electricidad	50150	15	15106	4
127	Santa Ana Tlapaltitlan	50160	15	15106	4
128	Villas De Santa Ana I	50160	15	15106	10
129	Villas De Santa Ana Ii	50160	15	15106	10
130	Villas De Santa Ana Iii	50160	15	15106	10
131	Villas De Santa Ana Iv	50160	15	15106	10
132	Villas De Santa Ana V	50160	15	15106	10
133	Villas De Santa Ana Vi	50160	15	15106	10
134	Villas De Santa Ana Vii	50160	15	15106	10
135	Villas De Santa Ana	50160	15	15106	10
136	La Machincuepa	50168	15	15106	10
137	Santa Maria Zozoquilpan	50168	15	15106	4
138	Heroes Del 5 De Mayo	50170	15	15106	4
139	Isidro Fabela 1A Seccion	50170	15	15106	4
140	Las Haciendas	50170	15	15106	10
141	Ocho Cedros	50170	15	15106	4
142	El Seminario 1A Seccion	50170	15	15106	4
143	El Seminario 2A Seccion	50170	15	15106	4
144	El Seminario 3A Seccion	50170	15	15106	4
145	El Seminario 4A Seccion	50170	15	15106	4
146	El Seminario 5A Seccion	50170	15	15106	4
147	Villa Hogar	50170	15	15106	4
148	Isidro Fabela 2A Seccion	50170	15	15106	4
149	Ocho Cedros 2A Seccion	50170	15	15106	4
150	San Fermin Residencial	50180	15	15106	5
151	Azteca	50180	15	15106	4
152	Bosques De Colon	50180	15	15106	10
153	Del Parque	50180	15	15106	4
154	Hermanos De La Vega	50180	15	15106	4
155	Lazaro Cardenas	50180	15	15106	4
156	Ampliacion Lazaro Cardenas	50180	15	15106	4
157	Moderna De La Cruz	50180	15	15106	4
158	La Magdalena	50190	15	15106	4
159	Benito Juarez	50190	15	15106	4
160	Emiliano Zapata	50190	15	15106	4
161	Eva Samano De Lopez Mateos	50190	15	15106	4
162	Unidad Victoria	50190	15	15106	4
163	San Cristobal Huichochitlan	50200	15	15106	14
164	San Andres Cuexcontitlan	50200	15	15106	14
165	La Trinidad	50200	15	15106	4
166	Barrio San Gabriel	50200	15	15106	4
167	Armando Neyra Chavez	50200	15	15106	4
168	Natividad	50200	15	15106	4
169	La Concepcion	50200	15	15106	4
170	Santa Rosa	50200	15	15106	4
171	San Jose Guadalupe	50200	15	15106	4
172	San Salvador	50200	15	15106	4
173	Paseos Del Pilar	50200	15	15106	10
174	Ejido De La Y Seccion Siete A Revolucion	50205	15	15106	4
175	Jicaltepec Cuexcontitlan	50205	15	15106	4
176	San Diego De Los Padres Cuexcontitlan	50205	15	15106	4
177	San Diego De Los Padres Otzacatipan	50205	15	15106	7
178	San Diego Linares	50206	15	15106	14
179	La Loma Cuexcontitlan	50206	15	15106	7
180	Toluca (Licenciado Adolfo Lopez Mateos)	50209	15	15106	1
181	Fuentes De San Jose	50210	15	15106	10
182	Paseo Arboleda	50210	15	15106	10
183	Aurea	50210	15	15106	10
184	Los Sauces I	50210	15	15106	10
185	Los Sauces Ii	50210	15	15106	10
186	Los Sauces Iii	50210	15	15106	10
187	Ex Hacienda San Jose	50210	15	15106	10
188	Santa Cruz Otzacatipan	50210	15	15106	4
189	Los Sauces Iv	50210	15	15106	4
190	Los Sauces V	50210	15	15106	10
191	Valle De La Hacienda	50210	15	15106	10
192	Hacienda Del Valle Ii	50210	15	15106	10
193	Bosques De Cantabria	50210	15	15106	10
194	La Magdalena Otzacatipan	50210	15	15106	2
195	Villa Mane	50210	15	15106	10
196	Hacienda Del Valle I	50210	15	15106	10
197	Valle De San Jose	50210	15	15106	10
198	Villas Santin	50214	15	15106	10
199	Balcones Santin	50214	15	15106	10
200	Paseos Santin	50214	15	15106	10
201	San Mateo Otzacatipan	50220	15	15106	14
202	Villa Tulipanes	50220	15	15106	10
203	Villas De San Mateo	50220	15	15106	10
204	De Canaleja	50220	15	15106	2
205	Parque Industrial Exportec Ii	50223	15	15106	20
206	Parque Industrial Exportec I	50223	15	15106	20
207	San Miguel Totoltepec	50225	15	15106	14
208	Geovillas Centenario	50225	15	15106	10
209	Nueva San Francisco	50225	15	15106	4
210	Bordo De Las Canastas	50225	15	15106	10
211	Francisco I. Madero	50226	15	15106	4
212	San Pedro Totoltepec	50226	15	15106	14
213	Hacienda La Galia	50226	15	15106	10
214	Sor Juana Ines De La Cruz	50226	15	15106	10
215	San Antonio Abad	50226	15	15106	4
216	La Alameda	50226	15	15106	5
217	La Floresta	50227	15	15106	10
218	Misiones De Santa Esperanza	50227	15	15106	4
219	Geovillas De San Mateo	50227	15	15106	10
220	Rinconadas Del Pilar	50227	15	15106	10
221	Paseos De Toluca	50227	15	15106	10
222	Villas De Santa Monica	50227	15	15106	10
223	La Perla	50228	15	15106	5
224	Crespa Town	50228	15	15106	10
225	Geovillas De La Independencia	50228	15	15106	17
226	Arboleda Iv	50228	15	15106	10
227	Arboleda	50228	15	15106	10
228	Geovillas Los Cedros	50228	15	15106	17
229	Las Fuentes	50228	15	15106	5
230	Villa De San Andres	50228	15	15106	10
231	Los Sabinos	50228	15	15106	10
232	Geovillas De La Independencia Ii	50228	15	15106	17
233	La Crespa	50228	15	15106	2
234	Arboleda V	50228	15	15106	10
235	Fuentes De La Independencia	50228	15	15106	17
236	Las Fuentes Del Ordal	50228	15	15106	10
237	Las Misiones	50230	15	15106	10
238	Villa Toscana	50230	15	15106	10
239	Francisco Villa	50230	15	15106	4
240	San Jose Guadalupe Otzacatipan	50230	15	15106	14
241	San Nicolas Tolentino	50230	15	15106	14
242	San Blas Totoltepec	50230	15	15106	4
243	San Blas Otzacatipan	50230	15	15106	4
244	Parque Industrial Toluca 2000	50233	15	15106	20
245	Parque Industrial Vesta	50233	15	15106	20
246	San Francisco Totoltepec	50235	15	15106	14
247	El Cerrillo Vista Hermosa	50235	15	15106	4
248	Guadalupe Totoltepec	50235	15	15106	2
249	San Francisco	50235	15	15106	4
250	La Constitucion Totoltepec	50236	15	15106	4
251	Arroyo Vista Hermosa	50236	15	15106	4
252	El Carmen Totoltepec	50240	15	15106	4
253	El Olimpo	50240	15	15106	10
254	Prados De Tollocan	50240	15	15106	10
255	Los Ahuehuetes	50240	15	15106	10
256	Santa Maria Totoltepec	50245	15	15106	14
257	Villas Santa Maria (Galaxia)	50245	15	15106	10
258	Jesus Garcia Lovera "El Pilar"	50245	15	15106	4
259	La Arboleda Ii	50245	15	15106	10
260	Campo Real	50245	15	15106	17
261	Los Heroes I	50245	15	15106	10
262	La Arboleda Iii	50245	15	15106	10
263	Maria Bonita	50245	15	15106	10
264	Campo Real I	50245	15	15106	10
265	Campo Real Ii	50245	15	15106	10
266	Campo Real Iii	50245	15	15106	17
267	Las Bugambilias	50245	15	15106	17
268	Residencial La Joya	50245	15	15106	17
269	El Coecillo	50246	15	15106	4
270	Los Heroes Iii	50246	15	15106	10
271	Los Heroes Ii	50246	15	15106	10
272	Las Palomas	50250	15	15106	10
273	San Felipe Tlalmimilolpan	50250	15	15106	14
274	Santa Juanita	50250	15	15106	7
275	La Curva	50250	15	15106	4
276	La Canada	50250	15	15106	4
277	Las Margaritas	50250	15	15106	10
278	Rancho De Maya	50250	15	15106	4
279	La Loma Residencial	50250	15	15106	10
280	Jardines De San Pedro	50253	15	15106	4
281	Dos Rios	50253	15	15106	4
282	Los Alamos	50253	15	15106	4
283	El Calvario	50253	15	15106	4
284	Hacienda Vista Hermosa	50254	15	15106	10
285	Del Panteon	50254	15	15106	2
286	Loma Bonita	50254	15	15106	4
287	Tlala	50254	15	15106	4
288	La Venta	50254	15	15106	2
289	El Mogote	50254	15	15106	2
290	El Fronton	50254	15	15106	4
291	El Mirador	50254	15	15106	2
292	Balcones De San Felipe	50254	15	15106	10
293	El Refugio	50255	15	15106	4
294	Santiago Tlacotepec	50255	15	15106	4
295	San Juan Tilapa Centro	50255	15	15106	4
296	El Durazno	50255	15	15106	4
297	Vista Hermosa	50255	15	15106	4
298	Cristo Rey	50255	15	15106	4
299	Linda Vista	50255	15	15106	4
300	Paraje Tlalmimilolpan	50255	15	15106	4
301	Loma Bonita	50255	15	15106	4
302	Los Pajaritos	50255	15	15106	4
303	Santiago Tlacotepec Centro	50255	15	15106	4
304	El Mirador	50255	15	15106	4
305	Santa Maria	50255	15	15106	4
306	Guadalupe	50255	15	15106	4
307	Agua Bendita	50256	15	15106	4
308	Las Barranquitas	50256	15	15106	4
309	El Canal	50256	15	15106	4
310	El Calvario	50256	15	15106	4
311	La Joya	50257	15	15106	2
312	La Joya	50257	15	15106	4
313	El Cruzado	50257	15	15106	4
314	Benito Juarez	50257	15	15106	4
315	Tollocan	50257	15	15106	4
316	La Joya De Ignacio Esquivel	50257	15	15106	4
317	Apilulco	50257	15	15106	4
318	Loma Bonita	50257	15	15106	4
319	Acuxtitla	50258	15	15106	4
320	El Chamizal	50258	15	15106	4
321	El Mostrante	50258	15	15106	4
322	La Cruz	50258	15	15106	4
323	Puxinco	50258	15	15106	4
324	El Rosario	50258	15	15106	4
325	Guadalupe	50258	15	15106	4
326	Rancho Buenavista	50258	15	15106	4
327	Paraje El Ocote	50258	15	15106	4
328	Atenea	50260	15	15106	10
329	Miramonte	50260	15	15106	10
330	La Rivera	50260	15	15106	10
331	Victoria Residencial	50260	15	15106	5
332	Paseos Del Valle	50260	15	15106	10
333	El Pacifico	50260	15	15106	4
334	Capultitlan Centro	50260	15	15106	4
335	Villas Fontana	50260	15	15106	10
336	Villas Santa Esther	50260	15	15106	10
337	Alejandria	50260	15	15106	10
338	Los Pinos	50263	15	15106	4
339	San Juan Apostol	50263	15	15106	2
340	De Cristo Rey	50263	15	15106	2
341	De La Cruz	50263	15	15106	2
342	La Virgen De Guadalupe	50263	15	15106	2
343	San Isidro Labrador	50263	15	15106	2
344	Del Espiritu Santo	50263	15	15106	2
345	La Santisima Trinidad	50263	15	15106	4
346	La Soledad	50264	15	15106	2
347	San Jose	50264	15	15106	2
348	San Felipe De Jesus	50264	15	15106	2
349	San Judas Tadeo	50264	15	15106	4
350	Las Palmas	50264	15	15106	4
351	San Pablo	50264	15	15106	4
352	San Miguel Zacango	50265	15	15106	4
353	Villas Santa Isabel	50265	15	15106	10
354	Del Panteon	50265	15	15106	2
355	Guadalupe	50265	15	15106	4
356	Sixto Noguez	50265	15	15106	4
357	La Loma	50265	15	15106	4
358	Cacalomacan Centro	50265	15	15106	4
359	La Palma	50265	15	15106	4
360	La Capilla	50265	15	15106	4
361	Sagrado Corazon De Jesus	50265	15	15106	4
362	Tierra Coloradas	50265	15	15106	4
363	San Pedro	50265	15	15106	4
364	El Chorrito	50265	15	15106	4
365	Del Campo	50265	15	15106	4
366	Las Palomas	50265	15	15106	4
367	Sor Juana Ines De La Cruz	50265	15	15106	4
368	San Antonio Buenavista	50266	15	15106	14
369	Tecaxic	50270	15	15106	14
370	Tepetongo	50270	15	15106	2
371	San Pablo	50270	15	15106	4
372	Buenavista	50270	15	15106	2
373	Tlalnepantla	50270	15	15106	2
374	El Pedregal	50270	15	15106	2
375	Pueblo Nuevo (Serraton)	50274	15	15106	4
376	San Marcos Yachihuacaltepec	50280	15	15106	14
377	Los Uribe	50280	15	15106	2
378	Santiago Tlaxomulco Centro	50280	15	15106	4
379	Calixtlahuaca	50280	15	15106	14
380	Junta Local De Caminos	50280	15	15106	10
381	El Tepetate	50280	15	15106	4
382	El Calvario	50280	15	15106	4
383	La Pena	50280	15	15106	4
384	El Pozo Blanco	50283	15	15106	2
385	La Pena	50283	15	15106	2
386	Los Cipreses	50283	15	15106	2
387	Los Pocitos	50284	15	15106	4
388	El Calvario	50284	15	15106	4
389	Tenojo	50284	15	15106	4
390	Las Bugambilias	50285	15	15106	17
391	San Martin Toltepec	50285	15	15106	14
392	La Palma Toltepec	50285	15	15106	2
393	Palmillas	50285	15	15106	2
394	Ojo De Agua	50285	15	15106	4
395	Zimbrones	50285	15	15106	2
396	2 De Marzo	50285	15	15106	4
397	San Marcos Yachihuacaltepec	50285	15	15106	7
398	Lazaro Cardenas	50285	15	15106	4
399	San Isidro	50285	15	15106	15
400	Paseos San Martin	50285	15	15106	6
401	Almoloya De Juarez	50285	15	15106	7
402	Ejido Santa Cruz Atzcapotzaltongo	50290	15	15106	4
403	La Vega	50290	15	15106	10
404	San Pablo Autopan	50290	15	15106	14
405	Jicaltepec Autopan	50290	15	15106	2
406	Bordo Nuevo	50290	15	15106	7
407	El Cerro Del Perico	50290	15	15106	7
408	De Jesus 1Da. Seccion	50290	15	15106	2
409	De Jesus 2Da. Seccion	50290	15	15106	2
410	Del Pozo	50290	15	15106	2
411	El Cerrito	50290	15	15106	4
412	Tejocote	50290	15	15106	4
413	Alcaltunco	50290	15	15106	4
414	Tanamato	50290	15	15106	4
415	Chupascliya	50290	15	15106	4
416	Chichipicas	50290	15	15106	4
417	Santa Cruz Atzcapotzaltongo	50290	15	15106	4
418	La Granja	50290	15	15106	2
419	Parque Industrial Toluca	50293	15	15106	20
420	De Jesus 3A. Seccion	50294	15	15106	2
421	De Santa Cruz	50294	15	15106	2
422	De Pueblo Nuevo	50294	15	15106	2
423	De Santa Maria	50294	15	15106	2
424	Tlachaloya	50294	15	15106	4
425	Villas Los Angeles	50294	15	15106	17
426	Parque Industrial San Cayetano	50295	15	15106	20
427	San Cayetano Morelos	50295	15	15106	14
428	Tlachaloya	50295	15	15106	14
429	San Carlos	50295	15	15106	2
430	San Carlos Autopan	50295	15	15106	4
431	San Jose La Costa	50295	15	15106	7
432	Sebastian Lerdo De Tejada	50295	15	15106	4
433	Tlachaloya 2A Seccion Centro	50295	15	15106	4
434	Aviacion Autopan	50295	15	15106	4
435	Balbuena	50295	15	15106	2
436	San Diego	50295	15	15106	10
437	Real De San Pablo	50295	15	15106	10
438	Galaxia Toluca	50295	15	15106	10
439	Cerrillo Piedras Blancas	50295	15	15106	4
440	Las Jaras San Nicolas	50295	15	15106	4
441	La Trinidad	50295	15	15106	4
442	Julian Escalante	50295	15	15106	4
443	Del Tejocote	50295	15	15106	2
444	San Mateo	50295	15	15106	4
445	San Jose Buenavista	50295	15	15106	2
446	Xicaltepec	50295	15	15106	7
447	Villa De Acambay De Ruiz Castaneda Centro	50300	15	15001	4
448	El Triangulo	50300	15	15001	4
449	Penasco De Dios	50300	15	15001	4
450	Valle De Los Espejos	50300	15	15001	4
451	Endeje	50303	15	15001	14
452	Manuel Hinojosa	50303	15	15001	10
453	Constituyentes	50303	15	15001	4
454	Penascos Residencial	50304	15	15001	10
455	Loma Alta	50304	15	15001	4
456	Reforma	50304	15	15001	4
457	Los Pinos	50304	15	15001	4
458	Independencia	50305	15	15001	4
459	La Camelia	50305	15	15001	4
460	Ninos Heroes	50305	15	15001	4
461	El Nogal	50306	15	15001	4
462	Revolucion	50306	15	15001	4
463	Esdoca Barrio I	50310	15	15001	2
464	Esdoca (Esdoca Centro)	50310	15	15001	14
465	Botidi	50310	15	15001	4
466	Dongu Barrio Dos	50310	15	15001	2
467	La Cumbre	50310	15	15001	15
468	Dateje	50313	15	15001	14
469	Ganzda	50313	15	15001	14
470	Loma Linda	50313	15	15001	14
471	Hacienda Toto	50313	15	15001	16
472	Barrancas	50314	15	15001	14
473	Buenavista	50314	15	15001	14
474	Bovini	50314	15	15001	14
475	La Huerta	50314	15	15001	14
476	Las Golondrinas	50314	15	15001	15
477	Las Pomas Ejido De Dateje	50314	15	15001	15
478	Las Arenas (San Agustin)	50315	15	15001	14
479	Mado Sector Dos	50315	15	15001	15
480	Los Pilares	50315	15	15001	14
481	Santa Maria Las Arenas	50315	15	15001	15
482	Las Trojes	50315	15	15001	14
483	Santa Maria Las Arenas Dos	50315	15	15001	15
484	Boshi Grande	50323	15	15001	14
485	La Manga	50324	15	15001	14
486	Mado Sector Uno	50324	15	15001	15
487	San Antonio Las Palmas	50324	15	15001	15
488	San Juanico Sector Uno	50325	15	15001	14
489	San Nicolas Acambay	50325	15	15001	14
490	La Venta (Barrio La Venta)	50325	15	15001	15
491	San Juanico Sector Dos	50325	15	15001	14
492	La Caridad	50326	15	15001	14
493	San Ildefonso (San Ildefonso Yolotepec)	50326	15	15001	14
494	Boshi Chiquito	50326	15	15001	14
495	San Pedro De Los Metates	50330	15	15001	14
496	Pathe	50333	15	15001	14
497	Boshindo	50333	15	15001	14
498	Hondiga	50333	15	15001	15
499	Agua Limpia	50333	15	15001	14
500	Deshpe	50333	15	15001	14
501	El Medrano	50334	15	15001	15
502	El Fresadero	50335	15	15001	16
503	Chanteje	50335	15	15001	15
504	La Estancia Sector I	50335	15	15001	14
505	La Estancia Sector Ii	50335	15	15001	14
506	Las Chivas (El Cerro)	50335	15	15001	15
507	Loma De San Angel	50336	15	15001	14
508	La Laguna	50336	15	15001	14
509	San Jose Bocto	50336	15	15001	14
510	La Esperanza	50337	15	15001	16
511	La Soledad	50337	15	15001	14
512	Pueblo Nuevo	50337	15	15001	14
513	Guadalupe	50340	15	15001	2
514	Cerrito De Tixmadeje	50340	15	15001	14
515	Hermosa Provincia	50343	15	15001	2
516	Doxteje Centro	50343	15	15001	14
517	Santa Maria Tixmadeje (Tixmadeje Grande)	50343	15	15001	14
518	Tixmadeje Grande Barrio Ii	50343	15	15001	14
519	Tixmadeje Chiquito	50343	15	15001	14
520	Doxteje Barrio Ii	50343	15	15001	2
521	Doxteje Barrio I	50343	15	15001	2
522	Candeje	50343	15	15001	2
523	El Pedregal De Tixmadeje	50343	15	15001	15
524	La Providencia	50343	15	15001	15
525	La Florida	50344	15	15001	14
526	El Ermitano	50344	15	15001	14
527	La Palma	50344	15	15001	14
528	Tixmadeje	50344	15	15001	7
529	Detina	50344	15	15001	7
530	Detina (San Antonio Detina)	50345	15	15001	14
531	Dongu (Dongu Centro)	50345	15	15001	14
532	Dongu Puerto	50345	15	15001	15
533	Dongu Barrio Uno	50345	15	15001	2
534	Huamango (La Mesa De San Miguel Huamango)	50345	15	15001	4
535	Boti (Boti Agostadero)	50350	15	15001	15
536	Los Sauces	50350	15	15001	14
537	La Nopalera	50350	15	15001	2
538	Rincon De San Francisco Shaxni	50353	15	15001	15
539	Puentecillas	50353	15	15001	14
540	Canada Del Gallo	50353	15	15001	14
541	Rincon De Juando	50353	15	15001	15
542	Loma De Enmedio	50353	15	15001	15
543	La Teresa (Santa Teresa)	50354	15	15001	14
544	Conejeras	50354	15	15001	14
545	Muyteje	50354	15	15001	14
546	La Loma (Santa Maria La Loma)	50355	15	15001	4
547	El Capulin (Barrio El Capulin La Loma)	50355	15	15001	2
548	San Agustin La Loma	50355	15	15001	15
549	Las Mangas	50356	15	15001	14
550	Los Toriles	50356	15	15001	14
551	Gando	50356	15	15001	14
552	La Penita	50357	15	15001	2
553	Juando	50357	15	15001	14
554	Los Charcos	50357	15	15001	14
555	San Francisco Shaxni	50357	15	15001	14
556	Agostadero (San Jose Agostadero)	50357	15	15001	14
557	San Francisco Shaxni	50357	15	15001	7
558	Loma Del Fresno	50357	15	15001	15
559	Aculco De Espinoza	50360	15	15003	14
560	Santa Ana Matlavat Primera Manzana	50370	15	15003	4
561	Santa Ana Matlavat Segunda Seccion	50370	15	15003	4
562	Gunyo Oriente	50370	15	15003	14
563	Santa Ana Matlavat Centro	50370	15	15003	14
564	Jurica	50370	15	15003	14
565	Encinillas	50370	15	15003	7
566	Santa Maria Nativitas Segundo Cuartel	50370	15	15003	15
567	La Esperanza	50370	15	15003	7
568	San Francisquito	50370	15	15003	7
569	Taxtho	50370	15	15003	7
570	Arroyo Zarco	50373	15	15003	14
571	San Antonio Arroyo Zarco	50373	15	15003	15
572	Las Lajas	50373	15	15003	15
573	Arroyo Zarco	50373	15	15003	7
574	El Azafran Segunda Manzana	50374	15	15003	15
575	San Martin	50374	15	15003	7
576	El Azafran Centro	50374	15	15003	14
577	El Azafran Tercera Manzana	50374	15	15003	14
578	Fondo	50375	15	15003	14
579	El Bonxhi	50375	15	15003	14
580	Barrancas	50375	15	15003	7
581	El Colorado	50375	15	15003	15
582	Los Gavilanes	50375	15	15003	14
583	La Soledad	50376	15	15003	2
584	Santa Maria Nativitas	50376	15	15003	14
585	Santa Maria Nativitas	50376	15	15003	7
586	Las Animas	50376	15	15003	7
587	Decandeje	50376	15	15003	15
588	Rancho Chapala	50376	15	15003	7
589	Decandeje (Chapala Ejido Decandeje)	50376	15	15003	7
590	Gunyo Centro	50380	15	15003	4
591	San Jeronimo	50380	15	15003	2
592	La Soledad	50380	15	15003	7
593	Gunyo Poniente	50380	15	15003	15
594	El Zethe El Llano	50383	15	15003	15
595	Santiago Oxtoc Toxhie	50383	15	15003	14
596	El Zethe (Jazmin)	50383	15	15003	14
597	Santa Ana Oxtoc Toxhie	50383	15	15003	15
598	Totolopan (Ejido De Totolopan)	50383	15	15003	2
599	San Antonio El Zethe	50383	15	15003	15
600	Nado Buenavista	50384	15	15003	14
601	Los Ailes	50384	15	15003	15
602	San Jeronimo	50385	15	15003	7
603	El Tixhinu	50385	15	15003	15
604	San Joaquin Coscomatepec	50385	15	15003	7
605	Bimbo	50385	15	15003	7
606	San Joaquin Coscomatepec	50386	15	15003	14
607	San Antonio	50386	15	15003	14
608	Higuerillas B	50393	15	15003	15
609	Bane	50393	15	15003	14
610	Bane Primera Manzana	50393	15	15003	7
611	Higuerillas C	50393	15	15003	15
612	Huizachal	50393	15	15003	15
613	La Presita Segundo Cuartel	50394	15	15003	15
614	Loma Alta Cabresteros	50394	15	15003	15
615	La Estancia	50394	15	15003	15
616	La Concepcion	50395	15	15003	7
617	La Concepcion	50396	15	15003	14
618	San Lucas Totolmaloya	50396	15	15003	14
619	El Mogote	50396	15	15003	15
620	San Pedro Denxhi Centro	50397	15	15003	14
621	San Pedro Denxhi Segundo Cuartel	50397	15	15003	7
622	Presa Del Tepozan	50397	15	15003	14
623	La Pera	50397	15	15003	7
624	La Cofradia Grande	50397	15	15003	15
625	El Rincon	50397	15	15003	7
626	Temascalcingo De Jose Maria Velasco	50400	15	15085	14
627	Del Calvario	50400	15	15085	2
628	La Magdalena	50410	15	15085	14
629	Maro	50410	15	15085	2
630	Puruahua	50410	15	15085	2
631	La Magdalena Cruz Blanca	50410	15	15085	2
632	Bonsho	50410	15	15085	2
633	Del Socorro	50410	15	15085	2
634	La Magdalena Bosha	50413	15	15085	2
635	Ahuacatitlan Cuarto Y Quinto Cuartel	50413	15	15085	15
636	Ahuacatitlan Centro	50413	15	15085	14
637	San Mateo El Viejo	50414	15	15085	14
638	San Pedro El Alto	50414	15	15085	14
639	Santa Lucia (Ejido De San Mateo El Viejo)	50414	15	15085	15
640	La Loma De San Mateo	50414	15	15085	15
641	Barrio De Shelle	50414	15	15085	15
642	Andaro	50415	15	15085	2
643	La Corona	50415	15	15085	4
644	Puente	50415	15	15085	2
645	Boshesda	50420	15	15085	14
646	Santiago Coachochitlan	50420	15	15085	14
647	Boqui	50420	15	15085	2
648	Santiago Coachochitlan Barrio Del Rincon	50420	15	15085	4
649	Mesa De Bombaro	50420	15	15085	2
650	Bombaro	50420	15	15085	2
651	Bachini	50420	15	15085	2
652	Pastores Primer Barrio	50423	15	15085	15
653	San Pedro Potla Centro	50423	15	15085	14
654	San Pedro Potla Segundo Barrio	50423	15	15085	15
655	San Pedro Potla Primer Barrio Ejido	50423	15	15085	15
656	Los Pastores (Pastores Segundo Barrio)	50423	15	15085	15
657	San Pedro Potla Tercer Barrio	50423	15	15085	15
658	San Pedro De La Loma	50423	15	15085	15
659	San Francisco Tepeolulco Colonia Lazaro Cardenas	50424	15	15085	4
660	San Francisco Tepeolulco	50424	15	15085	14
661	Santa Ana Yenshu Centro	50424	15	15085	14
662	Santa Ana Yenshu La Mesa	50424	15	15085	15
663	Santa Ana Yenshu Ejido	50424	15	15085	15
664	San Francisco Tepeolulco Tercer Barrio La Mesa	50424	15	15085	2
665	San Francisco Tepeolulco Primer Barrio	50424	15	15085	2
666	San Francisco Tepeolulco Segundo Barrio	50424	15	15085	2
667	San Juanico El Alto (San Juanico)	50425	15	15085	14
668	San Juanico Centro	50425	15	15085	15
669	Juanacatlan	50430	15	15085	14
670	La Huerta	50433	15	15085	14
671	San Francisco Solis	50433	15	15085	14
672	San Vicente Solis	50433	15	15085	14
673	Cuadrilla	50433	15	15085	2
674	Santa Maria Canchesda	50434	15	15085	14
675	Mesa De Santiago (La Mesa)	50434	15	15085	14
676	Mesa De Bani	50434	15	15085	14
677	La Estanzuela	50434	15	15085	14
678	Mesa De Los Garnica	50434	15	15085	14
679	Barrio Las Penas	50434	15	15085	14
680	Los Chamacueros	50434	15	15085	15
681	Estacion Solis (Estacion Alberto Garduno)	50435	15	15085	14
682	Pueblo Nuevo Solis (La Estancia)	50440	15	15085	14
683	Santa Rosa Solis	50443	15	15085	15
684	San Miguel Solis	50443	15	15085	14
685	Santa Maria Solis	50443	15	15085	14
686	San Jose Solis	50443	15	15085	15
687	Ex-Hacienda De Solis	50443	15	15085	14
688	Los Pinos	50443	15	15085	15
689	San Nicolas Solis	50444	15	15085	14
690	Cerritos De Cardenas	50444	15	15085	15
691	Calderas	50444	15	15085	15
692	Mogote De La Campana	50444	15	15085	15
693	El Rodeo	50445	15	15085	15
694	La Mesa Del Venado	50445	15	15085	14
695	Pozo De Las Palomas	50445	15	15085	15
696	San Antonio Solis	50446	15	15085	14
697	San Jose Los Reyes	50446	15	15085	14
698	El Garay	50446	15	15085	14
699	San Jose Ixtapa	50447	15	15085	14
700	El Tejocote (La Loma)	50447	15	15085	15
701	Guadalupe Ixtapa	50447	15	15085	14
702	Ixtapa	50447	15	15085	14
703	Atlacomulco De Fabela Centro	50450	15	15014	4
704	Felipe Urena	50453	15	15014	4
705	Morelos	50453	15	15014	4
706	Bongoni	50453	15	15014	4
707	2 De Abril	50453	15	15014	4
708	El Arbolito	50453	15	15014	4
709	2Da. Seccion Electricistas	50454	15	15014	10
710	El Calvario	50454	15	15014	4
711	Isidro Fabela	50454	15	15014	4
712	San Martin	50454	15	15014	4
713	Granjas	50454	15	15014	4
714	Quinta Mercedes	50455	15	15014	10
715	Cuatro Milpas	50455	15	15014	4
716	La Mora	50455	15	15014	4
717	Atlavilla	50455	15	15014	10
718	Miguel Portillo Saldana	50455	15	15014	10
719	Jose Vasconcelos	50455	15	15014	10
720	Las Mercedes	50455	15	15014	4
721	Las Fuentes	50455	15	15014	4
722	La Ascension	50455	15	15014	4
723	Valle De Los Sauces	50455	15	15014	10
724	Issemym	50455	15	15014	10
725	Rio Lerma (Tic Ti)	50456	15	15014	4
726	La Garita	50457	15	15014	4
727	El Jazmin	50457	15	15014	4
728	Atenas	50457	15	15014	4
729	La Cruz	50457	15	15014	4
730	Ampliacion La Garita	50457	15	15014	4
731	Parque Industrial Atlacomulco	50458	15	15014	20
732	San Bartolo Lanzados	50460	15	15014	14
733	Lagunita Cantashi	50460	15	15014	15
734	Cerrito Colorado	50463	15	15014	14
735	Tierras Blancas	50463	15	15014	14
736	Diximoxi	50464	15	15014	14
737	San Bartolo El Arenal	50464	15	15014	14
738	Maye El Fresno	50464	15	15014	15
739	La Mesa De Chosto	50465	15	15014	14
740	Santo Domingo Shomeje	50465	15	15014	14
741	Chosto De Los Jarros	50466	15	15014	14
742	San Pablo Atotonilco	50470	15	15014	14
743	El Salto	50473	15	15014	14
744	Monte Maria (El Nogal)	50473	15	15014	15
745	El Rincon De La Candelaria	50474	15	15014	14
746	Tecoac (Santa Maria Nativitas)	50474	15	15014	14
747	San Jose Del Tunal	50475	15	15014	14
748	San Ignacio De Loyola	50475	15	15014	14
749	San Luis Boro	50475	15	15014	14
750	Dolores La Joya	50476	15	15014	14
751	El Magueyal	50476	15	15014	15
752	San Francisco Chalchihuapan	50480	15	15014	14
753	San Felipe Pueblo Nuevo	50483	15	15014	14
754	Santiago Acutzilapan	50483	15	15014	14
755	San Antonio Enchisi	50484	15	15014	14
756	San Pedro Del Rosal	50485	15	15014	14
757	Nueva Espana (Ejido San Lorenzo Tlacotepec)	50486	15	15014	4
758	Las Manzanas (La Joya)	50486	15	15014	15
759	San Lorenzo Tlacotepec	50486	15	15014	14
760	Santa Cruz Bombatevi	50486	15	15014	14
761	Cuendo	50486	15	15014	14
762	El Espejel	50486	15	15014	15
763	La Palma	50487	15	15014	14
764	Las Tarrias	50487	15	15014	15
765	Bombatevi (Ejido Santa Cruz Bombatevi)	50487	15	15014	7
766	San Juan De Los Jarros	50490	15	15014	14
767	Bobashi De Guadalupe	50493	15	15014	14
768	Manto Del Rio	50494	15	15014	7
769	Manto Del Rio	50495	15	15014	14
770	San Jose Toxi	50496	15	15014	14
771	San Jeronimo De Los Jarros	50497	15	15014	14
772	San Andres Timilpan	50500	15	15102	14
773	N Zititi	50503	15	15102	2
774	N Teje	50503	15	15102	2
775	M Bodo	50503	15	15102	2
776	N Gunzda	50504	15	15102	2
777	Aguacate	50504	15	15102	2
778	N Zola	50505	15	15102	2
779	Campo Santo	50505	15	15102	2
780	Segunda Manzana	50505	15	15102	2
781	Primera Manzana De Barrio Iturbide	50507	15	15102	2
782	Segunda Manzana De Barrio Iturbide	50507	15	15102	2
783	De Ocampo	50507	15	15102	2
784	Primera Manzana De San Nicolas(Puerto San Nicolas)	50508	15	15102	14
785	Segunda Manzana De San Nicolas	50508	15	15102	4
786	Primera Manzana De Zaragoza	50509	15	15102	14
787	Segunda Manzana De Zaragoza	50509	15	15102	4
788	Tercera Manzana De Zaragoza	50509	15	15102	2
789	Huapango	50510	15	15102	14
790	Primera Manzana Barrio De Hidalgo	50520	15	15102	2
791	Iturbide (La Campesina)	50520	15	15102	2
792	Lomas De Emiliano Zapata (Las Lomas)	50523	15	15102	4
793	Segunda Manzana De Barrio Morelos	50524	15	15102	2
794	Tercera Manzana De Barrio Morelos	50525	15	15102	2
795	Primera Manzana De Barrio Morelos	50525	15	15102	2
796	Agua Bendita	50525	15	15102	15
797	Segunda Manzana De Barrio Hidalgo	50525	15	15102	15
798	Tercera Manzana De Barrio Iturbide Ixcaja	50525	15	15102	2
799	Segunda Manzana Del Pueblo De Rincon De Bucio	50526	15	15102	2
800	Primera Manzana Del Pueblo De Rincon De Bucio	50526	15	15102	14
801	Primera Manzana De Canada De Lobos	50526	15	15102	14
802	Segunda Manzana De Canada De Lobos	50526	15	15102	2
803	Tercera Manzana Del Pueblo De Rincon De Bucio	50527	15	15102	2
804	El Palmito (San Jose El Palmito)	50528	15	15102	14
805	Quinto Barrio Santiaguito Maxda (Enzda)	50540	15	15102	2
806	San Antonio Yondeje	50540	15	15102	14
807	Santiaguito Maxda	50540	15	15102	14
808	San Bartolo Morelos	50550	15	15056	14
809	Primero (La Calavera)	50553	15	15056	2
810	La Cofradia	50553	15	15056	15
811	La Palma	50554	15	15056	15
812	La Malinche	50554	15	15056	15
813	Cuarto (La Loma)	50554	15	15056	2
814	La Canada (San Marcos Tlazalpan)	50559	15	15056	15
815	Xhinte De Lagos	50559	15	15056	14
816	Los Corralitos	50560	15	15056	15
817	Santa Clara De Juarez	50560	15	15056	14
818	El Cerrito	50560	15	15056	15
819	Los Negritos	50560	15	15056	16
820	La Cruz (San Simon La Cruz)	50563	15	15056	15
821	San Sebastian Buenos Aires (San Sebastian)	50564	15	15056	14
822	San Jose El Quelite	50565	15	15056	15
823	La Lagunilla	50565	15	15056	15
824	El Reino	50565	15	15056	15
825	Las Cenizas (Ejido De Santa Clara)	50565	15	15056	15
826	Ejido De San Antonio	50566	15	15056	15
827	Santa Cruz	50566	15	15056	15
828	Santa Cruz	50566	15	15056	7
829	San Antonio Trojes (Rancho Trojes)	50566	15	15056	16
830	Cuarto (La Trampa)	50566	15	15056	2
831	San Jose La Epifania	50567	15	15056	15
832	Las Tinajas	50567	15	15056	15
833	Tlalpujahuilla	50570	15	15056	14
834	De Xicani	50573	15	15056	2
835	San Lorenzo Malacota	50574	15	15056	14
836	Loma De Buenavista	50575	15	15056	15
837	Caxboncuac	50583	15	15056	14
838	San Gregorio Macapexco	50584	15	15056	14
839	San Gregorio Macapexco Barrio Segundo	50584	15	15056	14
840	San Antonio	50584	15	15056	15
841	Tercero	50584	15	15056	2
842	Laguna Seca	50590	15	15056	15
843	San Marcos Tlazalpan	50590	15	15056	14
844	Benito Juarez	50590	15	15056	4
845	Francisco I. Madero	50596	15	15056	4
846	La Finca	50596	15	15056	15
847	La Beltran	50597	15	15056	15
848	El Oro De Hidalgo	50600	15	15064	14
849	El Carmen	50600	15	15064	4
850	San Rafael	50600	15	15064	4
851	Santiago Oxtempan	50601	15	15064	14
852	Francisco I Madero	50603	15	15064	4
853	Monte Alto	50603	15	15064	4
854	Cuauhtemoc	50604	15	15064	4
855	La Estrellita	50610	15	15064	2
856	Aquiles Serdan	50610	15	15064	4
857	Benito Juarez	50610	15	15064	4
858	San Nicolas El Oro (Agua Escondida)	50613	15	15064	7
859	San Nicolas Tultenango	50614	15	15064	14
860	Santiago Oxtempan	50614	15	15064	7
861	La Nopalera	50615	15	15064	14
862	Estacion Tultenango (Tultenango)	50615	15	15064	13
863	El Mogote	50615	15	15064	14
864	Venta Del Aire	50616	15	15064	14
865	La Soledad	50616	15	15064	14
866	San Isidro Ejido De Tapaxco	50617	15	15064	15
867	Santa Rosa De Lima	50625	15	15064	14
868	Las Penitas	50625	15	15064	2
869	Santa Rosa De Guadalupe	50625	15	15064	14
870	San Nicolas El Oro (San Nicolas)	50626	15	15064	14
871	Lazaro Cardenas	50627	15	15064	15
872	Loma Del Capulin	50627	15	15064	15
873	Presa Brockman	50627	15	15064	14
874	La Loma De La Cima	50627	15	15064	14
875	Santa Cruz El Tejocote (El Tejocote)	50627	15	15064	14
876	Cerro Lloron	50627	15	15064	15
877	El Gigante	50627	15	15064	15
878	Llanito Cuatro	50627	15	15064	14
879	Tapaxco	50630	15	15064	14
880	Yomeje	50630	15	15064	15
881	Bassoco De Hidalgo	50633	15	15064	15
882	Adolfo Lopez Mateos	50633	15	15064	14
883	La Jordana	50633	15	15064	14
884	La Palma	50633	15	15064	14
885	Citeje	50634	15	15064	14
886	San Isidro, Pueblo Nuevo De Los Angeles	50634	15	15064	2
887	Benemerito Pueblo Nuevo De Los Angeles	50634	15	15064	2
888	Pueblo Nuevo De Los Angeles	50634	15	15064	15
889	Endotejiare	50635	15	15064	14
890	La Mesa	50635	15	15064	14
891	La Magdalena Morelos	50635	15	15064	14
892	Laguna Seca	50636	15	15064	14
893	La Concepcion (La Concepcion Segunda)	50637	15	15064	14
894	Buenavista	50637	15	15064	14
895	San Juan Bosco	50637	15	15064	14
896	Concepcion Primera	50637	15	15064	15
897	Fernando Orozco Y Berra	50640	15	15074	4
898	Heroes De La Independencia	50640	15	15074	4
899	La Venta	50640	15	15074	4
900	Las Huertas	50640	15	15074	10
901	Progreso	50640	15	15074	4
902	La Cabecera Concepcion	50640	15	15074	2
903	Ejido De San Felipe Del Progreso	50640	15	15074	4
904	San Felipe Del Progreso Centro	50640	15	15074	4
905	Ejidal	50640	15	15074	4
906	Jose Maria Morelos	50640	15	15074	4
907	Las Colonias	50640	15	15074	4
908	La Teneria	50640	15	15074	4
909	La Cabecera	50653	15	15074	7
910	Tunal Nenaxi	50653	15	15074	7
911	El Agostadero Ejido De San Juan Jalpa	50653	15	15074	2
912	La Esperanza	50653	15	15074	4
913	Guadalupe	50653	15	15074	4
914	Flor De Maria	50653	15	15074	15
915	San Juan Jalpa Centro	50653	15	15074	14
916	San Juan Jalpa	50654	15	15074	7
917	Las Torres, San Lucas Ocotepec	50655	15	15074	2
918	Calvario Buenavista	50655	15	15074	14
919	El Carmen Ocotepec	50655	15	15074	14
920	Palmillas	50655	15	15074	14
921	San Lucas Ocotepec	50655	15	15074	14
922	La Concepcion Chico (El Centro)	50655	15	15074	15
923	Plateros Palmillas	50655	15	15074	4
924	Palmillas	50655	15	15074	7
925	Guadalupe, San Lucas Ocotepec	50655	15	15074	15
926	Vicente Guerrero	50655	15	15074	4
927	El Tunal	50656	15	15074	14
928	El Obraje	50656	15	15074	14
929	San Jose Del Rincon Centro	50660	15	15124	14
930	San Jose Del Rincon	50660	15	15124	7
931	El Capulin San Miguel Del Centro	50663	15	15124	15
932	Guadalupe Del Pedregal El Calvario	50663	15	15124	15
933	La Puerta San Miguel Del Centro	50663	15	15124	15
934	Las Rosas San Miguel Del Centro	50663	15	15124	2
935	San Francisco De La Loma Segunda Seccion	50663	15	15124	15
936	Guarda De Guadalupe	50663	15	15124	14
937	Rosa De La Palma	50663	15	15124	15
938	Santa Cruz Del Rincon	50663	15	15124	14
939	La Soledad El Guarda	50663	15	15124	14
940	San Onofre Centro	50663	15	15124	14
941	Jesus Carranza	50663	15	15124	14
942	San Miguel Del Centro	50663	15	15124	14
943	El Porvenir	50663	15	15124	14
944	San Francisco Solo	50663	15	15124	14
945	Cedro De La Manzana	50663	15	15124	14
946	Guadalupe Del Pedregal	50663	15	15124	14
947	Guadalupe Del Pedregal La Palma	50663	15	15124	14
948	San Francisco De La Loma	50663	15	15124	14
949	Pathe Mula De Los Cedros	50663	15	15124	14
950	El Consuelo	50663	15	15124	7
951	San Juan Evangelista Fraccion X	50663	15	15124	15
952	La Cuadrilla San Miguel Del Centro	50663	15	15124	14
953	Emiliano Zapata Ampliacion La Mesa	50663	15	15124	4
954	San Onofre	50663	15	15124	7
955	El Guarda Ejido	50663	15	15124	15
956	Las Escobas Del Agua San Jeronimo De Los Dolores	50664	15	15124	2
957	San Miguel Agua Bendita Uno	50664	15	15124	15
958	Buenavista Casa Blanca	50664	15	15124	14
959	Estacion La Trinidad	50664	15	15124	14
960	San Miguel Agua Bendita	50664	15	15124	14
961	San Miguel Chisda	50664	15	15124	14
962	El Valerio	50664	15	15124	14
963	San Jeronimo De Los Dolores	50664	15	15124	14
964	La Soledad	50664	15	15124	7
965	San Isidro La Trinidad	50664	15	15124	14
966	Concepcion Del Monte	50665	15	15124	14
967	San Joaquin Del Monte	50665	15	15124	14
968	Yondece Del Cedro	50665	15	15124	14
969	Fabrica Concepcion	50665	15	15124	14
970	La Esperanza	50665	15	15124	14
971	La Trinidad Concepcion	50665	15	15124	14
972	Guadalupe Buenavista	50665	15	15124	14
973	Buenavista Casa Blanca	50665	15	15124	7
974	Guadalupe Chico	50665	15	15124	14
975	San Felipe De Jesus	50666	15	15124	14
976	Rosa San Antonio Concepcion Del Monte	50666	15	15124	2
977	Purungueo	50666	15	15124	14
978	Canoas San Felipe De Jesus	50666	15	15124	2
979	Falda Loma	50666	15	15124	14
980	Palo Amarillo	50667	15	15124	14
981	Rosa De Palo Amarillo	50667	15	15124	14
982	San Jeronimo Pilitas	50667	15	15124	14
983	Pancho Maya	50667	15	15124	14
984	Garatachea	50667	15	15124	14
985	Cevati	50667	15	15124	14
986	Guadalupe Las Cabras	50667	15	15124	14
987	Las Palomas	50667	15	15124	15
988	El Calvario Concepcion De La Venta	50668	15	15124	2
989	Guarda La Lagunita El Pueblito	50668	15	15124	15
990	Concepcion La Venta	50668	15	15124	14
991	Fabrica Pueblo Nuevo	50668	15	15124	14
992	Guarda De San Antonio Buenavista	50668	15	15124	14
993	Santa Cruz Del Tejocote	50668	15	15124	14
994	Cieneguillas	50668	15	15124	15
995	Sanacoche Centro	50668	15	15124	14
996	Guarda La Lagunita El Potrero	50668	15	15124	15
997	Benito Juarez Santa Cruz Del Tejocote	50668	15	15124	4
998	El Tepetate Guarda De San Antonio Buenavista	50668	15	15124	14
999	Fabrica Pueblo Nuevo Monte Alto	50668	15	15124	14
1000	El Salto La Venta	50668	15	15124	14
1001	Guarda San Antonio Plaza De Gallos	50668	15	15124	14
1002	San Bartolo Guarda La Lagunita	50668	15	15124	2
1003	Sanacoche	50668	15	15124	7
1004	Sabaneta Quintana	50668	15	15124	14
1005	Canoas Guarda La Lagunita	50668	15	15124	2
1006	La Mesa La Lagunita	50668	15	15124	2
1007	Las Rosas	50668	15	15124	15
1008	Las Tinajas	50668	15	15124	4
1009	Loma Bonita Guarda La Lagunita	50668	15	15124	2
1010	El Ocho El Pintal	50670	15	15124	2
1011	Providencia Ejido El Deposito	50670	15	15124	14
1012	Santa Juanita El Deposito	50670	15	15124	2
1013	Los Lobos Segunda Seccion	50670	15	15124	14
1014	La Palma El Deposito	50670	15	15124	2
1015	El Llano San Juan Palo Seco	50670	15	15124	2
1016	San Antonio El Deposito	50670	15	15124	2
1017	El Pintal El Deposito	50670	15	15124	2
1018	La Curva El Deposito	50670	15	15124	14
1019	El Llano De Las Rosas	50670	15	15124	2
1020	El Llano Grande Jaltepec	50673	15	15124	2
1021	El Toril Ejido La Soledad	50673	15	15124	2
1022	Jaltepec Centro	50673	15	15124	14
1023	Loma Del Rancho	50673	15	15124	14
1024	Santiago Gigante Jaltepec	50673	15	15124	14
1025	Los Pintados	50673	15	15124	7
1026	El Rancho Jaltepec	50673	15	15124	2
1027	Los Pintados	50674	15	15124	15
1028	San Antonio Pueblo Nuevo	50674	15	15124	14
1029	Santa Rita Pueblo Nuevo	50674	15	15124	15
1030	El Lindero Pueblo Nuevo	50674	15	15124	2
1031	El Pintado Pueblo Nuevo	50674	15	15124	2
1032	Santa Ana Pueblo Nuevo	50674	15	15124	2
1033	El 44 Pueblo Nuevo	50674	15	15124	2
1034	El Cerrito Pueblo Nuevo	50674	15	15124	2
1035	Agua Zarca Pueblo Nuevo	50674	15	15124	14
1036	Santa Cruz Pueblo Nuevo	50674	15	15124	2
1037	De Dolores	50674	15	15124	15
1038	Loma Grande San Antonio Pueblo Nuevo	50675	15	15124	2
1039	San Diego Pueblo Nuevo	50675	15	15124	2
1040	El Quelite Pueblo Nuevo	50675	15	15124	2
1041	La Magdalena San Juan Palo Seco	50676	15	15124	2
1042	Puentecillas El Deposito	50676	15	15124	2
1043	Fundereje El Deposito	50676	15	15124	2
1044	El Cable Ejido El Deposito	50676	15	15124	14
1045	Remege El Deposito	50676	15	15124	7
1046	El Fresno El Deposito	50676	15	15124	2
1047	San Juan Palo Seco Centro	50676	15	15124	14
1048	Los Cedros San Juan Palo Seco	50676	15	15124	2
1049	Loma Del Cedro El Deposito	50676	15	15124	15
1050	La Mesa	50677	15	15124	14
1051	San Antonio Palo Seco Barrio La Mesa	50677	15	15124	14
1052	La Trampa Grande	50677	15	15124	15
1053	Canada Del Sauco	50677	15	15124	14
1054	Chivati La Mesa	50677	15	15124	2
1055	El Huizache	50677	15	15124	14
1056	Yondece El Grande	50677	15	15124	14
1057	El Lijadero La Mesa	50677	15	15124	2
1058	Minita Del Cedro Uno	50678	15	15124	14
1059	Las Rosas	50678	15	15124	14
1060	Los Lobos Centro	50678	15	15124	14
1061	San Joaquin Lamillas Centro	50678	15	15124	14
1062	Minita Del Cedro Dos	50678	15	15124	14
1063	La Chispa	50678	15	15124	14
1064	El Puente Barrio De Las Rosas	50678	15	15124	14
1065	La Trampa Chica	50678	15	15124	14
1066	San Ramon Las Rosas	50678	15	15124	2
1067	San Joaquin Lamillas	50678	15	15124	2
1068	Emilio Portes Gil	50680	15	15074	14
1069	Tepetitlan Emilio Portes Gil	50683	15	15074	2
1070	Tungareo, Emilio Portes Gil	50683	15	15074	2
1071	San Pedro El Alto	50684	15	15074	14
1072	San Pedro El Chico	50684	15	15074	7
1073	Santa Cruz, San Pedro El Alto	50684	15	15074	2
1074	San Jose, Ejido De San Pedro El Alto	50684	15	15074	2
1075	Las Animas, Ejido De San Pedro El Alto	50684	15	15074	2
1076	Tierra Blanca, Ejido De San Pedro El Alto	50684	15	15074	2
1077	Zaragoza, Ejido De Fresno Nichi	50685	15	15074	2
1078	Fresno Nichi	50685	15	15074	14
1079	San Jeronimo Mavati	50685	15	15074	14
1080	San Nicolas Mavati	50685	15	15074	14
1081	Charcos Azules San Jeronimo Mavati	50685	15	15074	2
1082	Las Presas, Ejido De San Jeronimo Mavati	50685	15	15074	2
1083	Rancho La Virgen San Pedro El Alto	50685	15	15074	15
1084	Cerro De La Luna Del Fresno Nichi	50685	15	15074	2
1085	San Juan Cote	50686	15	15074	7
1086	El Rincon Santa Anna Nichi Ejido	50686	15	15074	2
1087	San Juan Cote Centro	50686	15	15074	14
1088	Guadalupe Cote	50686	15	15074	14
1089	San Antonio De Las Huertas	50686	15	15074	14
1090	San Miguel La Labor	50686	15	15074	14
1091	Santa Ana Nichi	50686	15	15074	14
1092	Santa Ana Nichi	50686	15	15074	7
1093	Tres Estrellas	50686	15	15074	14
1094	La Virgen	50686	15	15074	15
1095	Agua Zarca Nichi	50686	15	15074	15
1096	Las Palomas, Santa Ana Nichi	50686	15	15074	2
1097	El Llano Santa Ana Nichi Ejido	50686	15	15074	2
1098	Dolores Hidalgo	50687	15	15074	14
1099	San Agustin Mextepec	50687	15	15074	14
1100	San Antonio Mextepec	50687	15	15074	14
1101	San Jeronimo Bonchete	50687	15	15074	14
1102	Santa Cruz Mextepec	50687	15	15074	14
1103	La Constitucion, San Antonio Mextepec	50687	15	15074	4
1104	Purisima Concepcion Mayorazgo (Mayorazgo)	50693	15	15074	14
1105	Estutempan	50693	15	15074	15
1106	Dios Padre	50694	15	15074	14
1107	Calvario Del Carmen	50694	15	15074	14
1108	San Nicolas Guadalupe	50694	15	15074	14
1109	La Virgen	50694	15	15074	7
1110	Ejido Zaragoza	50694	15	15074	15
1111	Mesa De La Aguita	50694	15	15074	15
1112	San Francisco San Nicolas Guadalupe	50694	15	15074	2
1113	La Cienega	50695	15	15074	15
1114	San Antonio La Cienega (La Rosa)	50695	15	15074	14
1115	La Soledad	50695	15	15074	15
1116	Boreje De San Antonio La Cienega	50695	15	15074	2
1117	Encinillas De San Antonio La Cienega	50695	15	15074	15
1118	Ampliacion De San Antonio La Cienega	50695	15	15074	15
1119	El Salto San Antonio La Cienega	50695	15	15074	2
1120	Chichilpa	50695	15	15074	7
1121	La Canada San Antonio La Cienega	50695	15	15074	2
1122	La Manzana	50695	15	15074	15
1123	La Concepcion Chico	50696	15	15074	7
1124	Ejido De Tlalchichilpa	50696	15	15074	15
1125	Dotegiare	50696	15	15074	14
1126	Chichilpa	50696	15	15074	14
1127	Rioyos Buenavista	50696	15	15074	14
1128	San Juan Evangelista	50696	15	15074	7
1129	La Carrera	50696	15	15074	15
1130	San Juan Rioyos	50696	15	15074	14
1131	La Mesa, Rioyos Buenavista	50696	15	15074	2
1132	Choteje	50697	15	15074	14
1133	San Pablo Tlalchichilpa	50697	15	15074	14
1134	Tlalchichilpa	50697	15	15074	15
1135	Rincon De Los Pirules	50697	15	15074	14
1136	Santa Rita De La Cuesta	50697	15	15074	7
1137	La Era San Pablo Tlalchichilpa	50697	15	15074	2
1138	San Francisco Ejido De San Pablo Tlalchichilpa	50697	15	15074	2
1139	Rosa Del Calvario	50697	15	15074	15
1140	Santa Cruz De San Pablo Tlalchichilpa	50697	15	15074	2
1141	Jocotitlan	50700	15	15048	14
1142	San Juan	50700	15	15048	2
1143	San Agustin	50700	15	15048	2
1144	Santo Domingo	50700	15	15048	2
1145	Benito Juarez	50710	15	15048	4
1146	El Satelite	50710	15	15048	4
1147	Emiliano Zapata	50710	15	15048	4
1148	Concepcion Caro	50710	15	15048	14
1149	San Miguel Tenochtitlan	50710	15	15048	14
1150	La Presa	50710	15	15048	4
1151	San Andres	50710	15	15048	4
1152	Santa Maria Citendeje	50713	15	15048	14
1153	Los Martinez	50714	15	15048	16
1154	San Jose	50715	15	15048	2
1155	San Juan Coajomulco	50715	15	15048	14
1156	Santa Cruz Chico	50715	15	15048	2
1157	San Juan Coajomulco	50716	15	15048	4
1158	Santiago Casandeje	50717	15	15048	14
1159	San Marcos Coajomulco	50717	15	15048	14
1160	Ex-Hacienda Alcibar	50717	15	15048	16
1161	San Jose Boqui	50720	15	15048	14
1162	Santiago Yeche	50724	15	15048	14
1163	Las Fuentes Yeche	50724	15	15048	15
1164	Boyecha	50724	15	15048	2
1165	La Luz	50724	15	15048	2
1166	Tula	50724	15	15048	2
1167	El Lindero	50724	15	15048	2
1168	Huemetla	50724	15	15048	14
1169	San Mateo Ixtlahuaca	50725	15	15048	15
1170	San Jacinto	50725	15	15048	2
1171	La Soledad	50725	15	15048	2
1172	El Huerto	50726	15	15048	15
1173	La Venta Yeche	50726	15	15048	15
1174	Meje	50726	15	15048	14
1175	San Francisco Cheje	50726	15	15048	14
1176	15 De Agosto	50726	15	15048	2
1177	Cheje	50726	15	15048	7
1178	Tiacaque	50726	15	15048	14
1179	San Dimas	50726	15	15048	15
1180	Providencia	50726	15	15048	7
1181	La Providencia	50727	15	15048	14
1182	Los Reyes	50727	15	15048	14
1183	Enguindo San Isidro	50733	15	15048	2
1184	El Progreso	50733	15	15048	2
1185	La Teneria	50733	15	15048	2
1186	Los Javieres	50733	15	15048	2
1187	San Jose De Villeje	50734	15	15048	15
1188	San Joaquin	50734	15	15048	2
1189	Las Animas Villeje	50734	15	15048	14
1190	Legorreta	50734	15	15048	15
1191	Santa Clara	50734	15	15048	2
1192	Pasteje	50734	15	15048	2
1193	Guadalupe	50734	15	15048	2
1194	Ex-Hacienda San Jose Villeje	50734	15	15048	15
1195	Mavoro	50736	15	15048	14
1196	Siffari	50736	15	15048	14
1197	Zacualpan	50736	15	15048	14
1198	La Era	50736	15	15048	2
1199	Ojo De Agua	50736	15	15048	14
1200	La Manga	50736	15	15048	2
1201	Santa Monica	50736	15	15048	15
1202	Chivoro	50737	15	15048	2
1203	Santa Maria Endare	50737	15	15048	14
1204	La Venta	50737	15	15048	2
1205	La Loma De Endare	50737	15	15048	2
1206	El Ruso	50737	15	15048	2
1207	Buenavista	50737	15	15048	2
1208	Ixtlahuaca De Rayon Centro	50740	15	15042	14
1209	Sedue	50740	15	15042	4
1210	San Francisco De Asis	50740	15	15042	4
1211	Profedix I	50740	15	15042	4
1212	Profedix Ii	50740	15	15042	4
1213	La Concepcion De Los Banos	50740	15	15042	7
1214	Los Reyes	50740	15	15042	10
1215	San Pedro	50740	15	15042	2
1216	Magisterial	50740	15	15042	10
1217	Quimico Jose Donaciano Y Mier	50744	15	15042	10
1218	Issemym	50744	15	15042	10
1219	Jalpa De Los Banos	50750	15	15042	14
1220	San Antonio De Los Remedios	50750	15	15042	14
1221	Jalpa De Dolores	50750	15	15042	15
1222	20 De Noviembre	50750	15	15042	7
1223	Guadalupe Del Rio	50753	15	15042	4
1224	San Francisco Del Rio	50753	15	15042	15
1225	Cuauhtemoc	50753	15	15042	4
1226	San Cristobal De Los Banos	50754	15	15042	14
1227	La Concepcion De Los Banos	50754	15	15042	14
1228	Atotonilco	50754	15	15042	7
1229	La Concepcion De Los Banos Primero	50754	15	15042	7
1230	San Pedro De Los Banos	50755	15	15042	14
1231	Casa Blanca	50755	15	15042	2
1232	San Ignacio Del Pedregal	50760	15	15042	14
1233	Santa Ana La Ladera	50760	15	15042	14
1234	San Isidro Boxipe	50760	15	15042	14
1235	Santa Ana Ixtlahuaca (Santa Ana Ixtlahuacingo)	50760	15	15042	14
1236	Shira	50764	15	15042	2
1237	La Concepcion Enyege	50770	15	15042	14
1238	Dolores Enyege	50770	15	15042	14
1239	La Guadalupana (El Sauco)	50770	15	15042	14
1240	San Andres Del Pedregal	50770	15	15042	14
1241	San Juan De Las Manzanas	50770	15	15042	14
1242	San Miguel Enyege	50770	15	15042	14
1243	El Rincon De Los Perales	50770	15	15042	15
1244	Emiliano Zapata (Santo Domingo)	50770	15	15042	14
1245	La Bandera	50770	15	15042	2
1246	Guadalupe Cachi	50773	15	15042	14
1247	San Pablo De Los Remedios	50773	15	15042	14
1248	Santo Domingo De Guzman	50773	15	15042	14
1249	San Mateo Ixtlahuaca	50773	15	15042	14
1250	San Jose Del Rio	50773	15	15042	15
1251	El Tecomate	50773	15	15042	2
1252	Santo Domingo Huereje	50774	15	15042	2
1253	San Francisco De Guzman	50774	15	15042	15
1254	Trojes	50774	15	15042	2
1255	Santa Maria Del Llano	50774	15	15042	14
1256	San Bartolo Del Llano	50774	15	15042	14
1257	Francisco I Madero	50774	15	15042	4
1258	Huereje	50774	15	15042	7
1259	Luis Donaldo Colosio	50774	15	15042	4
1260	Numero 5	50774	15	15042	2
1261	Numero 9	50774	15	15042	2
1262	San Jose Huereje	50774	15	15042	15
1263	Ignacio Zaragoza	50774	15	15042	4
1264	San Miguel El Alto (Ranchos Viejos)	50775	15	15042	14
1265	San Ildefonso	50780	15	15042	14
1266	San Lorenzo Toxico	50780	15	15042	14
1267	San Lorenzo Toxico Manzana Sexta	50780	15	15042	7
1268	San Lorenzo Toxico Manzana Septima	50780	15	15042	7
1269	San Lorenzo Toxico Manzana Octava	50780	15	15042	7
1270	San Francisco Ixtlahuaca	50780	15	15042	14
1271	San Francisco	50780	15	15042	15
1272	San Antonio Bonixi	50783	15	15042	14
1273	San Joaquin El Junco	50783	15	15042	2
1274	San Pedro La Cabecera	50783	15	15042	2
1275	La Purisima	50783	15	15042	7
1276	San Joaquin La Cabecera	50783	15	15042	2
1277	San Jeronimo La Canada	50783	15	15042	14
1278	Hacienda La Purisima	50783	15	15042	10
1279	San Jeronimo Ixtapantongo	50785	15	15042	14
1280	San Jeronimo Ixtlapantongo	50785	15	15042	7
1281	Jiquipilco	50800	15	15047	14
1282	Manzana Primera La Capilla	50810	15	15047	15
1283	Manzana Tercera Panthe	50810	15	15047	15
1284	Manzana Segunda	50810	15	15047	15
1285	Manzana Tercera Juashi	50810	15	15047	15
1286	Manzana Tercera (Bodo)	50810	15	15047	15
1287	Manzana Primera Parte Alta	50810	15	15047	4
1288	Las Palomitas (Puerto Jiquipilli)	50810	15	15047	15
1289	Manzana Tercera Tasthe	50810	15	15047	15
1290	Loma De Endotzi (Manzana Sexta)	50813	15	15047	14
1291	Manzana Sexta Parte Centro	50813	15	15047	15
1292	Manzana Quinta (La Canada)	50813	15	15047	15
1293	Manzana Sexta Parte Alta	50813	15	15047	15
1294	Manzana Sexta Parte Baja	50813	15	15047	15
1295	El Jaral (Tierra Monton)	50814	15	15047	15
1296	Buenavista	50814	15	15047	15
1297	San Francisco Portezuelo	50815	15	15047	15
1298	Portezuelo	50815	15	15047	14
1299	Loma Del Madrono	50815	15	15047	14
1300	Santa Isabel	50816	15	15047	7
1301	Manzana Cuarta	50816	15	15047	14
1302	San Isidro	50816	15	15047	15
1303	Mani	50820	15	15047	7
1304	Santa Maria Nativitas El Colector	50820	15	15047	7
1305	Llano Grande (Planta Piloto)	50820	15	15047	7
1306	Las Golondrinas	50820	15	15047	15
1307	Tierra Blanca	50823	15	15047	15
1308	San Martin Morelos	50824	15	15047	14
1309	Los Quiroz	50824	15	15047	15
1310	San Miguel Yuxtepec	50825	15	15047	14
1311	Seccion Del Cerrito	50825	15	15047	15
1312	El Santuario Del Senor Del Cerrito	50825	15	15047	8
1313	Pie Del Cerro	50825	15	15047	15
1314	La Pastora	50825	15	15047	15
1315	La Purisima	50826	15	15047	4
1316	Loma Del Astillero	50830	15	15047	14
1317	Manzana Cuarta De Santa Cruz Tepexpan	50830	15	15047	14
1318	Manzana Tercera De Santa Cruz Tepexpan	50830	15	15047	15
1319	Santa Cruz Tepexpan	50830	15	15047	4
1320	Manzana Segunda De Santa Cruz Tepexpan	50830	15	15047	4
1321	San Jose Del Sitio	50833	15	15047	14
1322	San Francisco El Alto	50833	15	15047	15
1323	Boximo	50833	15	15047	15
1324	Alegre	50834	15	15047	15
1325	Buenos Aires	50834	15	15047	14
1326	Dolores Amarillas	50835	15	15047	7
1327	San Antonio Nixini	50836	15	15047	14
1328	Hacienda Nixini	50836	15	15047	15
1329	Loma Vicente Guerrero	50840	15	15047	14
1330	Loma De San Felipe	50840	15	15047	14
1331	Mani (Ex-Hacienda De Mani)	50840	15	15047	15
1332	Moxteje	50840	15	15047	14
1333	Santa Maria Nativitas	50840	15	15047	7
1334	Los Ortices	50840	15	15047	15
1335	Loma Del Sitio	50840	15	15047	4
1336	Moxteje	50840	15	15047	7
1337	Santa Maria Nativitas	50840	15	15047	14
1338	San Felipe Y Santiago	50843	15	15047	14
1339	San Bartolo Oxtotitlan	50844	15	15047	14
1340	De Sila (Ejido De Sila)	50844	15	15047	15
1341	Loma Hermosa	50844	15	15047	15
1342	Primero Buenos Aires	50844	15	15047	15
1343	Benito Juarez San Felipe Santiago	50844	15	15047	4
1344	La Nopalera	50844	15	15047	15
1345	Morelos San Felipe Y Santiago	50844	15	15047	4
1346	Loma De Malacota	50845	15	15047	14
1347	Emiliano Zapata	50845	15	15047	4
1348	Loma De San Pedro	50845	15	15047	15
1349	Santa Lucia	50845	15	15047	15
1350	Manzana Quinta De San Bartolo Oxtotitlan	50846	15	15047	15
1351	Loma De Hidalgo	50847	15	15047	14
1352	Colorado	50847	15	15047	15
1353	El Rincon Loma De Hidalgo	50847	15	15047	15
1354	Flores Magon	50847	15	15047	4
1355	Manzana Tercera Loma De Hidalgo	50847	15	15047	4
1356	Loma Hidalgo Manzana Cuarta	50847	15	15047	4
1357	Loma Hidalgo Colonia Benito Juarez	50847	15	15047	4
1358	Palo Gacho	50848	15	15047	15
1359	Temoaya	50850	15	15087	14
1360	Tlaltenango Abajo	50850	15	15087	2
1361	Tlaltenango Arriba	50850	15	15087	2
1362	Loma Alta	50860	15	15087	2
1363	Pothe	50860	15	15087	2
1364	La Canada	50863	15	15087	2
1365	Jiquipilco El Viejo	50863	15	15087	14
1366	Tierra Blanca	50863	15	15087	14
1367	Calle Real	50864	15	15087	2
1368	Cerrito Del Panal	50864	15	15087	14
1369	Enthavi	50865	15	15087	14
1370	Enthavi 2Da. Seccion	50865	15	15087	14
1371	Enthavi 3Ra. Seccion Ojo De Agua	50865	15	15087	14
1372	Solalpan 2Da. Seccion	50865	15	15087	14
1373	Solalpan 1Ra. Seccion	50866	15	15087	14
1374	San Pedro Abajo 2Da. Seccion (Loma Larga)	50866	15	15087	14
1375	Zanja Vieja	50866	15	15087	2
1376	Tlaltenanguito	50866	15	15087	14
1377	Luis Donaldo Colosio Murrieta	50866	15	15087	2
1378	San Pedro Abajo	50866	15	15087	14
1379	San Pedro Abajo 1Ra. Seccion (Loma Del Caracol)	50866	15	15087	15
1380	Puente Roto	50867	15	15087	4
1381	San Pedro Arriba 1Ra. Seccion	50867	15	15087	15
1382	Laurel 1Ra. Seccion	50867	15	15087	2
1383	San Pedro Arriba 3A Seccion	50867	15	15087	14
1384	San Pedro Arriba 4Ta. Seccion (Cinco Reales)	50867	15	15087	14
1385	San Pedro Arriba 2Da. Seccion	50867	15	15087	2
1386	Laureles 2Da. Seccion	50867	15	15087	2
1387	San Pedro Arriba	50867	15	15087	14
1388	San Pedro Arriba 5Ta. Seccion (San Lorencito)	50867	15	15087	14
1389	San Pedro Arriba 6Ta. Seccion	50868	15	15087	15
1390	Centro Ceremonial Otomi	50868	15	15087	4
1391	Adolfo Lopez Mateos	50869	15	15087	4
1392	San Lorenzo Oyamel	50870	15	15087	14
1393	Mimbres	50870	15	15087	7
1394	La Magdalena Tenexpan	50874	15	15087	14
1395	Campamento Kilometro 48	50874	15	15087	15
1396	Molino Arriba	50874	15	15087	2
1397	Hacienda Las Trojes	50880	15	15087	10
1398	Buena Ventura	50880	15	15087	10
1399	De Trojes (San Antonio Del Puente)	50880	15	15087	15
1400	San Jose Pathe	50880	15	15087	14
1401	Loma De Progreso	50880	15	15087	14
1402	San Antonio Del Puente	50880	15	15087	14
1403	Dolores	50883	15	15087	7
1404	Morelos	50883	15	15087	4
1405	Llano De La Y	50884	15	15087	14
1406	San Jose Buenavista El Grande	50885	15	15087	14
1407	Rinconada Del Valle	50885	15	15087	10
1408	Molino Abajo	50886	15	15087	2
1409	Loma De San Nicolas	50886	15	15087	4
1410	La Magdalena Tenexpan 3Ra. Seccion	50886	15	15087	14
1411	La Magdalena Tenexpan 4Ta. Seccion	50886	15	15087	15
1412	San Diego Alcala	50890	15	15087	14
1413	Lazaro Cardenas	50890	15	15087	4
1414	Emiliano Zapata (Ejido Santiago Temoaya)	50890	15	15087	4
1415	Silverio Galicia Garcia	50890	15	15087	15
1416	San Jose Comalco	50893	15	15087	14
1417	San Mateo Alcala	50893	15	15087	14
1418	San Lucas	50894	15	15087	15
1419	San Jose Las Lomas	50894	15	15087	14
1420	Allende	50895	15	15087	7
1421	Las Lomas	50895	15	15087	15
1422	Taborda	50896	15	15087	7
1423	Almoloya De Juarez Centro	50900	15	15005	4
1424	Armando Bernal	50900	15	15005	17
1425	Ecologico Suteym	50900	15	15005	10
1426	Loma De Juarez	50900	15	15005	4
1427	El Plan De San Pedro	50900	15	15005	4
1428	San Pedro	50900	15	15005	2
1429	Mina Mexico	50903	15	15005	14
1430	San Pedro	50903	15	15005	7
1431	Santa Juana Primera Seccion	50903	15	15005	14
1432	Colinas Del Sol	50903	15	15005	10
1433	Rincon Del Alamo	50903	15	15005	10
1434	San Pedro Zona Norte	50903	15	15005	2
1435	Ejido De San Lorenzo Cuauhtenco	50903	15	15005	15
1436	San Jose Amealco (Rancho El Capulin)	50903	15	15005	16
1437	San Nicolas	50903	15	15005	16
1438	Cereso Almoloya	50904	15	15005	8
1439	Barrio De La Cabecera Primera Seccion	50904	15	15005	14
1440	San Mateo Tlalchichilpan	50904	15	15005	14
1441	Santiaguito Tlalcilalcalli	50904	15	15005	14
1442	Barrio De La Cabecera Tercera Seccion	50904	15	15005	14
1443	Framboyanes	50904	15	15005	10
1444	La Cabecera	50904	15	15005	2
1445	Barrio Santa Juana	50904	15	15005	15
1446	Cerro San Mateo	50904	15	15005	15
1447	San Miguel Almoloyan	50906	15	15005	14
1448	Santa Maria Nativitas	50906	15	15005	14
1449	El Tepetatal	50906	15	15005	2
1450	La Navidad	50906	15	15005	4
1451	San Pedro De La Hortaliza (Ejido Almoloyan)	50907	15	15005	7
1452	San Lorenzo Cuauhtenco	50907	15	15005	14
1453	El Plan	50907	15	15005	2
1454	Benito Juarez	50910	15	15005	14
1455	Tabernillas (Santa Catarina)	50910	15	15005	14
1456	Mextepec (Ex-Hacienda Mextepec)	50910	15	15005	14
1457	Laguna De Tabernillas (El Resbaloso)	50910	15	15005	14
1458	Loma Del Jacal (Loma De Las Mangas)	50910	15	15005	15
1459	Conjunto Urbano Rancho San Juan	50920	15	15005	10
1460	Mayorazgo De Leon (Estacion Rio Mexico)	50920	15	15005	14
1461	Salitre De Manones	50920	15	15005	14
1462	San Antonio Atotonilco	50920	15	15005	15
1463	Santa Juana Centro (La Palma)	50920	15	15005	14
1464	San Agustin Citlali	50920	15	15005	14
1465	Santa Juana Segunda Seccion	50920	15	15005	14
1466	Del Carmen	50920	15	15005	2
1467	Ejido San Antonio Ocoyotepec	50920	15	15005	15
1468	Santa Juana Primera Seccion	50920	15	15005	7
1469	Ex-Hacienda Boreje	50920	15	15005	15
1470	Atotonilco	50920	15	15005	15
1471	Cieneguillas De Manones	50924	15	15005	15
1472	San Agustin Las Tablas	50924	15	15005	14
1473	Loma Del Salitre	50925	15	15005	4
1474	La Union De Ocoyotepec	50925	15	15005	2
1475	Loma Del Rancho	50925	15	15005	15
1476	Casa Nueva (Casa Nueva Yebucivi)	50926	15	15005	14
1477	El Santito (Barrio El Santito Yebucivi)	50926	15	15005	15
1478	Barrio Los Lagartos Yebucivi	50926	15	15005	15
1479	Rio Frio (Rio Frio Yebucivi)	50926	15	15005	2
1480	Ocoyotepec (Ocoyotepec Centro)	50927	15	15005	14
1481	Yebucivi Centro (Yebucivi)	50927	15	15005	14
1482	Palos Amarillos (Palos Amarillos Yebucivi)	50927	15	15005	14
1483	El Plan Ocoyotepec	50927	15	15005	2
1484	Barrio Del Jacal De Yebucivi	50927	15	15005	2
1485	Lazaro Cardenas (La Trampa)	50927	15	15005	4
1486	La Soledad Ocoyotepec	50927	15	15005	14
1487	Buenavista Yebucivi	50927	15	15005	2
1488	La Lagunita Yebucivi	50927	15	15005	15
1489	La Tinaja	50930	15	15005	14
1490	Ejido La Gavia (San Jose La Gavia)	50930	15	15005	14
1491	Hacienda La Gavia	50930	15	15005	15
1492	Cieneguillas De Guadalupe	50933	15	15005	14
1493	San Cristobal	50933	15	15005	7
1494	Loma De La Tinaja	50933	15	15005	2
1495	Ejido San Diego	50934	15	15005	14
1496	Paredon Ejido Norte	50934	15	15005	14
1497	La Hortaliza	50934	15	15005	15
1498	Paredon Ejido	50934	15	15005	15
1499	San Diego (Cienega De San Diego)	50934	15	15005	15
1500	San Diego Buenavista (Ejido San Diego)	50934	15	15005	16
1501	Santiaguito	50934	15	15005	15
1502	Loma Blanca	50935	15	15005	15
1503	Paredon Centro	50935	15	15005	14
1504	El Tulillo	50935	15	15005	15
1505	La Galera (La Galera)	50935	15	15005	2
1506	San Francisco Tlalcilalcalpan	50940	15	15005	14
1507	Canada De Guadarrama	50940	15	15005	14
1508	San Isidro (El Reservado)	50940	15	15005	14
1509	Santa Cruz De Los Patos	50940	15	15005	2
1510	Rancho Carbajales	50940	15	15005	10
1511	Besana Ancha	50940	15	15005	2
1512	Colinas De San Francisco	50943	15	15005	10
1513	Rancho Viejo	50943	15	15005	4
1514	Loma De Guadalupe	50943	15	15005	15
1515	Bellavista	50943	15	15005	4
1516	Geovillas El Nevado	50943	15	15005	10
1517	La Lima	50944	15	15005	15
1518	Arroyo Zarco La Mesa	50944	15	15005	14
1519	Dilatada Sur (Dilatada)	50944	15	15005	14
1520	La Posta	50944	15	15005	15
1521	Arroyo Zarco	50944	15	15005	15
1522	San Nicolas Amealco	50945	15	15005	14
1523	El Estanco	50945	15	15005	4
1524	San Antonio Buenavista	50945	15	15005	14
1525	El Estanco	50945	15	15005	7
1526	San Agustin Poteje Centro	50946	15	15005	14
1527	Rosa Morada	50946	15	15005	14
1528	Santa Maria Nativitas (Ejido Tres Barrancas)	50946	15	15005	7
1529	Poteje Norte	50946	15	15005	14
1530	Poteje Sur	50946	15	15005	14
1531	Loma De San Miguel	50946	15	15005	2
1532	Olaldea (Colonia Olaldea)	50946	15	15005	17
1533	Rancho De Los Padres Propiedad	50960	15	15114	15
1534	Villa Victoria	50960	15	15114	14
1535	Santa Isabel Del Monte	50963	15	15114	14
1536	El Fresno San Agustin	50963	15	15114	14
1537	Laguna Seca Ejido Primera Seccion	50964	15	15114	7
1538	San Agustin Altamirano Primera Seccion	50964	15	15114	14
1539	Sanson	50964	15	15114	14
1540	Turcio Segunda Seccion	50964	15	15114	15
1541	Piedras Blancas Sur	50965	15	15114	15
1542	Ejido De Jesus Maria Segunda Seccion	50965	15	15114	15
1543	San Joaquin Del Monte	50965	15	15114	14
1544	Puente Los Velazquez	50965	15	15114	2
1545	Doctor Gustavo Baz	50965	15	15114	4
1546	Los Padres	50965	15	15114	7
1547	Hospital Propiedad, Dos Estrellas	50965	15	15114	14
1548	Jesus Maria	50965	15	15114	7
1549	El Hospital	50965	15	15114	7
1550	Los Matorrales	50965	15	15114	2
1551	Santiago Del Monte	50966	15	15114	14
1552	Laguna Seca 2Da. Seccion	50966	15	15114	14
1553	El Gallito	50966	15	15114	2
1554	San Agustin Altamirano Segunda Seccion	50966	15	15114	14
1555	San Luis El Alto	50967	15	15114	14
1556	San Luis La Gavia	50967	15	15114	15
1557	San Luis La Manzana	50967	15	15114	14
1558	Turcio Primera Seccion	50967	15	15114	14
1559	Turcio La Loma	50967	15	15114	14
1560	Turcio 3Ra. Seccion	50967	15	15114	14
1561	Laguna Seca Propiedad	50970	15	15114	14
1562	San Agustin Canohillas Primera Seccion	50973	15	15114	14
1563	La Union Berros	50973	15	15114	14
1564	San Agustin Canohillas Segunda Seccion	50973	15	15114	14
1565	San Agustin Monte Alto, La Trampa	50973	15	15114	14
1566	San Agustin Berros	50974	15	15114	14
1567	Dolores Vaquerias	50974	15	15114	14
1568	Seccion De Guadalupe	50974	15	15114	14
1569	Cerritos Del Pilar	50975	15	15114	14
1570	Las Penas	50975	15	15114	14
1571	San Pedro Del Rincon	50975	15	15114	14
1572	El Vivero	50975	15	15114	2
1573	La Puerta Del Pilar	50975	15	15114	14
1574	Jesus Maria Monte Alto	50975	15	15114	14
1575	Ojitos De Agua	50975	15	15114	15
1576	Potrero De San Diego	50980	15	15114	14
1577	Los Remedios Suchitepec	50983	15	15114	2
1578	Palizada	50983	15	15114	14
1579	Cerrillo Grande	50983	15	15114	2
1580	Santa Cruz De La Rosa	50983	15	15114	2
1581	Cerrillo Chico	50983	15	15114	2
1582	San Diego Suchitepec	50984	15	15114	14
1583	Agua Zarca	50984	15	15114	14
1584	Agua Grande	50984	15	15114	14
1585	Los Cedros Suchitepec	50984	15	15114	2
1586	Nuevo Bosque	50984	15	15114	2
1587	La Mesa	50984	15	15114	14
1588	Loma De La Rosa	50984	15	15114	14
1589	El Jacal	50984	15	15114	14
1590	La Providencia	50984	15	15114	2
1591	El Panteon	50984	15	15114	2
1592	Casas Coloradas	50985	15	15114	14
1593	El Espinal	50985	15	15114	14
1594	San Felipe De La Rosa	50985	15	15114	14
1595	La Presa	50985	15	15114	15
1596	El Catorce	50986	15	15114	2
1597	Vaquerias Palizada	50986	15	15114	2
1598	Mesa De Suchitimber	50986	15	15114	2
1599	El Capulin	50986	15	15114	2
1600	Villa Victoria	50986	15	15114	7
1601	Mesa Del Espinal	50986	15	15114	2
1602	Ojo De Agua	50986	15	15114	2
1603	El Atole	50987	15	15114	2
1604	Los Aviones	50987	15	15114	2
1605	Las Milpas	50987	15	15114	2
1606	Campo Nuevo	50987	15	15114	2
1607	Loma Larga	50987	15	15114	2
1608	Loma Del Burro	50987	15	15114	2
1609	De San Isidro	50990	15	15114	2
1610	Piedras Blancas (Piedras Blancas Centro)	50993	15	15114	14
1611	Mina Vieja	50993	15	15114	14
1612	Centro Del Cerrillo	50993	15	15114	2
1613	El Ocote	50994	15	15114	2
1614	San Marcos De La Loma	50994	15	15114	14
1615	De San Miguel	50994	15	15114	2
1616	La Campanilla	50994	15	15114	14
1617	Sitio Centro	50994	15	15114	14
1618	Sitio Ejido	50994	15	15114	14
1619	Loma Del Molino	50995	15	15114	2
1620	Venta De Ocotillos	50995	15	15114	14
1621	El Cerrillo	50995	15	15114	2
1622	Ex-Hacienda De Ayala	50995	15	15114	14
1623	San Roque	50995	15	15114	14
1624	Loma De San Jose	50996	15	15114	15
1625	Loma De Guadalupe	50996	15	15114	14
1626	San Diego Del Cerrito	50996	15	15114	14
1627	De Puentecillas	50996	15	15114	2
1628	Rameje	50996	15	15114	2
1629	El Centenario	50996	15	15114	2
1630	San Antonio Del Rincon	50996	15	15114	14
1631	Loma De Lienzo	50997	15	15114	14
1632	Cuadrilla Vieja	50997	15	15114	14
1633	Los Cedros	50997	15	15114	14
1634	La Alameda	50997	15	15114	14
1635	Centro Del Cerrillo	50997	15	15114	14
1636	Cabecera De Indigenas	51000	15	15111	14
1637	San Jose Villa De Allende	51000	15	15111	14
1638	Vare Chiquichuca	51004	15	15111	14
1639	Batan Chico	51004	15	15111	15
1640	Casa Blanca	51004	15	15111	2
1641	Manzana Del Puerto	51004	15	15111	15
1642	Los Hoyos	51004	15	15111	2
1643	San Pablo Malacatepec	51005	15	15111	14
1644	Santa Teresa	51005	15	15111	14
1645	La Pena	51005	15	15111	14
1646	Ampliacion Ejido De San Ildefonso	51005	15	15111	2
1647	Mesa Chica	51005	15	15111	15
1648	Loma Chica	51005	15	15111	15
1649	Loma De San Pablo	51005	15	15111	15
1650	San Juan	51006	15	15111	2
1651	Manzana Los Colchones	51006	15	15111	2
1652	San Jeronimo Totoltepec	51007	15	15111	14
1653	El Aventurero	51007	15	15111	14
1654	Chiquichuca	51007	15	15111	2
1655	El Chirimoyo	51007	15	15111	2
1656	Mesas De San Jeronimo	51007	15	15111	2
1657	El Potrero	51007	15	15111	15
1658	Santa Cruz, San Jeronimo Totoltepec	51007	15	15111	2
1659	San Ildefonso	51008	15	15111	14
1660	Manzana De Cashte	51008	15	15111	15
1661	De San Miguel	51009	15	15111	2
1662	Barrio De Santiago	51009	15	15111	2
1663	Santa Maria De Las Delicias	51009	15	15111	14
1664	Los Cedros	51010	15	15111	2
1665	Loma De Juarez	51010	15	15111	14
1666	San Francisco De Asis	51013	15	15111	14
1667	El Boncho	51013	15	15111	2
1668	La Joya	51013	15	15111	2
1669	El Salto	51014	15	15111	2
1670	Los Tules	51014	15	15111	2
1671	El Jacal	51015	15	15111	14
1672	Salitre Del Cerro	51015	15	15111	14
1673	San Isidro	51015	15	15111	14
1674	Soledad Del Salitre	51015	15	15111	14
1675	Buenavista 23	51016	15	15111	14
1676	Bosencheve	51016	15	15111	14
1677	Las Dalias	51016	15	15111	14
1678	El Cinco	51016	15	15111	2
1679	Manzana De Chichicaishle	51016	15	15111	2
1680	Los Pozos	51016	15	15111	2
1681	Las Casitas	51016	15	15111	15
1682	Santa Cruz	51017	15	15111	2
1683	San Miguel La Maquina	51017	15	15111	15
1684	Cuesta Del Carmen	51019	15	15111	14
1685	La Piedra	51019	15	15111	14
1686	San Juan Buenavista	51019	15	15111	14
1687	El Puerto Lengua De Vaca	51019	15	15111	15
1688	Macia	51019	15	15111	7
1689	Mesas De San Juan Buenavista	51019	15	15111	15
1690	Mesas Del Clarin	51019	15	15111	15
1691	San Felipe Santiago	51020	15	15111	14
1692	Mesas De Zacango	51024	15	15111	14
1693	San Cayetano	51024	15	15111	14
1694	Monte Alto	51024	15	15111	15
1695	Sabana Del Rosario	51025	15	15111	14
1696	Mesas De San Martin	51025	15	15111	14
1697	Sabana De Taborda 1Ra. Seccion	51026	15	15111	13
1698	Sabana De San Jeronimo	51026	15	15111	15
1699	Sabana De Taborda 2Da. Seccion	51026	15	15111	15
1700	Cerro De Guadalupe	51027	15	15111	15
1701	San Martin	51027	15	15111	7
1702	Morelos	51027	15	15111	15
1703	La Sabana De San Jeronimo	51027	15	15111	7
1704	Sabana De La Pena	51027	15	15111	15
1705	Sabana Del Madrono	51028	15	15111	14
1706	Sabana Del Refugio	51028	15	15111	14
1707	Filiberto Gomez	51028	15	15111	14
1708	Los Berros	51029	15	15111	14
1709	Manzana La Pera	51029	15	15111	15
1710	San Agustin Berros El Salto	51029	15	15111	2
1711	Cabecera De Indigenas Segundo Cuartel	51030	15	15032	14
1712	Cabecera De Indigenas Primer Cuartel	51030	15	15032	14
1713	Villa Donato Guerra	51030	15	15032	14
1714	San Agustin De Las Palmas (San Agustin)	51030	15	15032	14
1715	San Lucas Texcaltitlan	51034	15	15032	14
1716	San Lucas Texcaltitlan (Sabanillas)	51035	15	15032	7
1717	Santiago Huitlapaltepec	51035	15	15032	14
1718	San Jose Tilostoc	51036	15	15032	15
1719	San Simon De La Laguna	51040	15	15032	14
1720	San Antonio De La Laguna	51043	15	15032	14
1721	San Martin Obispo	51044	15	15032	15
1722	San Martin Obispo (San Martin San Pedro)	51044	15	15032	14
1723	San Antonio Hidalgo (Rancheria De San Antonio)	51044	15	15032	15
1724	Puerto De La Cruz	51044	15	15032	16
1725	Batan Chico	51045	15	15032	15
1726	Batan Grande	51045	15	15032	15
1727	San Francisco Mihualtepec	51046	15	15032	14
1728	San Miguel Xooltepec	51046	15	15032	14
1729	San Juan Xoconusco	51050	15	15032	14
1730	De Arriba De San Juan Xoconusco	51050	15	15032	2
1731	Mesas Altas De Xoconusco	51054	15	15032	14
1732	Macheros	51055	15	15032	15
1733	Hacienda Las Galeras (Galeras)	51055	15	15032	15
1734	Llano Redondo De Zaragoza (Llano Redondo)	51055	15	15032	15
1735	El Capulin	51055	15	15032	15
1736	La Fundicion	51055	15	15032	15
1737	La Calzada	51070	15	15041	15
1738	Ixtapan Del Oro	51070	15	15041	14
1739	San Martin Ocoxochitepec (San Martin)	51070	15	15041	14
1740	San Miguel Ixtapan	51074	15	15041	14
1741	La Mesa De San Martin	51075	15	15041	15
1742	El Teperreal	51075	15	15041	15
1743	Miahuatlan De Hidalgo (Santa Cruz Miahuatlan)	51076	15	15041	14
1744	Miahuatlan	51077	15	15041	7
1745	El Chilar	51080	15	15041	15
1746	Ayalita	51080	15	15041	15
1747	La Puerta	51083	15	15041	15
1748	Pena Colorada	51084	15	15041	15
1749	La Calera De Los Gallos	51084	15	15041	15
1750	Milpillas	51084	15	15041	14
1751	Tutuapan	51085	15	15041	15
1752	San Telmo	51089	15	15041	15
1753	Santa Cruz Viejo	51089	15	15041	14
1754	Santo Tomas De Los Platanos	51100	15	15078	14
1755	San Miguel Sandemialma	51104	15	15078	7
1756	Ojo De Agua	51104	15	15078	15
1757	Los Nogales	51105	15	15078	15
1758	El Sifon	51105	15	15078	4
1759	Rincon Chico	51105	15	15078	14
1760	Rincon Grande	51105	15	15078	14
1761	Rincon Vivero (El Maracana)	51105	15	15078	15
1762	Fronton Vivero	51105	15	15078	15
1763	El Salitre Bramador	51106	15	15078	15
1764	Tacuitapan	51106	15	15078	14
1765	Salitre Terreros	51106	15	15078	15
1766	San Pedro Ixtapantongo (Ixtapantongo)	51106	15	15078	14
1767	Loma Bonita	51106	15	15078	14
1768	Las Fincas	51106	15	15078	15
1769	Las Canoas	51106	15	15078	15
1770	Santa Barbara	51108	15	15078	14
1771	Viejo	51108	15	15078	14
1772	El Plan	51109	15	15078	14
1773	El Llano	51109	15	15078	14
1774	Poblado De Santo Tomas (El Puerto San Isidro)	51115	15	15078	15
1775	Potrero De Abajo (Colonia Guadalupe)	51115	15	15078	15
1776	El Anono	51115	15	15078	15
1777	Potrero De Abajo (Granadillo)	51115	15	15078	15
1778	San Pedro El Grande	51116	15	15078	15
1779	San Jose Barbechos (Los Barbechos)	51116	15	15078	15
1780	Salitre De La Cal (El Zapote)	51117	15	15078	15
1781	Potrero De Arriba (La Ceiba)	51117	15	15078	15
1782	Otzoloapan	51130	15	15066	14
1783	Estancia Chica	51136	15	15066	14
1784	Agua Zarca (Agua Zarca De Arriba)	51137	15	15066	15
1785	El Calvario (San Jose El Calvario)	51138	15	15066	14
1786	Pinal Del Marquesado	51139	15	15066	14
1787	San Miguel Piru (El Piru)	51140	15	15066	15
1788	San Miguel De La Campana (San Miguel)	51140	15	15066	15
1789	Terreros	51144	15	15066	14
1790	Guadalupe (Los Lotes)	51145	15	15066	2
1791	El Limon	51147	15	15066	15
1792	Zuluapan	51149	15	15066	14
1793	Alcantarilla	51160	15	15116	4
1794	Zacazonapan	51160	15	15116	14
1795	Juan Villafana	51160	15	15116	4
1796	Santa Maria	51163	15	15116	14
1797	El Potrero	51164	15	15116	14
1798	Arrastradero	51170	15	15116	15
1799	La Canada	51173	15	15116	14
1800	El Puerto	51173	15	15116	15
1801	San Antonio	51200	15	15110	4
1802	Manguito	51200	15	15110	4
1803	Agua Fria	51200	15	15110	4
1804	El Calvario	51200	15	15110	4
1805	Issemym	51200	15	15110	4
1806	La Pena	51200	15	15110	4
1807	Sanchez	51200	15	15110	4
1808	Emiliano Zapata	51200	15	15110	4
1809	Loma Bonita	51200	15	15110	4
1810	La Capilla	51200	15	15110	4
1811	Barranca Seca	51200	15	15110	4
1812	De Guadalupe	51200	15	15110	2
1813	Avandaro	51200	15	15110	14
1814	Los Saucos	51200	15	15110	14
1815	Valle De Bravo	51200	15	15110	14
1816	Rincon Villa Del Valle	51200	15	15110	4
1817	Otumba	51200	15	15110	4
1818	Santa Maria Ahuacatlan	51200	15	15110	2
1819	Monte Alto	51200	15	15110	4
1820	La Boquilla (Cerro El Cualtenco La Boquilla)	51206	15	15110	15
1821	Izar	51206	15	15110	10
1822	El Cerrillo (San Jose El Cerrillo)	51206	15	15110	14
1823	Tres Puentes	51207	15	15110	14
1824	San Mateo Acatitlan	51207	15	15110	14
1825	El Castellano	51207	15	15110	15
1826	Loma De Rodriguez	51207	15	15110	15
1827	Loma De Chihuahua	51207	15	15110	15
1828	Rincon De Estradas	51207	15	15110	14
1829	La Candelaria	51208	15	15110	14
1830	Santa Maria Pipioltepec (Pipioltepec)	51209	15	15110	14
1831	Santa Teresa Tiloxtoc	51210	15	15110	14
1832	El Aguacate	51216	15	15110	15
1833	El Arco	51217	15	15110	14
1834	San Gaspar El Lago	51217	15	15110	10
1835	San Antonio	51217	15	15110	15
1836	San Gaspar	51217	15	15110	14
1837	Santa Magdalena Tiloxtoc	51218	15	15110	14
1838	San Gabriel Ixtla	51219	15	15110	14
1839	Cerro Colorado	51220	15	15110	14
1840	El Fresno (El Fresno La Compania)	51220	15	15110	14
1841	La Volanta	51220	15	15110	15
1842	Cuadrilla De Dolores	51225	15	15110	14
1843	Valle Escondido	51226	15	15110	4
1844	Escalerillas	51226	15	15110	15
1845	Casas Viejas	51226	15	15110	14
1846	Pena Blanca	51226	15	15110	15
1847	Mesa De Jaimes	51229	15	15110	14
1848	Loma Bonita	51230	15	15110	4
1849	Colorines	51230	15	15110	14
1850	San Juan Atezcapan	51230	15	15110	14
1851	San Nicolas Tolentino	51230	15	15110	14
1852	El Durazno	51230	15	15110	15
1853	El Polvorin	51230	15	15110	4
1854	Los Pozos (Pinar De Osorios)	51236	15	15110	15
1855	El Manzano	51237	15	15110	14
1856	La Huerta San Agustin	51238	15	15110	15
1857	Mesa Rica (La Finca)	51238	15	15110	15
1858	San Jose Potrerillos (Potrerillos)	51238	15	15110	15
1859	Cerro Gordo	51239	15	15110	14
1860	San Simon El Alto	51240	15	15110	14
1861	Tehuastepec (San Jose Tehuastepec)	51245	15	15110	15
1862	Godinez Tehuastepec	51245	15	15110	14
1863	Mesa De Dolores (Mesa De Dolores Segunda Seccion)	51246	15	15110	15
1864	Mesa De Dolores Primera Seccion (Mesa Del Rayo)	51246	15	15110	14
1865	Atesquelites (Tres Quelites)	51246	15	15110	15
1866	Santo Tomas El Pedregal	51247	15	15110	15
1867	La Laguna	51247	15	15110	14
1868	Tierra Grande (La Loma)	51247	15	15110	15
1869	Rancho Avandaro Country Club	51248	15	15110	10
1870	La Palma	51248	15	15110	15
1871	Tenantongo	51248	15	15110	15
1872	San Jeronimo Primera Seccion (El Convento)	51260	15	15007	14
1873	Amanalco De Becerra	51260	15	15007	14
1874	San Jeronimo	51260	15	15007	14
1875	San Juan	51260	15	15007	14
1876	Rincon De Guadalupe	51265	15	15007	14
1877	San Lucas	51265	15	15007	14
1878	Las Pilas	51266	15	15007	15
1879	San Mateo	51266	15	15007	14
1880	San Miguel (San Miguel Tenextepec)	51266	15	15007	14
1881	San Sebastian El Chico	51266	15	15007	2
1882	Pueblo Nuevo	51266	15	15007	14
1883	San Mateo Quinta Seccion (La Providencia)	51267	15	15007	14
1884	San Sebastian El Grande	51267	15	15007	14
1885	Polvillos (San Bartolo Quinta Seccion)	51268	15	15007	14
1886	San Bartolo	51268	15	15007	14
1887	El Ancon	51270	15	15007	14
1888	El Temporal	51270	15	15007	15
1889	Capilla Vieja	51273	15	15007	15
1890	Ojo De Agua	51273	15	15007	15
1891	Corral De Piedra	51274	15	15007	15
1892	El Capulin Segunda Seccion	51280	15	15007	14
1893	El Capulin Tercera Seccion (Palo Mancornado)	51280	15	15007	14
1894	Huacal Viejo	51280	15	15007	14
1895	El Capulin Primera Seccion	51280	15	15007	14
1896	Agua Bendita	51280	15	15007	15
1897	El Potrero Segunda Seccion	51285	15	15007	14
1898	El Potrero	51285	15	15007	14
1899	Hacienda Nueva	51287	15	15007	14
1900	El Zacatonal	51287	15	15007	15
1901	San Lucas Cuarta Seccion (San Francisco)	51287	15	15007	14
1902	El Pedregal	51287	15	15007	15
1903	La Cascada (Barrio Del Varal)	51300	15	15086	2
1904	La Magdalena (La Magdalena)	51300	15	15086	2
1905	San Francisco	51300	15	15086	2
1906	Balveria	51300	15	15086	2
1907	San Sebastian Carboneras (Carboneras)	51300	15	15086	14
1908	Temascaltepec De Gonzalez	51300	15	15086	14
1909	Del Fortin	51300	15	15086	2
1910	Milan	51300	15	15086	2
1911	De Santiago	51300	15	15086	2
1912	Del Temeroso	51300	15	15086	2
1913	De Cantarranas	51300	15	15086	2
1914	Carniceria	51300	15	15086	14
1915	San Lucas Del Pulque	51303	15	15086	14
1916	Telpintla	51304	15	15086	14
1917	La Albarrada (San Francisco La Albarrada)	51304	15	15086	14
1918	Los Timbres	51304	15	15086	14
1919	El Tule	51304	15	15086	15
1920	El Cerro Pelon	51305	15	15086	14
1921	El Penon	51305	15	15086	15
1922	La Finca	51310	15	15086	14
1923	El Salitre	51310	15	15086	14
1924	El Chilar Del Ejido De Las Trancas	51314	15	15086	15
1925	Las Trancas	51314	15	15086	15
1926	San Pedro Tenayac	51314	15	15086	14
1927	Potrero De Tenayac	51314	15	15086	14
1928	Lampazos	51315	15	15086	14
1929	San Mateo Almomoloa	51320	15	15086	14
1930	Potrero De San Jose (La Rinconada)	51320	15	15086	14
1931	San Francisco Oxtotilpan	51323	15	15086	14
1932	Meson Viejo	51323	15	15086	14
1933	Hoyos De Vazquez	51324	15	15086	15
1934	San Miguel Oxtotilpan	51324	15	15086	14
1935	Granjas De Cieneguillas	51325	15	15086	15
1936	Santanas	51325	15	15086	14
1937	La Comunidad	51325	15	15086	14
1938	Cieneguillas De Gonzalez (Cieneguillas)	51325	15	15086	14
1939	San Antonio Albarranes	51325	15	15086	14
1940	Jesus Del Monte	51326	15	15086	14
1941	Real De Arriba	51340	15	15086	7
1942	Rincon De San Andres	51340	15	15086	14
1943	Mina Del Rincon	51340	15	15086	15
1944	Las Mesas De Real De Arriba	51340	15	15086	15
1945	Real De Arriba	51340	15	15086	14
1946	San Andres De Los Gama	51340	15	15086	14
1947	Milpas Viejas	51340	15	15086	14
1948	La Laguna	51344	15	15086	15
1949	Los Ocotes	51344	15	15086	14
1950	Pedregales De Tequesquipan	51344	15	15086	15
1951	Pueblo Nuevo	51344	15	15086	15
1952	San Martin Tequesquipan (Tequesquipan)	51344	15	15086	14
1953	La Estancia De Tequesquipan	51344	15	15086	14
1954	Rincon De Atarasquillo	51344	15	15086	14
1955	Rincon De Tequesquipan	51344	15	15086	14
1956	San Juan	51344	15	15086	15
1957	El Varal	51345	15	15086	15
1958	Las Lagrimas	51345	15	15086	15
1959	Cajones	51346	15	15086	15
1960	Cieneguillas De Labra	51346	15	15086	15
1961	Labor Las Cabras	51346	15	15086	15
1962	Manzana De Tequesquipan (Las Manzanas)	51346	15	15086	15
1963	Manzana Del Jabali	51346	15	15086	15
1964	La Cumbre	51346	15	15086	15
1965	La Guacamaya	51346	15	15086	14
1966	Plan De Vigas	51346	15	15086	14
1967	San Miguel Zinacantepec Centro	51350	15	15118	4
1968	Los Rosales	51353	15	15118	4
1969	La Joya	51354	15	15118	4
1970	Ejidal San Francisco Tlalcilalcalpan	51354	15	15118	4
1971	De San Miguel	51354	15	15118	2
1972	Del Calvario	51354	15	15118	2
1973	La Esperanza	51354	15	15118	10
1974	Cerro Del Murcielago	51354	15	15118	2
1975	Las Animas	51354	15	15118	4
1976	La Aurora Ii	51354	15	15118	10
1977	La Aurora I	51354	15	15118	10
1978	Residencial Zinacantepec	51354	15	15118	10
1979	23 De Octubre	51354	15	15118	10
1980	Los Maestros	51354	15	15118	10
1981	Villas De Guadalupe	51354	15	15118	10
1982	Residencial San Miguel	51354	15	15118	5
1983	Vistas Al Nevado	51354	15	15118	10
1984	San Valentin	51355	15	15118	10
1985	El Capon (Puerta Del Llano)	51355	15	15118	15
1986	Santa Martha	51355	15	15118	15
1987	Idilica Reserva Serraton	51355	15	15118	10
1988	Idilica Serraton	51355	15	15118	10
1989	Las Flores Residencial	51355	15	15118	10
1990	Zimbrones	51355	15	15118	2
1991	Las Culturas	51355	15	15118	4
1992	Emiliano Zapata	51355	15	15118	4
1993	San Jorge	51355	15	15118	9
1994	Residencial La Victoria	51355	15	15118	10
1995	Rinconada De Tecaxic	51355	15	15118	4
1996	Zamarrero	51355	15	15118	10
1997	San Lorenzo Cuautenco	51355	15	15118	14
1998	San Luis Mextepec	51355	15	15118	14
1999	Rancho San Nicolas	51355	15	15118	10
2000	Bosques Residencial	51355	15	15118	10
2001	Ojuelos	51355	15	15118	10
2002	La Virgen	51355	15	15118	4
2003	La Joya	51355	15	15118	4
2004	El Porvenir	51355	15	15118	10
2005	La Loma	51355	15	15118	10
2006	Casa Grande	51355	15	15118	10
2007	Privadas De La Hacienda	51355	15	15118	10
2008	Nueva Serraton	51355	15	15118	4
2009	Zimbron	51355	15	15118	4
2010	Vista Hermosa	51355	15	15118	4
2011	De La Veracruz	51356	15	15118	2
2012	San Gregorio	51356	15	15118	10
2013	Irma Patricia Galindo De Rez	51356	15	15118	4
2014	Deportiva	51356	15	15118	4
2015	Lindavista	51356	15	15118	4
2016	San Matias Transfiguracion	51357	15	15118	4
2017	El Testerazo	51357	15	15118	4
2018	Ricardo Flores Magon	51357	15	15118	4
2019	Hacienda San Jose Barbabosa	51357	15	15118	10
2020	El Potrero Barbosa	51357	15	15118	4
2021	Paraje La Puerta De Barbabosa	51357	15	15118	10
2022	Vista Nevado Plus	51357	15	15118	10
2023	Santa Maria Del Monte	51360	15	15118	14
2024	El Coporo	51364	15	15118	2
2025	El Curtidor	51364	15	15118	2
2026	San Miguel Hojas Anchas	51364	15	15118	2
2027	San Bartolo Del Llano (San Isidro)	51366	15	15118	2
2028	San Bartolo El Viejo	51366	15	15118	2
2029	Loma Del Kiosco	51367	15	15118	15
2030	San Cristobal Tecolit	51367	15	15118	14
2031	Loma De San Francisco	51367	15	15118	14
2032	De Mexico	51367	15	15118	2
2033	Bosques Del Nevado	51370	15	15118	10
2034	San Juan De Las Huertas	51370	15	15118	14
2035	Santa Cruz Cuauhtenco	51370	15	15118	14
2036	Morelos	51370	15	15118	4
2037	Dos De Marzo	51370	15	15118	4
2038	Recibitas (El Remolino)	51373	15	15118	2
2039	Ojo De Agua	51374	15	15118	14
2040	Tejalpa	51375	15	15118	14
2041	Benito Juarez	51375	15	15118	4
2042	La Cruz	51380	15	15118	4
2043	San Antonio Acahualco	51380	15	15118	14
2044	Cuauhtemoc	51383	15	15118	4
2045	Progreso	51383	15	15118	4
2046	San Pedro Tejalpa	51383	15	15118	14
2047	El Contadero De Matamoros (San Jose)	51384	15	15118	14
2048	Ciendabajo (Hacienda De Abajo)	51385	15	15118	2
2049	La Canada (Canada Grande)	51386	15	15118	4
2050	La Herradura	51386	15	15118	4
2051	La Puerta Del Monte	51390	15	15118	14
2052	Buenavista	51390	15	15118	14
2053	Loma Alta	51393	15	15118	14
2054	Raices	51393	15	15118	14
2055	La Penuela	51393	15	15118	14
2056	Tejupilco De Hidalgo Centro	51400	15	15082	4
2057	La Isla	51400	15	15082	4
2058	Sanchez	51400	15	15082	4
2059	Hidalgo	51400	15	15082	4
2060	La Florida	51400	15	15082	4
2061	Rincon De Ugarte	51410	15	15082	4
2062	Jalpan (Jalpan San Simon)	51410	15	15082	14
2063	San Jose De La Laguna	51410	15	15082	4
2064	Agua Bendita	51410	15	15082	15
2065	Buenavista Primera Seccion	51410	15	15082	4
2066	Cerro De Cacalotepec (Cacalotepec)	51410	15	15082	15
2067	El Cuaguilote Ojo De Agua (La Pera)	51410	15	15082	15
2068	Ojo De Agua (Rincon De Ugarte)	51410	15	15082	15
2069	Rincon De Lopez	51410	15	15082	4
2070	Rincon Del Carmen	51412	15	15082	14
2071	Juarez	51412	15	15082	4
2072	Lomas De Tejupilco	51412	15	15082	4
2073	Mexico 68	51412	15	15082	4
2074	Rincon De Jaimes	51412	15	15082	4
2075	Juntas De Zacatepec (El Pedregal Segunda Manzana)	51412	15	15082	4
2076	Rincon De Aguirre	51412	15	15082	15
2077	Santo Domingo-Zacatepec	51412	15	15082	14
2078	Vicente Guerrero	51412	15	15082	4
2079	Luis Donaldo Colosio	51412	15	15082	4
2080	Las Americas	51412	15	15082	4
2081	Independencia	51412	15	15082	4
2082	Cerro De Mazatepec	51412	15	15082	15
2083	El Ocote	51412	15	15082	15
2084	La Laguna De Mazatepec	51412	15	15082	15
2085	Mazatepec	51412	15	15082	14
2086	Rinconada De La Labor	51412	15	15082	15
2087	Rio De Aquiagua (Aquiagua)	51412	15	15082	14
2088	Del Sol	51412	15	15082	4
2089	Emiliano Zapata	51412	15	15082	4
2090	Las Rosas	51412	15	15082	4
2091	San Andres Ocotepec	51413	15	15082	14
2092	San Gabriel Pantoja	51413	15	15082	14
2093	Los Banos	51413	15	15082	15
2094	Plan De Maguey	51413	15	15082	15
2095	Puerto Madrono	51413	15	15082	15
2096	Rincon De San Gabriel	51413	15	15082	15
2097	La Cabecera (Cabecera De Los Arrayanes)	51414	15	15082	4
2098	Paso De Vigas	51414	15	15082	4
2099	Cuadrilla De Leones	51414	15	15082	15
2100	Los Pericones	51414	15	15082	15
2101	Rincon Del Naranjo (La Cabecera)	51414	15	15082	15
2102	Los Colorines	51414	15	15082	15
2103	Fraguita	51414	15	15082	15
2104	El Capire	51415	15	15082	4
2105	El Calvario	51415	15	15082	4
2106	Canadas De San Simon (Canada De Chivas)	51415	15	15082	15
2107	Epazotes	51415	15	15082	4
2108	Jumiltepec	51415	15	15082	14
2109	Suquitila	51415	15	15082	15
2110	El Cirian De La Laguna (El Cirian)	51415	15	15082	15
2111	San Lucas Del Maiz (San Lucas)	51416	15	15082	14
2112	La Joya De San Lucas	51416	15	15082	15
2113	Salitre De San Lucas	51416	15	15082	15
2114	Llano Grande (Llano Grande De San Lucas)	51416	15	15082	15
2115	Piedra Ancha	51416	15	15082	15
2116	El Salitre Segunda Seccion	51416	15	15082	15
2117	Sauz De San Lucas (El Sauz)	51417	15	15082	14
2118	El Platanal (El Platanal De San Lucas)	51417	15	15082	15
2119	Agua Negra	51417	15	15082	15
2120	Antonio De San Lucas Del Maiz	51417	15	15082	15
2121	Cuadrilla De Los Martinez (Los Martinez)	51417	15	15082	15
2122	Cuevillas	51417	15	15082	15
2123	El Mamey De San Lucas	51417	15	15082	15
2124	Fundadora De San Lucas Del Maiz	51417	15	15082	15
2125	Limon De San Lucas Del Maiz	51417	15	15082	15
2126	Los Melchores De San Lucas (Los Melchores)	51417	15	15082	15
2127	Teneria (Pueblo Nuevo)	51418	15	15082	14
2128	Almoloya De Las Granadas	51418	15	15082	14
2129	Cerro Alto (Milpa Vieja)	51418	15	15082	15
2130	Rio Grande	51418	15	15082	14
2131	La Labor De Zaragoza	51422	15	15082	14
2132	Cerro Gordo	51422	15	15082	15
2133	El Limon De Ixtapan	51422	15	15082	15
2134	El Rodeo	51422	15	15082	15
8184	Sector Panohaya	56903	15	15009	2
2135	La Estancia De Ixtapan	51422	15	15082	15
2136	Ocoyapan	51422	15	15082	14
2137	Zapote Del Ancon	51422	15	15082	15
2138	Arballo	51423	15	15082	4
2139	Pantoja	51423	15	15082	14
2140	Antimonio	51423	15	15082	15
2141	Antimonio Pantoja	51423	15	15082	15
2142	El Capire De Pantoja	51423	15	15082	15
2143	Santiago Arizmendi (Arizmendi)	51423	15	15082	14
2144	Llano Grande	51424	15	15082	14
2145	El Sauz Ocotepec (El Sauz)	51424	15	15082	15
2146	Encinos Verdes	51424	15	15082	15
2147	Las Animas	51424	15	15082	15
2148	Rincon El Sauz Ocotepec	51424	15	15082	15
2149	Cerro Del Chirimoyo	51425	15	15082	15
2150	Cerro Del Divisadero	51425	15	15082	15
2151	El Zapote De Ixtapan (El Zapote)	51425	15	15082	15
2152	Hacienda De Ixtapan	51425	15	15082	15
2153	Juluapan (Juloapan)	51425	15	15082	15
2154	Las Moras	51425	15	15082	15
2155	Lodo Prieto	51425	15	15082	15
2156	Los Nopales	51425	15	15082	15
2157	Puerto De Jalpan (Jalpa)	51425	15	15082	15
2158	Rincon Chiquito	51425	15	15082	15
2159	San Francisco	51425	15	15082	15
2160	Puerto Del Aire	51426	15	15082	14
2161	Ilamos	51426	15	15082	15
2162	La Guitarra	51426	15	15082	15
2163	Las Juntas De Ixtapan	51426	15	15082	15
2164	San Miguel Ixtapan	51426	15	15082	14
2165	El Carmen De Ixtapan	51427	15	15082	4
2166	Tirados	51427	15	15082	15
2167	Cuadrilla De Lopez	51427	15	15082	4
2168	El Aguacate De Monte De Dios	51427	15	15082	15
2169	El Burrito (El Sauz)	51427	15	15082	15
2170	Salitre De Acamuchitlan (El Salitre)	51427	15	15082	14
2171	Las Juntas	51427	15	15082	15
2172	Monte De Dios	51427	15	15082	15
2173	Pinzan Morado	51427	15	15082	15
2174	Plaza De Gallos	51427	15	15082	15
2175	Salto Grande	51427	15	15082	15
2176	San Mateo (San Mateo Ixtapan)	51427	15	15082	15
2177	Las Mesas De Ixtapan (Las Mesas)	51428	15	15082	14
2178	Santa Rosa Rincon De Jaimes	51428	15	15082	15
2179	El Potrero De Ixtapan (El Potrero)	51428	15	15082	15
2180	La Florida (Kilometro 5)	51428	15	15082	14
2181	Barranca De Ixtapan	51428	15	15082	15
2182	Campanario De Ixtapan (El Campanario)	51428	15	15082	15
2183	Santa Maria De Las Flores	51428	15	15082	15
2184	Santa Rosa (Las Juntas)	51428	15	15082	15
2185	Bejucos	51430	15	15082	4
2186	Benito Juarez (Lazaro Cardenas Del Rio)	51430	15	15082	4
2187	El Salto (El Salto Dos)	51430	15	15082	15
2188	Las Lomas (Los Depositos)	51430	15	15082	15
2189	Rincon Del Guayabal	51432	15	15082	4
2190	Cuadrilla Del Molino	51432	15	15082	15
2191	El Ciruelo	51432	15	15082	15
2192	La Canada	51432	15	15082	15
2193	Las Mesas De Los Capires (Las Mesas)	51432	15	15082	15
2194	Rincon De Carboneras (Carboneras)	51432	15	15082	15
2195	La Cofradia (Los Mangos)	51433	15	15082	16
2196	Acamuchitlan	51433	15	15082	14
2197	Cerro De Los Elizaldes	51433	15	15082	15
2198	El Corupo	51433	15	15082	15
2199	El Jumate	51433	15	15082	15
2200	El Zapote De Acamuchitlan (El Zapote)	51433	15	15082	14
2201	La Calera	51433	15	15082	15
2202	La Mesa	51433	15	15082	15
2203	Planes De La Cofradia (Los Planes)	51433	15	15082	15
2204	Rio Chiquito	51433	15	15082	15
2205	Tejapan Limones (Tejapan)	51433	15	15082	14
2206	Coahuilotes	51434	15	15082	15
2207	El Guayabo	51434	15	15082	15
2208	El Naranjo Grande	51434	15	15082	15
2209	La Bolsa	51434	15	15082	15
2210	La Cuitacera	51434	15	15082	15
2211	Las Anonas	51434	15	15082	15
2212	Las Ilamas	51434	15	15082	15
2213	Los Pinzanes (La Pinzanera)	51434	15	15082	15
2214	Naranjo Chiquito	51434	15	15082	15
2215	Paso De San Juan	51434	15	15082	14
2216	Paso Del Guayabal (El Paso)	51435	15	15082	14
2217	Barro Prieto	51435	15	15082	15
2218	Paredes Prietas	51435	15	15082	15
2219	Paso De La Parota	51435	15	15082	15
2220	Mesa De Gallos (El Llano)	51436	15	15082	15
2221	La Palma Cuata (La Palma)	51436	15	15082	4
2222	Potrero Grande	51436	15	15082	15
2223	San Sebastian 1	51440	15	15123	15
2224	Luvianos	51440	15	15123	14
2225	San Sebastian (Rincon De San Sebastian)	51440	15	15123	15
2226	Rincon De Alambre	51440	15	15123	15
2227	Ninos Heroes	51440	15	15123	4
2228	Trojes	51442	15	15123	15
2229	Arroyo Seco	51442	15	15123	15
2230	Cerro Del Venado	51442	15	15123	14
2231	Cuadrilla De Benitez	51442	15	15123	14
2232	Ojo De Agua	51442	15	15123	15
2233	Rincon De Vargas	51442	15	15123	15
2234	Toma De Agua	51442	15	15123	15
2235	El Estanco	51443	15	15123	4
2236	Puerto Del Salitre	51443	15	15123	15
2237	Calaveras	51443	15	15123	15
2238	Capire	51443	15	15123	15
2239	El Pie De La Loma	51443	15	15123	15
2240	Jaquinicuil	51443	15	15123	15
2241	Los Pinzanes	51443	15	15123	15
2242	San Antonio Luvianos (San Antonio)	51445	15	15123	4
2243	Cerro De La Culebra	51445	15	15123	15
2244	Paso De La Arena	51445	15	15123	15
2245	Caja De Agua	51446	15	15123	4
2246	Cerro De Castelanes	51446	15	15123	14
2247	Cerro Del Agua	51446	15	15123	15
2248	El Pueblito	51446	15	15123	15
2249	Iglesia Vieja	51446	15	15123	14
2250	Puerta De Golpe	51446	15	15123	15
2251	Rincon De San Lucas	51446	15	15123	15
2252	El Copalito	51453	15	15123	15
2253	El Naranjito	51453	15	15123	14
2254	El Puerto De La Sosa	51453	15	15123	15
2255	El Reparo De Nanchititla (El Reparo)	51453	15	15123	14
2256	El Rincon De Cagalaguas (Rincon Los Mejias)	51453	15	15123	15
2257	Hormigueros	51453	15	15123	14
2258	Las Lajas	51453	15	15123	15
2259	Las Palmas	51453	15	15123	15
2260	Los Arrayanes (Los Arrayanes Verdes)	51453	15	15123	15
2261	Los Bancos	51453	15	15123	15
2262	Los Ocotes	51453	15	15123	15
2263	Los Pinones (El Sauz)	51453	15	15123	16
2264	Los Terreros	51453	15	15123	15
2265	Plan De Chihuahua	51453	15	15123	15
2266	Puerto De Los Duraznos	51453	15	15123	15
2267	Rincon De Arrayanes	51453	15	15123	15
2268	Rincon De Gonzalez	51453	15	15123	15
2269	Canadas De Nanchititla	51454	15	15123	4
2270	Aguacatillo	51454	15	15123	15
2271	Carrizal	51454	15	15123	15
2272	Colcomeca	51454	15	15123	15
2273	El Capire	51454	15	15123	14
2274	Guayabos (El Guayabo)	51454	15	15123	16
2275	La Laguna	51454	15	15123	15
2276	Las Paredes	51454	15	15123	15
2277	Los Bancos	51454	15	15123	15
2278	Los Tejocotes	51454	15	15123	15
2279	Majada De Los Encinos (Majada De Encinos)	51454	15	15123	15
2280	Monte Verde	51454	15	15123	15
2281	Palo Verde	51454	15	15123	15
2282	Palos Prietos	51454	15	15123	15
2283	Pena Calva	51454	15	15123	15
2284	Rincon De Martinez	51454	15	15123	15
2285	Tequesquite (El Tequezquite)	51454	15	15123	15
2286	El Cirare (Cirian De Hilar)	51455	15	15123	15
2287	La Canoa	51455	15	15123	15
2288	Las Parotas	51455	15	15123	15
2289	Los Arrayanes	51455	15	15123	15
2290	Los Llanitos	51455	15	15123	15
2291	Los Tequereques	51455	15	15123	15
2292	Mesa De Los Caballos	51455	15	15123	15
2293	Ojo De Agua-Palo Gordo	51455	15	15123	14
2294	Palo Gordo	51455	15	15123	15
2295	Sesteadero De Abajo	51455	15	15123	15
2296	Sesteadero De Arriba	51455	15	15123	15
2297	Solosuchil	51455	15	15123	15
2298	Las Anonas	51456	15	15123	15
2299	Caja De Agua	51456	15	15123	14
2300	Calabazos (Las Pilas)	51456	15	15123	15
2301	El Cerro	51456	15	15123	15
2302	El Limon	51456	15	15123	14
2303	El Platano	51456	15	15123	15
2304	El Pueblito	51456	15	15123	14
2305	El Rodeo	51456	15	15123	15
2306	La Angostura Dos	51456	15	15123	15
2307	La Angostura Uno (Cerro De La Angostura Uno)	51456	15	15123	15
2308	La Arboleda	51456	15	15123	15
2309	La Camelina	51456	15	15123	15
2310	La Mesa Del Potrero Chiquito	51456	15	15123	15
2311	La Toma	51456	15	15123	15
2312	Los Pericones (Rancheria Los Pericones)	51456	15	15123	15
2313	Mesa De Nietos	51456	15	15123	14
2314	Salitrillo	51456	15	15123	15
2315	Sanguijuelas	51456	15	15123	15
2316	El Sauz Palo Gordo	51456	15	15123	14
2317	Tremesinos	51456	15	15123	15
2318	La Estancia De Nanchititla (La Estancia)	51457	15	15123	15
2319	Cacahuananche	51457	15	15123	15
2320	Cuachinola	51457	15	15123	15
2321	El Carrizal	51457	15	15123	15
2322	El Huizache	51457	15	15123	15
2323	El Jaguey	51457	15	15123	15
2324	El Naranjo	51457	15	15123	14
2325	El Tanque	51457	15	15123	15
2326	Las Lajitas	51457	15	15123	15
2327	Las Pinas	51457	15	15123	15
2328	Los Arrayanes	51457	15	15123	15
2329	Los Pinzanes	51457	15	15123	14
2330	El Ojo De Agua	51457	15	15123	15
2331	Piedra Colorada	51457	15	15123	15
2332	Puerto De Los Terreros	51457	15	15123	15
2333	Puerto De Los Zacatones	51457	15	15123	15
2334	Sesteadero	51457	15	15123	15
2335	Cuahuilotes (Cuajilotes)	51458	15	15123	15
2336	Avellaneda	51458	15	15123	15
2337	El Cascalote	51458	15	15123	15
2338	El Manguito (La Parotilla)	51458	15	15123	15
2339	El Salto De San Jeronimo	51458	15	15123	15
2340	Jocoleche	51458	15	15123	15
2341	Las Trojas	51458	15	15123	15
2342	Lechuguillas	51458	15	15123	15
2343	Los Curindales	51458	15	15123	15
2344	Navarrete	51458	15	15123	15
2345	El Barro	51459	15	15123	15
2346	El Ranchito (El Limoncito)	51459	15	15123	16
2347	Gabazos (El Bagaso)	51459	15	15123	15
2348	Las Garzas (Potrerillos)	51459	15	15123	15
2349	Rincon De Rodriguez	51462	15	15123	4
2350	Carbajales	51462	15	15123	15
2351	Corral Nuevo	51462	15	15123	15
2352	Cruz De Piedra	51462	15	15123	15
2353	El Capire De Acatitlan	51462	15	15123	15
2354	El Limon	51462	15	15123	14
2355	El Mamey Acatitlan	51462	15	15123	14
2356	Jocoal	51462	15	15123	15
2357	La Mesa	51462	15	15123	15
2358	La Palma	51462	15	15123	14
2359	La Unidad (Los Ciruelos)	51462	15	15123	15
2360	Mango Solo	51462	15	15123	15
2361	Rancho Viejo	51462	15	15123	14
2362	Santa Cruz	51462	15	15123	15
2363	El Salitre Estancia Grande	51462	15	15123	15
2364	San Juan Acatitlan (Acatitlan)	51463	15	15123	4
2365	Alborejo (Puerto Alborejo)	51463	15	15123	15
2366	Corral Del Barro	51463	15	15123	15
2367	Cuadrilla De Sanchez	51463	15	15123	14
2368	El Aguacate	51463	15	15123	15
2369	El Naranjo De San Isidro (El Naranjo Primero)	51463	15	15123	15
2370	Hilamache	51463	15	15123	14
2371	Puerto Del Higo	51463	15	15123	15
2372	Rincon Del Hilamache	51463	15	15123	15
2373	Rincon Del Naranjo La Presa	51463	15	15123	15
2374	Salitre Del Puente (Puente Del Salitre)	51463	15	15123	14
2375	Tres Encinos	51463	15	15123	15
2376	Estancia Grande (San Jose Estancia Grande)	51464	15	15123	15
2377	Puerto El Capulin	51464	15	15123	15
2378	Santa Rosa Estancia Grande	51464	15	15123	15
2379	San Simon Piedra Grande (San Simon)	51465	15	15123	14
2380	Hermiltepec (Pena Blanca)	51465	15	15123	4
2381	El Crucillo	51465	15	15123	15
2382	El Manguito	51465	15	15123	15
2383	El Rincon Piedra Grande	51465	15	15123	15
2384	Jalpan	51465	15	15123	15
2385	La Candelaria	51465	15	15123	15
2386	La Minita	51465	15	15123	15
2387	Magadan	51465	15	15123	15
2388	Paso Del Agua (Cristo Rey)	51465	15	15123	14
2389	Piedra Grande	51465	15	15123	14
2390	Salitre Piedra Grande	51465	15	15123	14
2391	Santa Rosa Hermiltepec	51465	15	15123	14
2392	Mesa De Los Espinos (Mesa De Las Escobas)	51465	15	15123	15
2393	El Tecuan	51466	15	15123	15
2394	La Chaqueta	51466	15	15123	15
2395	La Laguna	51466	15	15123	15
2396	Potrero De Palmarillos	51466	15	15123	15
2397	Buenavista	51467	15	15123	15
2398	El Brasil	51467	15	15123	15
2399	El Pueblito	51467	15	15123	14
2400	La Parota	51467	15	15123	15
2401	La Yerbabuena	51467	15	15123	15
2402	Los Bancos	51467	15	15123	15
2403	Los Pozos	51467	15	15123	15
2404	Mesa Del Capulin (Mesa De Los Nanches)	51467	15	15123	15
2405	Pedernales	51467	15	15123	15
2406	Potrero Vallecitos (El Potrero)	51467	15	15123	14
2407	Pungarancho	51467	15	15123	14
2408	San Nicolas	51467	15	15123	15
2409	Vallecitos De Hermiltepec (Vallecito)	51467	15	15123	14
2410	Agua Colorada	51468	15	15123	15
2411	Arrayan	51468	15	15123	15
2412	Canada Del Campanario	51468	15	15123	15
2413	Chirimoya	51468	15	15123	15
2414	Ciprianes	51468	15	15123	14
2415	Cruz De Clavos	51468	15	15123	14
2416	El Campanario	51468	15	15123	14
2417	El Cirian De Hermiltepec	51468	15	15123	14
2418	El Granjen	51468	15	15123	15
2419	Huiztepec	51468	15	15123	15
2420	Rincon Cruz De Clavos	51468	15	15123	15
2421	Rincon De Ciprianes	51468	15	15123	15
2422	San Simon De Guerrero	51470	15	15077	14
2423	San Pedro (El Espinal)	51470	15	15077	2
2424	Cruz Verde	51470	15	15077	2
2425	San Jose (Barrio Tecolote)	51470	15	15077	2
2426	La Fragua	51470	15	15077	2
2427	Santa Cruz	51470	15	15077	2
2428	Santa Rosa (La Gallinada)	51470	15	15077	2
2429	Del Monte	51476	15	15077	2
2430	Estancia Vieja (San Jose La Estancia)	51479	15	15077	15
2431	Los Berros Cuentla	51479	15	15077	15
2432	Mina De Agua	51479	15	15077	15
2433	La Rueda	51480	15	15077	15
2434	San Diego Cuentla (Llano Grande)	51480	15	15077	14
2435	San Gabriel Cuentla	51480	15	15077	14
2436	Titipac Cuentla (Titipac)	51480	15	15077	15
2437	La Rinconada	51480	15	15077	14
2438	Pena Redonda	51480	15	15077	15
2439	Rincon De Los Trigos	51480	15	15077	15
2440	Rancho Viejo Cuentla (Rancho Viejo)	51483	15	15077	15
2441	La Sierrita	51483	15	15077	15
2442	Yerbabuena	51483	15	15077	15
2443	El Mango Cuentla (El Mango)	51484	15	15077	15
2444	El Zapote	51484	15	15077	15
2445	Guardarraya	51484	15	15077	15
2446	El Jocoyol Cuentla (Jocoyoles)	51485	15	15077	15
2447	El Momustle	51485	15	15077	15
2448	La Cumbre	51485	15	15077	15
2449	Amatepec	51500	15	15008	14
2450	Rincon De La Cofradia	51510	15	15008	14
2451	San Martin	51510	15	15008	14
2452	El Aguacate (El Aguacate San Martin)	51510	15	15008	15
2453	Chapuluapan	51513	15	15008	15
2454	Rincon De San Simon	51513	15	15008	15
2455	Corral De Piedra	51513	15	15008	14
2456	Cerro De Tlacotepec (Tlacotepec)	51513	15	15008	14
2457	Coyol De San Simon	51513	15	15008	15
2458	Encinal Verde	51513	15	15008	15
2459	Los Guajes	51514	15	15008	14
2460	San Miguel (San Miguel Zinacausto)	51514	15	15008	14
2461	Coahuilotes (Los Coahuilotes)	51514	15	15008	14
2462	El Malpaso	51514	15	15008	14
2463	Cerro De Santiago	51514	15	15008	15
2464	Guijas Blancas	51514	15	15008	15
2465	El Mango Piedras Anchas	51514	15	15008	15
2466	El Veladero	51515	15	15008	14
2467	La Mora	51515	15	15008	15
2468	El Puerto	51515	15	15008	15
2469	Joya De La Venta	51515	15	15008	15
2470	El Panteon De San Felipe De Jesus	51516	15	15008	15
2471	La Carrera	51516	15	15008	15
2472	Los Encinos	51516	15	15008	15
2473	Los Timbres	51516	15	15008	15
2474	El Monteal (Barranca Papaloapan)	51516	15	15008	14
2475	Las Joyas	51516	15	15008	15
2476	San Felipe De Jesus	51516	15	15008	14
2477	Puente Viejo	51516	15	15008	15
2478	San Simon (San Simon Zozocoltepec)	51517	15	15008	14
2479	Tepehuajes Uno (Tepehuajes De Arriba)	51517	15	15008	14
2480	Tepehuajes (Tepehuajes De Abajo)	51517	15	15008	15
2481	La Parota (La Parota Tepehuajes)	51517	15	15008	15
2482	El Llano	51518	15	15008	15
2483	Cerro De Las Animas (El Cerro De Las Animas)	51523	15	15008	14
2484	El Sitio	51523	15	15008	14
2485	Pueblo Nuevo (San Lucas Pueblo Nuevo)	51523	15	15008	14
2486	Cerro De Las Animas-El Manguito	51523	15	15008	15
2487	San Marcos	51523	15	15008	15
2488	Tepehuastitlan	51524	15	15008	15
2489	Salitre De Lopez	51524	15	15008	15
2490	Palmarillos	51525	15	15008	15
2491	Aguacatitlan (La Carreta)	51525	15	15008	14
2492	Dolores (Hacienda Dolores)	51525	15	15008	14
2493	El Rancho	51525	15	15008	14
2494	El Fresno	51525	15	15008	15
2495	Salitre Palmarillos	51525	15	15008	14
2496	Los Sabinos	51525	15	15008	15
2497	Charco Hondo (El Tlacuache)	51525	15	15008	15
2498	Rincon De Esmeraldas	51526	15	15008	14
2499	Ayuquila	51526	15	15008	14
2500	Las Latas (Ayuquila)	51526	15	15008	14
2501	San Francisco De Los Pinzanes	51526	15	15008	14
2502	La Chupa Rosa	51526	15	15008	15
2503	Los Organos	51526	15	15008	15
2504	Las Pailas	51526	15	15008	15
2505	La Rayuela	51526	15	15008	15
2506	Barranca De Esmeraldas (La Guila)	51526	15	15008	15
2507	Barranca Del Mamey	51527	15	15008	15
2508	Crucero Cerro Del Campo	51527	15	15008	15
2509	Cuadrilla Del Naranjo (Rincon Del Naranjo)	51527	15	15008	15
2510	Cuadrilla Nueva (La Presa)	51527	15	15008	15
2511	El Zapote	51527	15	15008	15
2512	Puente Del Rodeo	51527	15	15008	15
2513	Los Timbres	51527	15	15008	14
2514	La Cofradia	51527	15	15008	14
2515	Cerro Del Campo	51527	15	15008	14
2516	Santiago	51527	15	15008	14
2517	El Ortigo	51527	15	15008	15
2518	Pena Del Cuervo	51527	15	15008	15
2519	Escuela Vieja	51527	15	15008	15
2520	Acatempan	51527	15	15008	15
2521	Cuadrilla Nueva	51527	15	15008	15
2522	Barrio De La Uva	51527	15	15008	15
2523	Palmar Chico	51530	15	15008	14
2524	Salitre Santa Barbara (Santa Barbara)	51530	15	15008	14
2525	El Conejo (Conejo Viejo)	51530	15	15008	4
2526	Aviacion (Campo De Aviacion)	51530	15	15008	4
2527	La Chaqueta	51530	15	15008	15
2528	El Pantalon	51530	15	15008	15
2529	El Convento	51530	15	15008	15
2530	Los Ajoques	51533	15	15008	15
2531	El Tlapanco	51533	15	15008	14
2532	Meyuca	51533	15	15008	15
2533	Cerro Del Coyol	51533	15	15008	15
2534	Barranca Del Coyol	51533	15	15008	15
2535	San Juan Tizapan (La Haciendita)	51533	15	15008	15
2536	Cristo Rey (Guacamayas)	51533	15	15008	15
2537	Matuz Puerto Del Rodeo	51534	15	15008	14
2538	San Antonio Matuz	51534	15	15008	15
2539	La Palma	51534	15	15008	4
2540	Las Ceibas	51534	15	15008	15
2541	Potrerillos (Potrerillos Matuz)	51534	15	15008	15
2542	Pinzanes Matuz	51534	15	15008	15
2543	El Arrayan	51534	15	15008	15
2544	Cuadrilla De Lopez	51535	15	15008	14
2545	El Tamarindo	51535	15	15008	4
2546	Guayabillos	51535	15	15008	15
2547	Corral Viejo	51536	15	15008	15
2548	Santa Barbara	51536	15	15008	15
2549	Mango Matuz	51536	15	15008	15
2550	Buenavista	51536	15	15008	15
2551	El Mamey	51537	15	15008	15
2552	Huixtitla	51537	15	15008	14
2553	Amadores (Los Amador)	51537	15	15008	14
2554	Cincuenta Arrobas	51537	15	15008	14
2555	Quimichatenco (Barranca De Quimichatenco)	51537	15	15008	14
2556	El Zapote (El Zapote Lopez)	51537	15	15008	15
2557	El Zapote Cincuenta Arrobas (El Zapote)	51537	15	15008	15
2558	San Jose (San Jose Del Palmar)	51537	15	15008	15
2559	Barranca De Gallegos	51537	15	15008	15
2560	El Pino	51540	15	15008	15
2561	Tierra Azul	51540	15	15008	15
2562	Platanal	51540	15	15008	15
2563	Los Colorines	51540	15	15008	15
2564	Los Espinos	51540	15	15008	15
2565	El Consuelo	51540	15	15008	15
2566	Puerto De La Uva	51540	15	15008	15
2567	El Paraje	51540	15	15008	15
2568	Tlalchichilpan	51543	15	15008	15
2569	El Rodeo	51543	15	15008	15
2570	Sumpancle	51544	15	15008	15
2571	La Goleta	51544	15	15008	14
2572	Zacatones	51544	15	15008	15
2573	Tlatlaya	51550	15	15105	14
2574	La Cueva	51553	15	15105	15
2575	Loma Larga	51553	15	15105	14
2576	Pena Del Agua	51553	15	15105	15
2577	Piedra Ancha	51553	15	15105	15
2578	Puerto Frio	51553	15	15105	15
2579	Teopazul (Teopazul El Encinal)	51553	15	15105	15
2580	Piedra Ancha Ii	51553	15	15105	15
2581	La Union	51553	15	15105	15
2582	Coatepec (Coatepequito)	51553	15	15105	14
2583	Miraveles	51553	15	15105	15
2584	Dieciocho De Marzo	51553	15	15105	15
2585	El Terroncillo	51553	15	15105	15
2586	San Lucas	51553	15	15105	15
2587	Corral De Piedra Dos (Corral De Piedra)	51554	15	15105	15
2588	Juntas Del Paso Topilar	51554	15	15105	15
2589	Arenal	51554	15	15105	15
2590	Tecomatlan	51554	15	15105	15
2591	Cerro Del Morado	51554	15	15105	15
2592	El Revelado	51554	15	15105	15
2593	El Potrero	51555	15	15105	15
2594	La Laguna Puerto De La Arena	51555	15	15105	15
2595	Puerto De La Arena	51555	15	15105	14
2596	Plan De La Cuadrilla	51555	15	15105	15
2597	Cuadrilla De Los Sotero	51556	15	15105	15
2598	Juntas Del Rio Limon	51556	15	15105	15
2599	San Mateo (San Mateo Guayatenco)	51556	15	15105	14
2600	El Limon	51556	15	15105	15
2601	El Mango	51556	15	15105	15
2602	Cuadrilla De Gutierrez	51556	15	15105	15
2603	Los Ocotes	51557	15	15105	14
2604	San Juan Tetitlan	51557	15	15105	14
2605	Benito Juarez	51557	15	15105	4
2606	Barriales	51558	15	15105	15
2607	La Cofradia	51558	15	15105	15
2608	Pueblo Nuevo	51558	15	15105	4
2609	Corral Parota (Tepehuastitlan)	51559	15	15105	15
2610	La Guacamaya	51559	15	15105	15
2611	Mazatitla	51559	15	15105	15
2612	Cuadrilla De Flores	51559	15	15105	15
2613	Santa Cruz	51559	15	15105	14
2614	Santa Maria	51559	15	15105	14
2615	La Cubata	51560	15	15105	15
2616	Limon Terrero	51560	15	15105	15
2617	Azuchil	51560	15	15105	15
2618	El Poroche	51564	15	15105	15
2619	El Tiquimil	51564	15	15105	15
2620	Los Bautistas (Cerro De Los Bautistas)	51564	15	15105	15
2621	Las Juntas De Azuchil	51564	15	15105	15
2622	El Devanador	51565	15	15105	15
2623	Vuelta Del Rio	51565	15	15105	14
2624	Coahuilotes (Pueblo Nuevo)	51566	15	15105	15
2625	El Naranjito (Naranjito Del Paso)	51566	15	15105	15
2626	Ranchos Nuevos	51566	15	15105	15
2627	El Zapote (El Zapote San Antonio Del Rosario)	51566	15	15105	14
2628	Cacahuananche	51566	15	15105	15
2629	La Lagunilla	51568	15	15105	14
2630	Agua Fria	51569	15	15105	15
2631	La Vibora	51569	15	15105	15
2632	Las Juntas (Las Juntas Del Paso)	51569	15	15105	15
2633	Paso De Jaquinicuil	51569	15	15105	14
2634	El Naranjito	51569	15	15105	2
2635	El Reparo	51569	15	15105	15
2636	El Ciruelo	51569	15	15105	15
2637	Los Limones	51569	15	15105	15
2638	Santa Ana Zicatecoyan	51570	15	15105	14
2639	Tierra Blanca	51570	15	15105	4
2640	Barranca De Las Flores	51572	15	15105	15
2641	Chachalacatenco	51572	15	15105	15
2642	El Alambique	51572	15	15105	15
2643	Pena Colorada	51572	15	15105	15
2644	Pinzan Morado	51572	15	15105	15
2645	Plan Del Alambique	51572	15	15105	15
2646	El Monton	51573	15	15105	15
2647	El Tamarindo	51573	15	15105	15
2648	El Toroal	51573	15	15105	15
2649	San Juan Corral	51573	15	15105	14
2650	La Parota	51573	15	15105	15
2651	Los Hornos	51574	15	15105	15
2652	Pinzan Morado (Cerro Blanco)	51574	15	15105	15
2653	Rio Topilar (Topilar)	51574	15	15105	15
2654	Charco Del Lagarto	51575	15	15105	15
2655	El Manguito	51575	15	15105	15
2656	Pena Del Organo	51575	15	15105	14
2657	Cuadrilla Nueva	51576	15	15105	15
2658	Juntas De Santa Ana Zicatecoyan	51576	15	15105	15
2659	El Zopilote	51576	15	15105	14
2660	Moctezuma	51576	15	15105	4
2661	Rancho Cua	51576	15	15105	15
2662	Amacuatitla	51577	15	15105	15
2663	Puerto Minatitlan	51577	15	15105	15
2664	Cruz Del Norte	51577	15	15105	15
2665	El Gavilan	51577	15	15105	15
2666	Puerto Seco	51577	15	15105	14
2667	Cerro De Aguacatepec	51578	15	15105	15
2668	El Mango	51578	15	15105	15
2669	Corral De Piedra	51578	15	15105	15
2670	Salitrillo	51578	15	15105	15
2671	Rincon Del Aguacate	51578	15	15105	14
2672	Salitre Grande	51578	15	15105	15
2673	La Alcantarilla	51578	15	15105	15
2674	El Suchual De Santa Ana (El Suchual)	51579	15	15105	15
2675	San Felipe Tepehuastitlan	51579	15	15105	15
2676	Pie Del Cerro	51579	15	15105	14
2677	Tejupilquito	51579	15	15105	14
2678	La Cofradia	51579	15	15105	16
2679	Cuadrilla Del Cirian (Cirian Grande)	51579	15	15105	15
2680	El Limo	51580	15	15105	15
2681	San Francisco De Asis (San Francisco)	51580	15	15105	14
2682	Tlacocuspan (Tlacocuspan Santa Cruz)	51580	15	15105	14
2683	Palmar Grande	51582	15	15105	14
2684	Macuatitla	51583	15	15105	15
2685	Pie Del Cerro San Vicente	51583	15	15105	15
2686	Palma Torcida	51583	15	15105	14
2687	El Salitre Ojo De Agua	51584	15	15105	15
2688	Cuadrilla Nueva	51584	15	15105	15
2689	Ancon De Los Curieles	51584	15	15105	2
2690	El Higo Prieto	51584	15	15105	15
2691	San Pedro Limon	51585	15	15105	14
2692	El Naranjo Palmar Grande	51586	15	15105	15
2693	Palos Verdes	51586	15	15105	14
2694	El Cascalote	51587	15	15105	15
2695	Cirian Grande	51587	15	15105	15
2696	El Guayabo	51587	15	15105	15
2697	El Llano	51587	15	15105	15
2698	Huixtitla	51587	15	15105	15
2699	Pena Blanca	51587	15	15105	15
2700	Rancho Viejo	51587	15	15105	15
2701	Mayaltepec	51587	15	15105	14
2702	El Guitarratel	51588	15	15105	15
2703	El Sauz	51588	15	15105	15
2704	Puerto De Los Martinez	51588	15	15105	15
2705	Las Esmeraldas (Puerto Del Organo)	51588	15	15105	15
2706	Las Esmeraldas	51588	15	15105	15
2707	Rincon Grande	51590	15	15105	14
2708	Las Juntas	51598	15	15105	15
2709	Palos Altos	51598	15	15105	15
2710	San Antonio Del Rosario	51598	15	15105	14
2711	El Naranjo	51598	15	15105	14
2712	Nuevo Copaltepec	51598	15	15105	14
2713	El Temblor	51598	15	15105	14
2714	La Parota	51599	15	15105	15
2715	Ancon De La Presa	51599	15	15105	15
2716	Sultepec De Pedro Ascencio De Alquisiras	51600	15	15080	14
2717	Capula	51603	15	15080	14
2718	Hacienda De Real De Abajo (Santa Lucia)	51604	15	15080	15
2719	Diego Sanchez	51605	15	15080	14
2720	La Cienega	51605	15	15080	15
2721	Santa Cruz (Santa Cruz Texcalapa)	51606	15	15080	14
2722	Santo Tomas De Las Flores (Santo Tomas)	51606	15	15080	14
2723	La Albarrada	51607	15	15080	15
2724	La Union	51607	15	15080	14
2725	Sultepequito	51610	15	15080	14
2726	San Isidro Xochitla	51610	15	15080	14
2727	La Laguna	51610	15	15080	2
2728	San Miguel Terrero	51610	15	15080	14
2729	Santa Anita	51613	15	15080	14
2730	Pepechuca	51613	15	15080	15
2731	San Hipolito Zacatales	51613	15	15080	15
2732	Sultepequito	51613	15	15080	7
2733	Las Penas	51614	15	15080	15
2734	El Rincon Del Cristo (Rinconada Del Cristo)	51614	15	15080	15
2735	El Cristo	51614	15	15080	15
2736	El Momoxtle	51614	15	15080	15
2737	Aserradero Viejo	51620	15	15080	15
2738	Puerto Frio	51620	15	15080	15
2739	La Troja Vieja	51620	15	15080	15
2740	Los Epazotes	51620	15	15080	15
2741	Puentecillas	51623	15	15080	14
2742	Las Mesas	51623	15	15080	15
2743	Cuatro Cruces	51623	15	15080	15
2744	La Virgen	51624	15	15080	7
2745	San Jose El Potrero	51624	15	15080	15
2746	Trojes	51624	15	15080	14
2747	Segunda Manzana De Cuatro Cruces	51624	15	15080	16
2748	Manial De Guadalupe De Abajo	51633	15	15080	15
2749	Manial De Guadalupe De Arriba	51633	15	15080	14
2750	Cruz De Cedro	51633	15	15080	15
2751	Mextepec	51634	15	15080	14
2752	San Miguelito	51634	15	15080	15
2753	El Ranchito	51634	15	15080	15
2754	San Francisco De Asis	51634	15	15080	15
2755	El Potrero (Potrero De Guadalupe)	51635	15	15080	15
2756	Potzontepec	51636	15	15080	14
2757	El Calvarito	51636	15	15080	14
2758	El Teamate	51637	15	15080	14
2759	Salayatla	51637	15	15080	15
2760	Salinas	51637	15	15080	15
2761	Atzumpa	51637	15	15080	14
2762	Rincon De Los Aguilares	51637	15	15080	15
2763	San Pedro Hueyahualco	51640	15	15080	14
2764	Jalpan (Jalpa)	51644	15	15080	14
2765	El Huizache	51644	15	15080	15
2766	San Miguel Totolmaloya	51645	15	15080	14
2767	Cojaltitla	51645	15	15080	15
2768	Tenanguillo De Las Penas	51645	15	15080	15
2769	Laguna Verde	51645	15	15080	15
2770	El Naranjo	51646	15	15080	15
2771	Puente Mocho	51647	15	15080	15
2772	San Jose Xochitla	51647	15	15080	15
2773	Coquillo	51650	15	15080	14
2774	Metlaltepec	51650	15	15080	14
2775	Filo De Los Amates	51650	15	15080	15
2776	Las Joyas	51650	15	15080	15
2777	Laguna Seca	51653	15	15080	15
2778	Capulatengo	51653	15	15080	15
2779	San Nicolas Del Cobre (San Nicolas)	51654	15	15080	15
2780	Tehuilotepec	51654	15	15080	15
2781	El Puerto Del Teamate (Puerto De Las Majadas)	51655	15	15080	15
2782	Santa Maria	51670	15	15097	2
2783	Texcaltitlan	51670	15	15097	14
2784	San Miguel	51670	15	15097	2
2785	Acatitlan	51670	15	15097	2
2786	Tlacotepec	51673	15	15097	15
2787	Venta Morales ( El Pedregal )	51673	15	15097	15
2788	Palo Amarillo	51673	15	15097	15
2789	El Agostadero	51673	15	15097	15
2790	Palmillas	51674	15	15097	14
2791	Ojo De Agua	51674	15	15097	15
2792	Venta Morales (La Laguna)	51674	15	15097	7
2793	San Agustin	51675	15	15097	14
2794	El Chapaneal	51675	15	15097	14
2795	Gavia Chica ( Rincon )	51675	15	15097	15
2796	Los Lirios	51675	15	15097	15
2797	Las Tablas (Las Tablas San Jose)	51675	15	15097	15
2798	San Jose	51675	15	15097	15
2799	El Salto	51676	15	15097	15
2800	Texcapilla	51676	15	15097	14
2801	Llano Grande	51676	15	15097	15
2802	Nueva Santa Maria	51676	15	15097	15
2803	Jesus Del Monte	51693	15	15097	14
2804	Yuytepec	51693	15	15097	15
2805	Agua Del Trebol	51694	15	15097	15
2806	Las Paredes	51694	15	15097	15
2807	Hueyatenco	51695	15	15097	14
2808	Carbajal	51695	15	15097	4
2809	Noxtepec	51695	15	15097	4
2810	Rastrojo Largo	51695	15	15097	15
2811	Chiquiuntepec (Chiquintepec)	51696	15	15097	4
2812	San Francisco	51697	15	15097	14
2813	Arroyo Seco	51697	15	15097	4
2814	Coatepec Harinas	51700	15	15021	14
2815	Primera De San Miguel (La Punta)	51700	15	15021	15
2816	Segunda De Analco (La Presa)	51700	15	15021	15
2817	Segunda De San Miguel (El Cerrito)	51704	15	15021	2
2818	Primera De Zacanguillo (Santo Nino Doctor)	51705	15	15021	15
2819	Guadalupe	51713	15	15021	4
2820	Cochisquila	51714	15	15021	14
2821	Plan De San Francisco	51714	15	15021	15
2822	Cuentla	51714	15	15021	15
2823	Primera De Analco	51715	15	15021	15
2824	Acuitlapilco	51716	15	15021	14
2825	El Potrero	51716	15	15021	4
2826	San Jose Del Progreso (San Jose)	51720	15	15021	14
2827	Loma De Acuitlapilco	51720	15	15021	14
2828	Santo Nino	51720	15	15021	15
2829	San Martin El Salto	51720	15	15021	15
2830	Zacatones (San Felipe De Jesus)	51720	15	15021	15
2831	La Providencia	51723	15	15021	15
2832	El Telar	51723	15	15021	14
2833	Potrero Redondo	51723	15	15021	14
2834	Agua Bendita	51723	15	15021	14
2835	El Picacho	51723	15	15021	15
2836	La Conchita	51723	15	15021	15
2837	Las Trojes	51723	15	15021	15
2838	Segunda Del Monte (La Presa)	51724	15	15021	14
2839	Primera Del Monte (La Presa)	51724	15	15021	14
2840	Primera De Santa Ana	51724	15	15021	15
2841	Segunda De Zacanguillo	51724	15	15021	15
2842	Segunda De Santa Ana	51724	15	15021	2
2843	Las Jaras	51725	15	15021	15
2844	Agua Amarga	51726	15	15021	14
2845	San Fernando	51726	15	15021	15
2846	Los Fresnos	51726	15	15021	15
2847	Tecolotepec	51727	15	15021	14
2848	Teocotitla	51727	15	15021	15
2849	El Potrerito (El Potrero)	51727	15	15021	15
2850	Capulin Redondo	51727	15	15021	15
2851	Huayanalco	51727	15	15021	15
2852	Piedras Anchas (Primera Del Monte)	51727	15	15021	15
2853	La Rosa	51727	15	15021	15
2854	Puerta Del Carmen	51730	15	15021	15
2855	Llano Grande	51730	15	15021	14
2856	Meyuca De Morelos (Meyuca)	51733	15	15021	14
2857	Baja De Laja Azul	51733	15	15021	14
2858	Alta De Laja Azul	51733	15	15021	15
2859	El Reynoso	51734	15	15021	14
2860	San Luis (Colonia Hidalgo)	51734	15	15021	15
2861	El Cedrito	51734	15	15021	14
2862	Adolfo Lopez Mateos	51735	15	15021	4
2863	La Cercada	51735	15	15021	15
2864	Chiltepec De Hidalgo	51750	15	15021	14
2865	Las Vueltas	51750	15	15021	14
2866	La Laguna	51750	15	15021	15
2867	Monte De Las Vueltas	51753	15	15021	15
2868	La Galera	51753	15	15021	15
2869	Ixtlahuaca De Villada	51754	15	15021	14
2870	Cruz De Piedra	51754	15	15021	14
2871	Las Mesas	51754	15	15021	14
2872	San Pedro	51754	15	15021	15
2873	San Francisco	51760	15	15113	14
2874	Villa Guerrero	51760	15	15113	14
2875	15 De Mayo	51760	15	15113	17
2876	Santa Cecilia	51760	15	15113	2
2877	Buenavista	51765	15	15113	14
2878	San Felipe	51765	15	15113	14
2879	Jesus Carranza (Rancho De Jesus)	51765	15	15113	14
2880	El Islote	51765	15	15113	14
2881	Ejido De San Mateo Coapexco	51765	15	15113	15
2882	Coxcacoaco	51765	15	15113	15
2883	El Progreso Hidalgo	51766	15	15113	14
2884	La Finca	51767	15	15113	14
2885	Potrero Nuevo	51767	15	15113	14
2886	Ejido De La Finca	51767	15	15113	15
2887	El Venturero Santa Maria Aranzazu	51773	15	15113	15
2888	San Diego	51773	15	15113	14
2889	Cruz Vidriada	51773	15	15113	14
2890	Santa Maria Aranzazu (Santa Maria)	51775	15	15113	14
2891	La Joya	51775	15	15113	15
2892	San Miguel	51776	15	15113	14
2893	San Lucas	51776	15	15113	14
2894	San Bartolome (San Bartolo)	51777	15	15113	14
2895	San Jose	51777	15	15113	14
2896	El Moral	51777	15	15113	14
2897	Los Ranchos De San Jose	51777	15	15113	15
2898	Cuajimalpa (Los Cuervos)	51777	15	15113	15
2899	Zanjillas San Bartolome	51777	15	15113	15
2900	San Mateo Coapexco	51783	15	15113	14
2901	Santiago Oxtotitlan	51783	15	15113	14
2902	Zacango	51783	15	15113	14
2903	Loma De Zacango (El Venturero)	51783	15	15113	15
2904	Totolmajac	51784	15	15113	14
2905	El Carmen	51784	15	15113	14
2906	El Izote	51784	15	15113	14
2907	San Pedro Buenos Aires (San Pedro)	51784	15	15113	14
2908	Porfirio Diaz	51785	15	15113	14
2909	San Gaspar	51786	15	15113	14
2910	La Loma De La Concepcion (La Loma)	51786	15	15113	15
2911	Matlazinca	51786	15	15113	14
2912	Tequimilpa	51786	15	15113	14
2913	El Penon	51786	15	15113	15
2914	Potrero De La Sierra	51786	15	15113	15
2915	Paraje El Cuetzillo	51800	15	15117	15
2916	Zacualpan	51800	15	15117	14
2917	Santiago	51800	15	15117	14
2918	Los Zapotes (Barrio San Jose)	51800	15	15117	2
2919	Tlapexco	51800	15	15117	15
2920	Huitzoltepec	51810	15	15117	14
2921	Ayotuxco	51813	15	15117	14
2922	San Juan	51814	15	15117	15
2923	Coloxtitlan	51814	15	15117	14
2924	Tetzicapan (Texicapan)	51814	15	15117	4
2925	Gama De La Paz	51815	15	15117	14
2926	Zotzocola	51815	15	15117	14
2927	El Sitio	51815	15	15117	14
2928	San Jeronimo	51815	15	15117	15
2929	El Fresno	51816	15	15117	14
2930	El Salto	51816	15	15117	14
2931	El Durazno	51816	15	15117	15
2932	Tres Cruces	51817	15	15117	15
2933	Rio Florido 2Da. Seccion	51817	15	15117	14
2934	El Colorin	51817	15	15117	15
2935	Rio Florido 1Ra. Seccion	51817	15	15117	15
2936	Piedra Parada	51820	15	15117	14
2937	Tepextitla 2Da. Seccion	51820	15	15117	14
2938	El Despoblado	51825	15	15117	14
2939	Agua Dulce	51825	15	15117	15
2940	Los Ejidos	51825	15	15117	15
2941	La Luz	51826	15	15117	14
2942	Las Huertas	51826	15	15117	14
2943	Apetlahuacan	51826	15	15117	14
2944	El Cortijo	51827	15	15117	14
2945	Los Planes Vista Hermosa	51827	15	15117	15
2946	Zacualpilla	51827	15	15117	14
2947	Tepextitla 1Ra. Seccion	51827	15	15117	15
2948	Los Barriales	51850	15	15117	15
2949	Hueytecoxco	51850	15	15117	15
2950	Tres Cruces	51850	15	15117	15
2951	Mamatla	51850	15	15117	14
2952	El Coyol	51850	15	15117	15
2953	Memetla	51854	15	15117	2
2954	Cruz De Quiote	51854	15	15117	15
2955	La Mora	51854	15	15117	15
2956	Velixtla	51854	15	15117	15
2957	Teocaltzingo	51855	15	15117	15
2958	El Verdecillo	51855	15	15117	15
2959	La Trinidad	51855	15	15117	15
2960	Yolotepec	51855	15	15117	15
2961	Ixtayotla	51856	15	15117	14
2962	Coronas	51856	15	15117	15
2963	San Antonio Amealco	51857	15	15117	14
2964	Calatepec	51857	15	15117	15
2965	Huaxtitla	51857	15	15117	15
2966	La Cofradia	51857	15	15117	15
2967	Almoloya De Alquisiras	51860	15	15004	14
2968	Jaltepec De Arriba	51860	15	15004	14
2969	Cuarta Manzana	51860	15	15004	15
2970	Cerro De Tlapexco (Segunda Manzana)	51860	15	15004	2
2971	La Union Riva Palacio	51863	15	15004	14
2972	Totoltepec De La Paz	51863	15	15004	14
2973	Cerro Del Guayabo	51863	15	15004	15
2974	La Barranca	51863	15	15004	15
2975	La Guadalupana	51863	15	15004	4
2976	Loma Larga	51863	15	15004	15
2977	Totoltepec De Arriba	51863	15	15004	15
2978	San Andres Tepetitlan	51864	15	15004	14
2979	Plutarco Gonzalez (Higueras)	51864	15	15004	14
2980	Capulmanca	51864	15	15004	15
2981	Quinta Manzana	51865	15	15004	14
2982	Ahuacatitlan (Aguacatitlan)	51865	15	15004	14
2983	Agua Fria	51866	15	15004	14
2984	Tepehuajes	51866	15	15004	7
2985	Las Mesas	51866	15	15004	14
2986	Los Ranchos	51866	15	15004	15
2987	Mesa Del Rio	51866	15	15004	15
2988	Progreso Los Hernandez (Colonia Los Hernandez)	51867	15	15004	15
2989	San Antonio Pachuquilla	51867	15	15004	14
2990	Buenos Aires	51867	15	15004	14
2991	Llano De Las Casas	51867	15	15004	14
2992	San Jose Tizates (Tizates)	51867	15	15004	14
2993	Vista Hermosa	51867	15	15004	15
2994	Cuauhtenco	51870	15	15004	7
2995	Sexta Manzana	51874	15	15004	15
2996	Los Pinos	51874	15	15004	15
2997	El Mirador	51874	15	15004	15
2998	La Lobera	51874	15	15004	15
2999	Plan De Vigas	51875	15	15004	14
3000	Yerbabuena	51875	15	15004	15
3001	Los Perez	51880	15	15004	15
3002	Aquiapan	51880	15	15004	15
3003	Triguillos	51883	15	15004	14
3004	Cuevillas	51883	15	15004	15
3005	Ixtapan De La Sal	51900	15	15040	14
3006	Santa Ana	51904	15	15040	2
3007	San Pedro	51904	15	15040	4
3008	Santa Catarina	51905	15	15040	4
3009	10 De Agosto	51905	15	15040	4
3010	Revolucion	51905	15	15040	4
3011	Los Cedros	51906	15	15040	4
3012	Infonavit	51906	15	15040	17
3013	5 De Febrero	51906	15	15040	4
3014	3 De Mayo	51906	15	15040	4
3015	San Gaspar	51907	15	15040	2
3016	Bugambilias	51907	15	15040	10
3017	Ixtapita	51907	15	15040	4
3018	El Abrojo	51910	15	15040	14
3019	Los Naranjos	51915	15	15040	14
3020	Juarez	51915	15	15040	4
3021	Ahuacatitlan	51916	15	15040	14
3022	San Jose Del Arenal	51916	15	15040	14
3023	San Miguel Laderas	51916	15	15040	14
3024	Yerbas Buenas	51916	15	15040	14
3025	Plan De San Miguel	51916	15	15040	14
3026	El Rincon De Dios Yerbas Buenas	51916	15	15040	15
3027	San Pablo	51916	15	15040	15
3028	San Diego Alcala	51917	15	15040	15
3029	Llano De La Union	51917	15	15040	14
3030	Santa Ana Xochuca	51917	15	15040	14
3031	Llano De San Diego	51917	15	15040	15
3032	Palo Blanco	51917	15	15040	4
3033	El Progreso	51917	15	15040	4
3034	Tlacochaca	51920	15	15040	14
3035	San Pedro Tlacochaca	51920	15	15040	15
3036	San Andres	51920	15	15040	15
3037	Portezuelos	51920	15	15040	15
3038	Yautepec	51923	15	15040	14
3039	El Salitre	51924	15	15040	14
3040	Rancho San Diego	51924	15	15040	10
3041	Residencial Cipres	51924	15	15040	10
3042	Malinaltenango	51930	15	15040	14
3043	Tecomatepec	51933	15	15040	14
3044	San Alejo	51933	15	15040	14
3045	Puerta Grande	51933	15	15040	14
3046	El Refugio	51933	15	15040	15
3047	El Arenal De Las Ollas	51933	15	15040	15
3048	Coaxusco	51936	15	15040	14
3049	Meson Nuevo	51937	15	15040	14
3050	Tonatico Centro	51950	15	15107	4
3051	Santa Maria Norte	51950	15	15107	2
3052	San Sebastian	51950	15	15107	2
3053	San Gaspar	51950	15	15107	2
3054	Santa Maria Sur	51950	15	15107	2
3055	San Felipe	51950	15	15107	2
3056	Porton De Sueno	51950	15	15107	17
3057	Paso De San Juan	51953	15	15107	4
3058	La Comunidad	51954	15	15107	15
3059	San Miguel	51955	15	15107	15
3060	El Rincon	51956	15	15107	15
3061	El Trapiche	51956	15	15107	4
3062	Los Amates (San Jose De Los Amates)	51959	15	15107	15
3063	Tlacopan	51960	15	15107	15
3064	La Audiencia	51963	15	15107	15
3065	San Bartolo	51963	15	15107	15
3066	Salinas	51964	15	15107	15
3067	El Terrero	51964	15	15107	15
3068	El Zapote	51970	15	15107	15
3069	La Puerta De Santiago	51973	15	15107	15
3070	Ojo De Agua	51974	15	15107	15
3071	Colixtlahuacan	51974	15	15107	15
3072	La Vega	51977	15	15107	15
3073	Santa Ana	51980	15	15119	2
3074	San Mateo	51980	15	15119	2
3075	Zumpahuacan	51980	15	15119	14
3076	San Juan	51980	15	15119	14
3077	San Pedro	51980	15	15119	4
3078	San Agustin	51980	15	15119	2
3079	San Miguel	51980	15	15119	2
3080	La Ascension	51980	15	15119	2
3081	La Cabecera	51980	15	15119	2
3082	San Nicolas Palo Dulce	51984	15	15119	4
3083	Guadalupe Ahuacatlan	51984	15	15119	14
3084	Llano Del Copal	51985	15	15119	15
3085	Santiaguito	51985	15	15119	15
3086	San Pablo Tejalpa	51986	15	15119	14
3087	Santa Catarina	51986	15	15119	14
3088	San Miguel Ateopa	51986	15	15119	15
3089	San Jose Tecontla	51987	15	15119	15
3090	San Antonio Guadalupe	51987	15	15119	14
3091	Guadalupe Tlapizalco	51988	15	15119	14
3092	Santa Cruz De Los Pilares	51989	15	15119	14
3093	San Gaspar	51990	15	15119	14
3094	San Mateo Despoblado	51994	15	15119	15
3095	Amolonca	51994	15	15119	15
3096	Santa Maria La Asuncion	51994	15	15119	14
3097	Chiapa San Isidro	51995	15	15119	15
3098	Guadalupe Chiltamalco	51995	15	15119	15
3099	Santa Ana Despoblado	51995	15	15119	15
3100	San Pedro Guadalupe (Despoblado)	51995	15	15119	15
3101	Santa Cruz Atempa	51995	15	15119	14
3102	Ahuatzingo	51996	15	15119	14
3103	El Zapote	51997	15	15119	15
3104	Guadalupe Victoria	51997	15	15119	4
3105	El Tamarindo	51997	15	15119	15
3106	Lerma De Villada Centro	52000	15	15051	14
3107	Hacienda Santa Clara	52004	15	15051	10
3108	Bosques De Lerma	52004	15	15051	10
3109	Parque Industrial Cerrillo I	52004	15	15051	20
3110	Parque Industrial Cerrillo Ii	52004	15	15051	20
3111	Parque Industrial Lerma	52004	15	15051	20
3112	Guadalupe La Cienega	52004	15	15051	4
3113	La Mota	52004	15	15051	4
3114	Isidro Fabela	52004	15	15051	4
3115	Valle De Lerma	52004	15	15051	10
3116	Cideco	52004	15	15051	17
3117	Auris	52004	15	15051	17
3118	Infonavit	52004	15	15051	10
3119	Emiliano Zapata	52004	15	15051	4
3120	Santa Clara	52004	15	15051	10
3121	Los Cedros 400	52004	15	15051	10
3122	La Bomba	52004	15	15051	4
3123	Nueva Ameyalco	52004	15	15051	4
3124	San Isidro	52004	15	15051	4
3125	El Porvenir Ll	52004	15	15051	4
3126	Los Olivos	52005	15	15051	10
3127	Valle De Encinos	52005	15	15051	10
3128	Residencial Tires	52005	15	15051	10
3129	La Toscana Residencial	52005	15	15051	10
3130	El Panteon	52005	15	15051	4
3131	San Jose El Llanito	52005	15	15051	14
3132	Amomolulco	52005	15	15051	14
3133	Club De Golf Los Encinos	52005	15	15051	10
3134	Hacienda Lerma	52006	15	15051	10
3135	El Calvario La Merced	52006	15	15051	4
3136	La Estacion	52006	15	15051	4
3137	El Arbol	52010	15	15051	15
3138	San Nicolas Peralta	52010	15	15051	14
3139	Alvaro Obregon Tlalmimilolpan	52010	15	15051	4
3140	La Loma	52010	15	15051	4
3141	San Pablo	52010	15	15051	4
3142	El Espino Peralta	52020	15	15051	14
3143	Casa Blanca (Tierras Nuevas)	52020	15	15051	4
3144	El Caracol	52030	15	15051	4
3145	San Pedro Tultepec	52030	15	15051	14
3146	Santa Cruz Tultepec	52030	15	15051	14
3147	Alfredo Del Mazo	52030	15	15051	4
3148	Adolfo Lopez Mateos	52030	15	15051	4
3149	El Tiradero	52040	15	15051	4
3150	San Miguel Ameyalco	52040	15	15051	14
3151	La Montoya	52040	15	15051	15
3152	Ojo De Agua	52040	15	15051	4
3153	Cristo Rey	52040	15	15051	4
3154	Santiago Analco	52043	15	15051	14
3155	Ejido De San Mateo Atarasquillo	52044	15	15051	4
3156	San Mateo Atarasquillo	52044	15	15051	14
3157	Santa Maria Atarasquillo	52044	15	15051	14
3158	Las Aguilas	52044	15	15051	4
3159	Canada De Alferes	52045	15	15051	14
3160	Salazar	52045	15	15051	14
3161	Llano Capacho	52045	15	15051	14
3162	Santa Cruz Chignahuapan	52046	15	15051	14
3163	Agricola Analco	52047	15	15051	4
3164	La Manga ( La Laguna )	52047	15	15051	15
3165	Cucuhapan	52047	15	15051	4
3166	San Lorenzo Huitzizilapan	52047	15	15051	7
3167	Dolores (Rancheria Dolores)	52050	15	15051	4
3168	Flor De Gallo Huitzizilapan	52050	15	15051	15
3169	Santa Maria Tlalmimilolpan	52050	15	15051	14
3170	La Concepcion Xochicuautla	52050	15	15051	14
3171	Metate Viejo Tlalmimilolpan	52050	15	15051	14
3172	San Agustin Huitzizilapan	52050	15	15051	14
3173	San Lorenzo Huitzizilapan	52050	15	15051	14
3174	San Pedro Huitzizilapan	52050	15	15051	14
3175	Santa Catarina	52050	15	15051	14
3176	Zacamulpa Huitzizilapan	52050	15	15051	14
3177	Zacamulpa Tlalmimilolpan	52050	15	15051	14
3178	Santa Cruz Huitzizilapan	52050	15	15051	15
3179	Guadalupe Victoria Huitzizilapan	52050	15	15051	4
3180	Adolfo Lopez Mateos Huitzizilapan	52050	15	15051	4
3181	N Dexi Huitzizilapan	52050	15	15051	4
3182	San Francisco Xochicuautla	52054	15	15051	14
3183	Buenavista	52054	15	15051	4
3184	La Joya	52054	15	15051	4
3185	Barranca Grande	52055	15	15051	14
3186	Pueblo Nuevo Tlalmimilolpan	52055	15	15051	14
3187	La Reforma Tlalmimilolpan	52055	15	15051	4
3188	La Unidad Huitzizilapan	52059	15	15051	14
3189	San Martin Las Rajas Huitzizilapan	52059	15	15051	14
3190	La Lupita ( Casas Viejas )	52059	15	15051	14
3191	Las Mesas Huitzizilapan	52059	15	15051	14
3192	Villas Del Bosque	52060	15	15115	10
3193	Xonacatlan	52060	15	15115	4
3194	Adolfo Lopez Mateos	52060	15	15115	4
3195	San Antonio	52064	15	15115	4
3196	Emiliano Zapata	52065	15	15115	4
3197	La Manga	52067	15	15115	2
3198	Francisco I. Madero	52067	15	15115	4
3199	El Espino	52067	15	15115	4
3200	La Jardona	52067	15	15115	4
3201	Santa Maria Zolotepec	52070	15	15115	14
3202	5 De Mayo	52070	15	15115	4
3203	Los Laureles	52073	15	15115	2
3204	Lomas De Zolotepec (La Loma)	52073	15	15115	2
3205	La Herradura	52073	15	15115	2
3206	San Pedro	52074	15	15115	2
3207	San Miguel Mimiapan	52074	15	15115	14
3208	Los Mesones	52074	15	15115	2
3209	La Cuesta	52074	15	15115	2
3210	San Juan	52074	15	15115	2
3211	La Canada	52075	15	15115	2
3212	Santiago Tejocotillos	52076	15	15115	14
3213	El Rancho	52076	15	15115	2
3214	Celso Vicencio	52076	15	15115	4
3215	Paraje El Candelero	52076	15	15115	4
3216	Paraje Pipileros	52076	15	15115	4
3217	Santa Cruz	52077	15	15115	2
3218	San Juan El Potrero (El Potrero)	52077	15	15115	4
3219	Villa Cuauhtemoc	52080	15	15067	14
3220	De La Rosa	52082	15	15067	2
3221	Solanos	52082	15	15067	2
3222	San Agustin Mimbres	52082	15	15067	14
3223	Fabrica Maria (Pilar Maria)	52082	15	15067	14
3224	De La Barranca	52083	15	15067	2
3225	San Mateo Mozoquilpan	52083	15	15067	14
3226	Santa Maria Tetitla	52083	15	15067	14
3227	La Loma De Puente San Pedro	52084	15	15067	2
3228	La Raya	52084	15	15067	2
3229	La Paja	52084	15	15067	4
3230	Puente San Pedro	52084	15	15067	14
3231	De Mozoquilpan	52085	15	15067	7
3232	De San Juan	52085	15	15067	2
3233	De Santa Maria Tetitla	52085	15	15067	7
3234	El Capulin	52085	15	15067	2
3235	Santa Ana Mayorazgo	52085	15	15067	14
3236	San Isidro Las Trojes	52085	15	15067	14
3237	La Joya	52088	15	15067	4
3238	Guadalupe Victoria	52088	15	15067	4
3239	La Y	52088	15	15067	2
3240	La Florida	52089	15	15067	17
3241	Villa Seca (La Providencia Villa Seca)	52089	15	15067	7
3242	Zona Numero Cuatro San Mateo Capulhuac	52090	15	15067	14
3243	Zona Numero Uno San Mateo Capulhuac	52090	15	15067	14
3244	Zona Numero Tres San Mateo Capulhuac	52090	15	15067	14
3245	Zona Numero Dos San Mateo Capulhuac	52090	15	15067	14
3246	San Mateo Capulhuac	52090	15	15067	14
3247	Rancho El Oxco	52094	15	15067	4
3248	La Trampa	52094	15	15067	4
3249	La Concepcion De Hidalgo	52095	15	15067	14
3250	La Rosa	52096	15	15067	4
3251	La Presa	52096	15	15067	15
3252	La Huanica	52096	15	15067	14
3253	Santa Ana Jilotzingo	52096	15	15067	14
3254	San Mateo Atenco Centro	52100	15	15076	4
3255	400 Uno Residencial	52104	15	15076	10
3256	El Fortin	52104	15	15076	10
3257	Espacio Uno Residecial	52104	15	15076	10
3258	Hacienda Santa Maria	52104	15	15076	10
3259	Residencial San Angel	52104	15	15076	10
3260	Grafito	52104	15	15076	10
3261	Fenix Residencial	52104	15	15076	10
3262	Vitalia San Mateo	52104	15	15076	10
3263	Hacienda Real Residencial	52104	15	15076	10
3264	Tezontle	52104	15	15076	10
3265	Los Perales Residencial	52104	15	15076	10
3266	Villas La Magdalena 3	52104	15	15076	10
3267	Carlos Hank Gonzalez	52104	15	15076	17
3268	La Magdalena	52104	15	15076	2
3269	San Francisco	52104	15	15076	2
3270	San Juan	52104	15	15076	2
3271	San Miguel	52104	15	15076	2
3272	San Nicolas	52104	15	15076	2
3273	Santa Maria	52104	15	15076	2
3274	Santiago	52104	15	15076	2
3275	Cuauhtemoc	52104	15	15076	10
3276	Villas De Metepec San Mateo	52104	15	15076	10
3277	Rinconada San Carlos	52104	15	15076	10
3278	Hacienda El Dorado	52104	15	15076	10
3279	Hacienda El Dorado Ii	52104	15	15076	10
3280	Vista Verde	52104	15	15076	10
3281	Alvaro Obregon	52105	15	15076	4
3282	Buenavista	52105	15	15076	4
3283	La Concepcion	52105	15	15076	2
3284	San Isidro	52105	15	15076	2
3285	San Pedro	52105	15	15076	2
3286	Santa Elena	52105	15	15076	10
3287	Guadalupe	52107	15	15076	2
3288	San Lucas	52107	15	15076	2
3289	Villas De Atenco	52107	15	15076	10
3290	Olmos	52107	15	15076	10
3291	San Roman	52107	15	15076	10
3292	Reforma	52120	15	15076	4
3293	Residencial Campestre Metepec	52140	15	15054	10
3294	Casa Del Pedregal	52140	15	15054	10
3295	Quinta Del Sol	52140	15	15054	5
3296	Residencial Los Cerezos	52140	15	15054	5
3297	Arcos Del Prado	52140	15	15054	5
3298	Villas Dulces	52140	15	15054	5
3299	El Mural	52140	15	15054	5
3300	Grand Regina Residencial	52140	15	15054	5
3301	El Campanario	52140	15	15054	5
3302	Guerrero	52140	15	15054	5
3303	La Herradura Iii	52140	15	15054	10
3304	Los Morillos	52140	15	15054	10
3305	Los Santos	52140	15	15054	5
3306	Los Sauces Ii	52140	15	15054	5
3307	Mayorazgo	52140	15	15054	17
3308	Metepec Centro	52140	15	15054	4
3309	Puerta De Hierro	52140	15	15054	5
3310	San Agustin	52140	15	15054	5
3311	San Lorenzo Coacalco (San Lorenzo)	52140	15	15054	14
3312	San Mateo	52140	15	15054	2
3313	San Miguel	52140	15	15054	2
3314	Santa Cruz	52140	15	15054	2
3315	Santa Teresa	52140	15	15054	10
3316	Villas Amozoc	52140	15	15054	10
3317	Los Robles	52140	15	15054	5
3318	Residencial Balmoral	52140	15	15054	5
3319	Solar	52140	15	15054	5
3320	La Herradura I	52140	15	15054	5
3321	Residencial Alborada	52140	15	15054	5
3322	La Joya	52140	15	15054	5
3323	San Angel	52140	15	15054	5
3324	Villa Dorada	52140	15	15054	5
3325	Villas Chapultepec	52140	15	15054	5
3326	Villas Esperanza	52140	15	15054	5
3327	Villas Ii	52140	15	15054	10
3328	Villas Iii	52140	15	15054	10
3329	Espiritu Santo	52140	15	15054	2
3330	Santiaguito	52140	15	15054	2
3331	Coaxustenco	52140	15	15054	2
3332	Villas Del Sol	52140	15	15054	5
3333	Casa Magna	52140	15	15054	5
3334	Quintas Las Manzanas	52140	15	15054	10
3335	Villa Romana	52140	15	15054	10
3336	Maple	52140	15	15054	5
3337	Rincon Viejo	52140	15	15054	10
3338	De La Asuncion	52143	15	15054	2
3339	Las Minas	52143	15	15054	4
3340	San Miguel Totocuitlapilco	52143	15	15054	14
3341	Condado Del Valle	52144	15	15054	10
3342	Agricola Alvaro Obregon	52144	15	15054	4
3343	Residencial Foresta	52144	15	15054	10
3344	San Lucas Tunco	52145	15	15054	14
3345	San Sebastian	52146	15	15054	14
3346	San Gaspar Tlahuelilpan	52147	15	15054	14
3347	Hacienda San Antonio	52148	15	15054	10
3348	Finca Real	52148	15	15054	10
3349	Los Sauces	52148	15	15054	5
3350	Agricola Lazaro Cardenas	52148	15	15054	4
3351	Llano Grande (El Salitre)	52148	15	15054	4
3352	Residencial La Loma	52149	15	15054	5
3353	Los Alamos	52149	15	15054	10
3354	Andres Molina Enriquez	52149	15	15054	17
3355	La Virgen	52149	15	15054	10
3356	Las Mitras	52149	15	15054	5
3357	Lomas De San Isidro	52149	15	15054	5
3358	Hacienda Del Bosque	52149	15	15054	5
3359	Rincon De San Isidro	52149	15	15054	5
3360	San Isidro Residencial	52149	15	15054	10
3361	San Jose La Pilita	52149	15	15054	4
3362	Valle Del Cristal	52149	15	15054	5
3363	Villas San Agustin	52149	15	15054	10
3364	Los Vitrales	52149	15	15054	5
3365	Villas Magdalena	52149	15	15054	5
3366	Villas Dante	52149	15	15054	10
3367	Las Magnolias	52149	15	15054	5
3368	El Manantial	52150	15	15054	10
3369	El Castano	52150	15	15054	10
3370	La Antigua	52150	15	15054	5
3371	Los Cedros	52154	15	15054	10
3372	Villas Estefania	52154	15	15054	5
3373	Real De Arcos	52154	15	15054	5
3374	Virreyes	52155	15	15054	5
3375	Chopos	52156	15	15054	5
3376	Olmos	52156	15	15054	5
3377	Los Girasoles	52156	15	15054	5
3378	El Porton	52156	15	15054	5
3379	Hipico	52156	15	15054	10
3380	Villas Metepec	52156	15	15054	5
3381	El Hipico	52156	15	15054	4
3382	El Rodeo	52157	15	15054	4
3383	Las Haciendas	52157	15	15054	10
3384	Los Fresnos	52158	15	15054	5
3385	Plazuelas De San Francisco	52158	15	15054	5
3386	Rincon De San Gabriel	52158	15	15054	5
3387	Rinconada San Carlos	52158	15	15054	10
3388	San Francisco Coaxusco	52158	15	15054	14
3389	San Marino	52158	15	15054	10
3390	Residencial Country Club	52159	15	15054	10
3391	Fortanet	52159	15	15054	10
3392	San Carlos	52159	15	15054	10
3393	San Gabriel	52159	15	15054	5
3394	El Arenal	52160	15	15054	4
3395	San Bartolome Tlaltelulco	52160	15	15054	14
3396	Santiaguito	52160	15	15054	2
3397	Urbano Bonanza	52160	15	15054	6
3398	Santa Maria Magdalena Ocotitlan	52161	15	15054	14
3399	El Encino	52164	15	15054	5
3400	San Jorge Pueblo Nuevo	52164	15	15054	14
3401	Union	52164	15	15054	4
3402	Loma Real	52164	15	15054	5
3403	Casa Del Valle	52164	15	15054	10
3404	Residencial Las Palmas	52164	15	15054	10
3405	Girona Residencial	52165	15	15054	10
3406	Las Margaritas	52165	15	15054	10
3407	Agripin Garcia Estrada	52165	15	15054	17
3408	Santa Cruz Ocotitlan	52165	15	15054	2
3409	Dr. Jorge Jimenez Cantu	52166	15	15054	4
3410	La Michoacana	52166	15	15054	4
3411	Luisa Isabel Campos De Jimenez Cantu	52166	15	15054	4
3412	Alteza Residencial Metepec	52167	15	15054	5
3413	Bosques San Juan	52167	15	15054	5
3414	Isidro Fabela	52167	15	15054	17
3415	Jesus Jimenez Gallardo	52167	15	15054	10
3416	Residencial Las Americas	52167	15	15054	10
3417	El Cipres	52167	15	15054	5
3418	Villas San Gregorio	52167	15	15054	5
3419	Municipal	52167	15	15054	4
3420	Las Jaras	52167	15	15054	4
3421	Estoril	52167	15	15054	5
3422	Juan Fernandez Albarran	52167	15	15054	5
3423	Residencial Veranda	52168	15	15054	5
3424	Prados De Ceboruco	52168	15	15054	5
3425	Solidaridad De Los Electricistas	52168	15	15054	4
3426	Villas Alteza	52168	15	15054	10
3427	Valle De San Javier	52168	15	15054	5
3428	Juan Fernandez Albarran	52169	15	15054	10
3429	Las Glorias	52169	15	15054	5
3430	Los Nogales	52169	15	15054	5
3431	Purisima	52169	15	15054	4
3432	Real De San Javier	52169	15	15054	10
3433	Xinantecatl	52169	15	15054	10
3434	El Nogal	52170	15	15054	5
3435	Puerta Del Sol	52170	15	15054	5
3436	El Carmen	52170	15	15054	5
3437	Real De San Jeronimo	52170	15	15054	10
3438	San Jose	52170	15	15054	5
3439	San Jeronimo	52170	15	15054	5
3440	San Jeronimo Chicahualco	52170	15	15054	14
3441	Rinconada San Jeronimo	52170	15	15054	5
3442	Quintas De San Jeronimo	52170	15	15054	5
3443	Los Arboles I	52170	15	15054	5
3444	Los Arboles Ii	52170	15	15054	5
3445	Amarena Residencial	52172	15	15054	5
3446	Residencial Aria	52172	15	15054	5
3447	El Baldaquin Residencial	52172	15	15054	5
3448	Quinta Las Azaleas	52172	15	15054	5
3449	San Miguel Regla	52172	15	15054	5
3450	Bellavista	52172	15	15054	5
3451	Ibiza Residencial	52172	15	15054	5
3452	Los Almendros	52172	15	15054	5
3453	Portofino Royal Country Club	52172	15	15054	10
3454	Rancho El Silencio	52172	15	15054	5
3455	Lomas De La Asuncion	52172	15	15054	5
3456	Residencial Bosques De Ciruelos	52172	15	15054	5
3457	Bosques De La Asuncion	52172	15	15054	5
3458	Casa Real	52172	15	15054	5
3459	Villas Kent Seccion Sauces	52172	15	15054	5
3460	Residencial La Joya Diamante	52172	15	15054	5
3461	Alsacia	52172	15	15054	10
3462	Aquitania	52172	15	15054	5
3463	Residencial San Salvador	52172	15	15054	5
3464	Explanada Del Parque	52172	15	15054	10
3465	Villas Kent Seccion Guadalupe	52172	15	15054	5
3466	Issemym La Providencia	52172	15	15054	5
3467	Real De Azaleas Ii	52172	15	15054	5
3468	Real De Azaleas I	52172	15	15054	5
3469	Lorena	52172	15	15054	10
3470	Los Sauces	52172	15	15054	5
3471	Paseo Normandia	52172	15	15054	5
3472	La Asuncion	52172	15	15054	10
3473	El Pueblito	52172	15	15054	5
3474	Rancho San Lucas	52172	15	15054	10
3475	Rinconada San Luis	52172	15	15054	5
3476	San Salvador Tizatlalli	52172	15	15054	14
3477	Sur De La Hacienda	52172	15	15054	5
3478	Esperanza Lopez Mateos	52172	15	15054	17
3479	Villas Kent Seccion El Nevado	52172	15	15054	5
3480	Villas Santa Teresa	52172	15	15054	5
3481	Villas Tizatlalli	52172	15	15054	5
3482	Agricola Francisco I. Madero	52172	15	15054	4
3483	Bellavista	52172	15	15054	4
3484	Santa Cecilia	52172	15	15054	5
3485	Estrella	52172	15	15054	5
3486	Galapagos	52172	15	15054	5
3487	Real De Azaleas Iii	52172	15	15054	10
3488	San Antonio Regla	52172	15	15054	5
3489	Santa Maria Regla	52172	15	15054	5
3490	Habitat Metepec	52172	15	15054	5
3491	Arbol De La Vida	52172	15	15054	4
3492	Paseo Santa Elena	52172	15	15054	5
3493	Santa Rita	52172	15	15054	5
3494	Villas Los Arrayanes	52172	15	15054	5
3495	San Miguel	52172	15	15054	5
3496	El Pirul	52172	15	15054	5
3497	La Capilla	52172	15	15054	5
3498	Los Cisnes	52172	15	15054	5
3499	Real De Azaleas	52172	15	15054	5
3500	Mision Viejo	52172	15	15054	10
3501	Palma Real	52172	15	15054	10
3502	La Concordia	52172	15	15054	5
3503	Altavista	52172	15	15054	10
3504	Haciendas De Guadalupe	52172	15	15054	10
3505	Casa Blanca	52175	15	15054	4
3506	Los Arcos	52175	15	15054	5
3507	La Noria	52175	15	15054	10
3508	Renacimiento	52175	15	15054	5
3509	Villas Casa Blanca	52175	15	15054	5
3510	Arboledas I	52176	15	15054	5
3511	Izcalli Cuauhtemoc I	52176	15	15054	10
3512	Izcalli Cuauhtemoc Ii	52176	15	15054	10
3513	Izcalli Cuauhtemoc Iii	52176	15	15054	10
3514	Izcalli Cuauhtemoc Iv	52176	15	15054	10
3515	Izcalli Cuauhtemoc V	52176	15	15054	10
3516	Izcalli Cuauhtemoc Vi	52176	15	15054	10
3517	Las Marinas	52176	15	15054	10
3518	La Campesina	52176	15	15054	4
3519	Rancho San Francisco	52176	15	15054	10
3520	Residencial La Providencia	52177	15	15054	10
3521	Las Barcenas Residencial	52177	15	15054	5
3522	Campestre Del Valle	52177	15	15054	5
3523	Residencial Citlalli	52177	15	15054	5
3524	La Hortaliza	52177	15	15054	17
3525	La Providencia	52177	15	15054	4
3526	Lazaro Cardenas	52177	15	15054	17
3527	Rancho La Providencia	52177	15	15054	10
3528	Residencial La Gavia	52177	15	15054	10
3529	El Alcazar	52177	15	15054	5
3530	Villas Country	52177	15	15054	5
3531	Rinconada Mexicana	52177	15	15054	5
3532	Campestre Del Virrey	52178	15	15054	10
3533	Las Viandas	52178	15	15054	10
3534	Villas Campestre De Metepec	52178	15	15054	5
3535	Arboledas Ii	52179	15	15054	5
3536	Los Pilares	52179	15	15054	10
3537	Pilares	52179	15	15054	4
3538	Tollocan Ii	52179	15	15054	17
3539	Arcos I Y Ii	52179	15	15054	5
3540	Diamante	52179	15	15054	5
3541	El Ensueno	52179	15	15054	5
3542	San Mateo Mexicaltzingo Centro	52180	15	15055	14
3543	San Jose	52182	15	15055	4
3544	Tecuanapa	52182	15	15055	4
3545	Azcapotzalco	52183	15	15055	4
3546	El Calvario Tepanuaya	52183	15	15055	4
3547	La Estacion	52185	15	15055	4
3548	Mazachulco	52185	15	15055	4
3549	San Isidro	52189	15	15055	4
3550	Calimaya De Diaz Gonzalez	52200	15	15018	14
3551	San Pedro - San Pablo	52200	15	15018	2
3552	San Juan	52200	15	15018	2
3553	San Martin	52200	15	15018	2
3554	Los Angeles	52203	15	15018	2
3555	Santa Cecilia	52203	15	15018	2
3556	El Rosario	52203	15	15018	2
3557	Cruz De La Mision	52203	15	15018	2
3558	Cruz Verde	52204	15	15018	2
3559	Cruz Blanca	52204	15	15018	2
3560	Guadalupe	52204	15	15018	2
3561	Las Torres	52204	15	15018	4
3562	Sauces	52205	15	15018	4
3563	El Calvario	52205	15	15018	2
3564	Zaragoza De Guadalupe	52210	15	15018	14
3565	La Loma	52210	15	15018	4
3566	Francisco Villa	52210	15	15018	4
3567	San Diego La Huerta	52213	15	15018	14
3568	Las Jarillas	52215	15	15018	4
3569	San Andres Ocotlan	52220	15	15018	14
3570	San Bartolito Tlaltelolco	52223	15	15018	14
3571	La Concepcion Coatipac (La Conchita)	52224	15	15018	14
3572	Santa Cruz Tecuantitlan	52224	15	15018	4
3573	Valle Del Nevado	52224	15	15018	10
3574	Arboledas (San Andres)	52225	15	15018	4
3575	Bosque De Las Fuentes Residencial	52226	15	15018	10
3576	Residencial Valle De Las Fuentes	52226	15	15018	10
3577	Villas De San Fernando	52226	15	15018	10
3578	Residencial Rancho El Meson	52226	15	15018	10
3579	Vistahermosa (Rancho Los Jardines)	52226	15	15018	15
3580	Lomas Virreyes	52227	15	15018	10
3581	Villas Del Campo	52227	15	15018	10
3582	Hacienda De Las Fuentes	52227	15	15018	10
3583	Santa Maria Nativitas	52230	15	15018	14
3584	La Aurora Ii	52230	15	15018	10
3585	Residencial Santa Maria	52230	15	15018	10
3586	El Arenal	52230	15	15018	4
3587	San Lorenzo Cuauhtenco	52233	15	15018	14
3588	La Guadalupana	52233	15	15018	2
3589	San Cristobal	52233	15	15018	15
3590	San Marcos De La Cruz	52234	15	15018	14
3591	El Tarimoro	52236	15	15018	4
3592	Chapultepec	52240	15	15027	14
3593	El Calvario	52240	15	15027	4
3594	Las Americas	52243	15	15027	4
3595	Del Campesino	52243	15	15027	4
3596	Ejido De Chapultepec (Paraje Las Viejitas)	52244	15	15027	4
3597	Santa Teresa	52244	15	15027	17
3598	La Presa (Ejido De Chapultepec)	52250	15	15027	4
3599	San Isidro	52250	15	15027	4
3600	Los Ciruelos (Rancho El Iris)	52254	15	15027	15
3601	Vista Hermosa (Rancho El Huevito)	52254	15	15027	15
3602	Villas Del Sauce	52280	15	15073	10
3603	Parque Agroindustrial San Antonio La Isla	52280	15	15073	20
3604	San Antonio La Isla	52280	15	15073	14
3605	San Lucas Tepemajalco	52280	15	15073	14
3606	Cuauhtemoc	52280	15	15073	4
3607	Ex Rancho San Dimas	52282	15	15073	10
3608	San Antonio	52286	15	15073	15
3609	San Agustin	52290	15	15073	15
3610	Tenango De Arista Centro	52300	15	15090	4
3611	San Isidro	52300	15	15090	4
3612	Buenos Aires	52300	15	15090	4
3613	Tenango De Arista	52300	15	15090	4
3614	Las Crucecitas	52300	15	15090	4
3615	Leon Guzman	52303	15	15090	4
3616	De Valle	52303	15	15090	4
3617	Parque Industrial	52303	15	15090	4
3618	Ojo De Agua	52303	15	15090	4
3619	Santa Martha	52303	15	15090	4
3620	Teotenango	52303	15	15090	2
3621	El Carrizal	52303	15	15090	2
3622	Santo Nino De Atocha	52303	15	15090	2
3623	Las Atoleras	52303	15	15090	2
3624	Magisterial	52303	15	15090	10
3625	Real De Tetela	52303	15	15090	10
3626	La Soya	52303	15	15090	4
3627	Guadalupe	52303	15	15090	4
3628	Del Bosque	52303	15	15090	10
3629	Narciso Bassols	52303	15	15090	4
3630	Campesina	52304	15	15090	4
3631	La Estacion	52304	15	15090	2
3632	San Jose	52304	15	15090	4
3633	La Tabla	52304	15	15090	10
3634	San Martin	52305	15	15090	4
3635	Magisterial	52305	15	15090	4
3636	La Joya	52305	15	15090	4
3637	El Festival	52305	15	15090	4
3638	Cruz Verde	52305	15	15090	4
3639	La Aurora	52305	15	15090	10
3640	Los Cedros	52305	15	15090	2
3641	Tecamicalli	52305	15	15090	10
3642	Gomez Tagle	52305	15	15090	15
3643	El Coloso	52307	15	15090	4
3644	Monte Calvario	52307	15	15090	4
3645	San Francisco Tetetla	52310	15	15090	15
3646	Santiaguito Cuaxustenco	52315	15	15090	14
3647	El Paraiso	52315	15	15090	10
3648	El Cerrito (Los Charcos)	52316	15	15090	15
3649	Jose Herrera (La Deportiva)	52316	15	15090	15
3650	Loma San Joaquin	52316	15	15090	15
3651	La Providencia	52316	15	15090	15
3652	Santa Maria Jajalpa	52320	15	15090	14
3653	La Hacienda De Cuautenango	52320	15	15090	15
3654	San Pedro Zictepec	52330	15	15090	14
3655	Lazaro Cardenas	52330	15	15090	2
3656	Cruz Blanca	52330	15	15090	4
3657	San Francisco Tepexoxuca	52333	15	15090	2
3658	Los Lavaderos	52333	15	15090	2
3659	La Herradura	52334	15	15090	4
3660	La Haciendita	52336	15	15090	4
3661	La Isleta	52337	15	15090	4
3662	San Francisco Putla	52340	15	15090	14
3663	El Porvenir	52340	15	15090	2
3664	San Isidro	52343	15	15090	4
3665	San Miguel Balderas	52345	15	15090	14
3666	Santa Cruz Pueblo Nuevo	52346	15	15090	15
3667	Loma Rancho Juan Mendez	52346	15	15090	15
3668	San Juan Tepehuizco	52347	15	15090	4
3669	San Bartolome Atlatlahuca	52350	15	15090	14
3670	La Loma (Las Ruinas)	52350	15	15090	4
3671	Los Cedros	52350	15	15090	2
3672	El Guarda	52353	15	15090	15
3673	Acatzingo	52353	15	15090	4
3674	La Cooperativa	52353	15	15090	4
3675	Las Minas	52354	15	15090	4
3676	San Pedro Tlanixco	52355	15	15090	14
3677	San Jose (Barranca Mocha)	52355	15	15090	4
3678	El Zarzal	52355	15	15090	4
3679	La Azteca	52356	15	15090	4
3680	San Roman	52356	15	15090	4
3681	Santa Cecilia	52357	15	15090	4
3682	Santa Maria Rayon Centro	52360	15	15072	14
3683	Ignacio Lopez Rayon	52362	15	15072	4
3684	La Piramide	52362	15	15072	4
3685	Los Cerritos	52362	15	15072	15
3686	Guadalupe	52363	15	15072	4
3687	De La Cruz	52363	15	15072	4
3688	Ninos Heroes	52363	15	15072	4
3689	San Isidro	52363	15	15072	4
3690	Santa Isabel	52364	15	15072	4
3691	Sanabria	52364	15	15072	15
3692	San Juan La Isla	52365	15	15072	14
3693	Casa Blanca	52366	15	15072	15
3694	La Asuncion	52366	15	15072	4
3695	San Jose	52366	15	15072	4
3696	La Joya	52366	15	15072	4
3697	Ex-Hacienda Santiaguito	52367	15	15072	4
3698	La Campana	52370	15	15049	4
3699	Joquicingo	52370	15	15049	14
3700	Cuarto Barrio	52370	15	15049	2
3701	Tercer Barrio	52370	15	15049	2
3702	Segundo Barrio	52370	15	15049	2
3703	Maxtleca De Galeana	52374	15	15049	14
3704	El Ojo De Agua	52376	15	15049	15
3705	San Miguel De Ocampo	52380	15	15049	14
3706	Las Parcelas	52387	15	15049	4
3707	San Pedro, Cerro Las Rosas [La Prepa]	52387	15	15049	14
3708	Techuchulco De Allende	52387	15	15049	14
3709	El Guarda De Guerrero (San Jose El Guarda)	52390	15	15049	14
3710	San Vicente	52400	15	15088	2
3711	Nueva San Pedrito	52400	15	15088	4
3712	Santa Teresa	52400	15	15088	2
3713	La Campana	52400	15	15088	2
3714	Tenancingo De Degollado Centro	52400	15	15088	4
3715	Issemym	52400	15	15088	4
3716	San Pedrito	52400	15	15088	4
3717	La Barranca	52400	15	15088	4
3718	Los Shiperes	52403	15	15088	4
3719	San Isidro	52403	15	15088	14
3720	El Chiflon	52403	15	15088	4
3721	De Teotla	52410	15	15088	2
3722	Del Calvario	52410	15	15088	4
3723	Capilla De Guadalupe	52410	15	15088	2
3724	El Carrizal	52410	15	15088	2
3725	Atotonilco	52410	15	15088	14
3726	Tierra Blanca	52410	15	15088	14
3727	San Diego	52410	15	15088	14
3728	Morelos	52410	15	15088	4
3729	Capilla De Los Remedios	52410	15	15088	4
3730	San Antonio Agua Bendita	52413	15	15088	14
3731	Santa Ana Ixtlahuatzingo (Santa Ana)	52414	15	15088	14
3732	La Compuerta	52415	15	15088	14
3733	La Ocotalera	52415	15	15088	14
3734	Rinconada De Santa Teresa	52415	15	15088	4
3735	San Martin Coapaxtongo	52416	15	15088	14
3736	Francisco Zarco	52416	15	15088	14
3737	Plan De San Martin	52416	15	15088	14
3738	Los Morales	52416	15	15088	14
3739	La Mesita	52416	15	15088	4
3740	Chalchihuapan	52420	15	15088	14
3741	San Juan Tetitlan	52420	15	15088	14
3742	Gualupita	52420	15	15088	4
3743	San Ramon	52420	15	15088	14
3744	San Mateo	52420	15	15088	4
3745	14 De Marzo	52420	15	15088	4
3746	San Juan Xochiaca	52423	15	15088	14
8185	Del Rosario	56904	15	15009	2
3747	San Gabriel Zepayautla	52423	15	15088	14
3748	San Simonito	52424	15	15088	14
3749	San Miguel Tecomatlan	52425	15	15088	14
3750	San Pedro Ejido Tecomatlan	52425	15	15088	14
3751	Tepoxtepec	52426	15	15088	14
3752	Guadalupe Victoria	52427	15	15088	4
3753	Santa Cruz Xochiaca	52427	15	15088	14
3754	Ixpuichiapan	52430	15	15088	7
3755	San Jose El Cuartel	52430	15	15088	4
3756	Plan De Guadalupe	52433	15	15088	15
3757	San Jose Teneria (Teneria)	52433	15	15088	14
3758	Cruz Vidriada	52433	15	15088	14
3759	Ejido De Teneria (El Llano)	52433	15	15088	4
3760	Emiliano Zapata Ejido De Tenancingo	52433	15	15088	4
3761	Valle De Guadalupe	52433	15	15088	4
3762	San Jose Chalmita	52434	15	15088	14
3763	Acatzingo (Acatzingo De La Piedra)	52435	15	15088	14
3764	Ixpuichiapan	52435	15	15088	14
3765	Tepalcatepec	52435	15	15088	14
3766	Tepetzingo	52435	15	15088	14
3767	Quetzalapa	52435	15	15088	14
3768	Terrenate	52435	15	15088	14
3769	Santa Teresita Acatzingo	52435	15	15088	14
3770	La Lagunilla	52435	15	15088	14
3771	Ejercito Del Trabajo	52435	15	15088	4
3772	Emiliano Zapata Ejido Tepetzingo	52435	15	15088	4
3773	San Francisco Tepetzingo	52435	15	15088	4
3774	Vimate	52436	15	15088	10
3775	El Salitre	52436	15	15088	14
3776	La Trinidad	52436	15	15088	4
3777	Pueblo Nuevo	52436	15	15088	14
3778	La Cienega	52436	15	15088	4
3779	Las Casuarinas	52436	15	15088	4
3780	El Carmen (El Desierto Del Carmen)	52437	15	15088	14
3781	San Nicolas	52437	15	15088	14
3782	Convento Del Santo Desierto Del Carmen	52437	15	15088	14
3783	Lazaro Cardenas Ixpuchiapan	52437	15	15088	4
3784	La Loma	52437	15	15088	14
3785	La Soledad	52440	15	15052	2
3786	San Guillermo	52440	15	15052	2
3787	San Martin	52440	15	15052	2
3788	San Pedro	52440	15	15052	2
3789	Santa Maria	52440	15	15052	2
3790	Malinalco	52440	15	15052	14
3791	Campos De San Martin	52440	15	15052	15
3792	San Juan	52440	15	15052	4
3793	Santa Monica	52440	15	15052	2
3794	San Nicolas	52443	15	15052	14
3795	Jesus Maria	52443	15	15052	15
3796	San Sebastian	52443	15	15052	15
3797	San Simon El Alto	52444	15	15052	14
3798	Chalma	52460	15	15052	14
3799	Tepopula	52460	15	15052	15
3800	Pachuquilla	52463	15	15052	14
3801	Palmar De Guadalupe	52463	15	15052	14
3802	El Zapote	52463	15	15052	15
3803	La Ladrillera	52464	15	15052	14
3804	Puente Caporal (La Guancha)	52464	15	15052	15
3805	El Puentecito	52464	15	15052	14
3806	La Loma	52464	15	15052	15
3807	Jalmolonga (La Hacienda)	52465	15	15052	14
3808	Amate Amarillo	52465	15	15052	14
3809	La Huerta	52465	15	15052	4
3810	Loma Del Coporo	52465	15	15052	15
3811	Monte Grande	52466	15	15052	14
3812	La Joya Redonda	52466	15	15052	15
3813	Planta Alameda	52467	15	15052	14
3814	Los Tepehuajes (Los Tepeguajes)	52467	15	15052	15
3815	Palo Dulce	52467	15	15052	15
3816	Noxtepec De Zaragoza (El Aguacate)	52470	15	15052	15
3817	Santa Maria Xoquiac	52470	15	15052	14
3818	San Pedro Chichicasco (San Pedro)	52473	15	15052	15
3819	El Platanar	52473	15	15052	14
3820	Chichicasco El Viejo	52473	15	15052	15
3821	Juarez	52476	15	15052	4
3822	Aldama	52477	15	15052	4
3823	Hidalgo	52477	15	15052	4
3824	San Andres Nicolas Bravo	52477	15	15052	14
3825	La Angostura	52477	15	15052	15
3826	Emiliano Zapata	52477	15	15052	15
3827	El Cerrito (El Calvario)	52480	15	15063	15
3828	Ocuilan De Arteaga	52480	15	15063	14
3829	El Puente	52480	15	15063	15
3830	Santa Maria (Tlacutapa)	52480	15	15063	15
3831	San Sebastian	52480	15	15063	14
3832	La Canada	52483	15	15063	14
3833	Chalmita	52483	15	15063	14
3834	El Ahuehuete	52484	15	15063	14
3835	La Cienega	52484	15	15063	14
3836	Santa Cruz Tezontepec (Totoltepec)	52484	15	15063	14
3837	Santa Monica	52484	15	15063	14
3838	El Picacho (San Antonio El Picacho)	52484	15	15063	15
3839	Reforma Agraria (El Pedregal)	52484	15	15063	15
3840	La Haciendita	52484	15	15063	15
3841	Amola (San Isidro Amola)	52484	15	15063	15
3842	Tlecuilco	52484	15	15063	15
3843	La Esperanza (El Arenal)	52485	15	15063	14
3844	Doctor Gustavo Baz	52486	15	15063	4
3845	Cinco Caminos	52486	15	15063	15
3846	Coyoltepec	52487	15	15063	15
3847	La Lagunita	52490	15	15063	14
3848	Los Manantiales (El Rio Chiquito)	52490	15	15063	15
3849	Plaza Nueva	52490	15	15063	15
3850	Ahuatenco	52493	15	15063	15
3851	Ajuchitlan	52493	15	15063	15
3852	Mexicapa	52493	15	15063	15
3853	Tlatempa	52493	15	15063	15
3854	Pastoria (La Pastora)	52494	15	15063	14
3855	Santa Ana	52494	15	15063	15
3856	Tepetzingo (Tepezingo)	52494	15	15063	15
3857	Las Trojes	52494	15	15063	15
3858	San Juan Atzingo	52495	15	15063	14
3859	Santa Lucia	52495	15	15063	14
3860	Santa Martha	52495	15	15063	14
8186	Sector Atenco	56904	15	15009	2
3861	Lomas De Teocaltzingo (Loma De Tecalzingo)	52495	15	15063	15
3862	Santa Maria Nativitas	52495	15	15063	15
3863	San Jose El Totoc	52496	15	15063	15
3864	El Capulin	52496	15	15063	15
3865	Pueblo Nuevo	52497	15	15063	15
3866	San Isidro	52497	15	15063	15
3867	Libertad	52500	15	15012	4
3868	El Palomar	52500	15	15012	4
3869	Santa Cruz Atizapan	52500	15	15012	14
3870	El Tepiolol	52500	15	15012	4
3871	Magisterial	52503	15	15012	4
3872	Llano Grande	52504	15	15012	4
3873	Tepozoco	52504	15	15012	4
3874	La Remolacha	52506	15	15012	4
3875	Almoloya Del Rio	52540	15	15006	14
3876	Loma Linda	52540	15	15006	4
3877	Campesina-Emiliano Zapata	52540	15	15006	4
3878	La Puerta	52542	15	15006	4
3879	La Florida (El Jaguey)	52543	15	15006	4
3880	Las Maravillas	52570	15	15098	4
3881	Mexicapan	52570	15	15098	2
3882	San Mateo Texcalyacac	52570	15	15098	14
3883	La Joya Maravillas	52570	15	15098	4
3884	El Capulin	52600	15	15101	10
3885	Santiago Tianguistenco De Galeana	52600	15	15101	14
3886	Guadalupe Rhon De Hank	52600	15	15101	4
3887	Izcalli	52600	15	15101	17
3888	Parque Industrial Santiago Tianguistenco	52600	15	15101	20
3889	Cipreses	52600	15	15101	10
3890	Jardines De Santiago	52600	15	15101	10
3891	La Mora	52600	15	15101	10
3892	San Cayetano	52600	15	15101	4
3893	20 De Noviembre	52600	15	15101	6
3894	Guadalupe Yancuictlalpan (Gualupita)	52603	15	15101	14
3895	Las Granjas	52603	15	15101	4
3896	San Isidro	52604	15	15101	15
3897	La Palma	52607	15	15101	4
3898	San Jose Mezapa Seccion I	52613	15	15101	14
3899	San Jose Mezapa Seccion Ii	52613	15	15101	14
3900	San Lorenzo Huehuetitlan	52614	15	15101	14
3901	San Pedro Tlaltizapan	52640	15	15101	14
3902	San Miguel (368)	52640	15	15101	4
3903	El Buen Suceso	52644	15	15101	15
3904	Ex-Hacienda De Atenco	52645	15	15101	15
3905	San Isidro	52645	15	15101	4
3906	El Tejocote	52645	15	15101	15
3907	Las Chinampas	52646	15	15101	15
3908	Santiago Tilapa	52650	15	15101	14
3909	Coamilpa De Juarez	52653	15	15101	14
3910	El Mirasol	52654	15	15101	14
3911	La Magdalena De Los Reyes	52656	15	15101	14
3912	Santa Cruz De Bravo	52656	15	15101	14
3913	El Apilulco	52656	15	15101	4
3914	Villa De San Nicolas Coatepec De Las Bateas	52660	15	15101	14
3915	Tierra Colorada	52664	15	15101	4
3916	Chiquixpac Seccion Ii	52664	15	15101	15
3917	Chiquixpac Seccion I	52664	15	15101	15
3918	Pueblo Nuevo	52664	15	15101	4
3919	Techmaninalli	52664	15	15101	15
3920	Tzitzicazapa	52664	15	15101	4
3921	San Bartolo Del Progreso (San Bartolo)	52665	15	15101	14
3922	La Lagunilla	52665	15	15101	15
3923	Tlacuitlapa	52665	15	15101	14
3924	Campesina	52665	15	15101	4
3925	Meztitla	52665	15	15101	4
3926	Texoconalco	52665	15	15101	4
3927	Mumana-Atl	52665	15	15101	15
3928	Tlacomulco	52666	15	15101	14
3929	Antlantlacpac	52666	15	15101	15
3930	Ocotenco	52667	15	15101	14
3931	Ahuatenco	52667	15	15101	14
3932	Tlaminca	52667	15	15101	14
3933	Xalatlaco	52680	15	15043	14
3934	San Agustin	52680	15	15043	2
3935	San Bartolo	52680	15	15043	2
3936	San Francisco	52680	15	15043	2
3937	San Juan	52680	15	15043	2
3938	Techichili	52680	15	15043	2
3939	San Bartolito	52683	15	15043	4
3940	Coxto	52683	15	15043	15
3941	Mezapa La Fabrica	52683	15	15043	4
3942	Morelos	52684	15	15043	14
3943	Tejocotes	52684	15	15043	14
3944	Santa Fe Mezapa	52685	15	15043	14
3945	Aguila (La Mesa)	52686	15	15043	14
3946	Coexapa	52686	15	15043	14
3947	El Yete	52686	15	15043	15
3948	San Juan Tomasquillo	52688	15	15043	14
3949	Cruz Larga	52688	15	15043	14
3950	Potrero	52689	15	15043	14
3951	Escalerillas (Barrio San Francisco)	52689	15	15043	15
3952	El Capulin	52690	15	15043	14
3953	Jaras Verdes	52690	15	15043	15
3954	Las Cocinas	52690	15	15043	15
3955	Capulhuac De Mirafuentes Centro	52700	15	15019	4
3956	San Juan Bautista	52700	15	15019	4
3957	San Miguel Almaya	52710	15	15019	14
3958	San Nicolas Tlazala	52710	15	15019	14
3959	Lomas De San Juan	52710	15	15019	14
3960	Agua Blanca	52710	15	15019	14
3961	La Cuchillla	52710	15	15019	7
3962	Valle De Los Sauces	52710	15	15019	10
3963	Guadalupe Victoria	52713	15	15019	14
3964	La Lagunilla	52714	15	15019	4
3965	Capetillo	52714	15	15019	15
3966	San Isidro	52720	15	15019	2
3967	La Poza	52723	15	15019	4
3968	Hueyutitla	52723	15	15019	15
3969	San Miguelito	52730	15	15019	2
3970	Molino De San Cayetano	52730	15	15019	4
3971	Santa Maria Coaxusco	52733	15	15019	2
3972	La Cruz	52733	15	15019	4
3973	Centro Ocoyoacac	52740	15	15062	4
3974	Santa Maria	52740	15	15062	2
3975	San Miguel	52740	15	15062	2
3976	Coapanoaya	52740	15	15062	2
3977	El Bellotal	52740	15	15062	4
3978	Ejido La Campana	52740	15	15062	4
3979	Bosque De Los Encinos	52743	15	15062	10
3980	Hacienda San Martin	52743	15	15062	10
3981	Ejidal Emiliano Zapata	52743	15	15062	4
3982	Juarez (Los Chirinos)	52743	15	15062	4
3983	La Marquesa	52743	15	15062	15
3984	Rio Hondito	52743	15	15062	4
3985	Ortiz Rubio (Jajalpa)	52743	15	15062	4
3986	Ex-Hacienda Jajalpa	52743	15	15062	10
3987	San Miguel (Posito Del Olvido)	52743	15	15062	2
3988	Canada Honda	52743	15	15062	15
3989	El Penon	52743	15	15062	15
3990	El Portezuelo	52743	15	15062	15
3991	El Zarco (Las Truchas)	52743	15	15062	15
3992	La Conchita	52743	15	15062	15
3993	Loma Bonita	52750	15	15062	2
3994	Texcalpa (Ex-Hacienda Texcalpa)	52750	15	15062	15
3995	San Jeronimo Acazulco	52753	15	15062	14
3996	Loma De Los Esquiveles	52753	15	15062	4
3997	Joquicingo	52753	15	15062	15
3998	La Lomita	52753	15	15062	15
3999	Valle Del Silencio [Parque Recreativo]	52753	15	15062	15
4000	San Pedro Atlapulco	52754	15	15062	14
4001	Cruz De La Mision	52754	15	15062	15
4002	San Isidro Tehualtepec	52754	15	15062	15
4003	San Pedro	52754	15	15062	15
4004	Benevento	52755	15	15062	10
4005	Santiaguito	52755	15	15062	2
4006	Tepexoyuca	52755	15	15062	2
4007	El Pedregal De Guadalupe Hidalgo	52756	15	15062	14
4008	El Pirame	52756	15	15062	4
4009	Guadalupe Victoria	52756	15	15062	4
4010	Puerta Del Carmen	52756	15	15062	10
4011	San Antonio El Llanito	52757	15	15062	20
4012	San Antonio El Llanito	52757	15	15062	14
4013	San Pedro Cholula	52757	15	15062	14
4014	Estacion Maclovio Herrera	52757	15	15062	20
4015	El Llano Del Compromiso	52757	15	15062	4
4016	El Cerrito	52760	15	15037	15
4017	Huixquilucan De Degollado Centro	52760	15	15037	4
4018	San Ramon	52760	15	15037	2
4019	San Martin	52760	15	15037	2
4020	San Melchor	52760	15	15037	2
4021	San Juan Bautista	52760	15	15037	2
4022	El Plan	52760	15	15037	15
4023	San Miguel	52760	15	15037	2
4024	El Retiro	52760	15	15037	15
4025	Vista Horizonte	52763	15	15037	10
4026	Hacienda De Las Palmas	52763	15	15037	10
4027	Villa Florence	52763	15	15037	10
4028	Jesus Del Monte	52764	15	15037	4
4029	La Retama	52764	15	15037	4
4030	Esfuerzo Obrero	52765	15	15037	4
4031	Industria Militar Y Cove	52765	15	15037	4
4032	San Fernando	52765	15	15037	4
4033	San Fernando	52765	15	15037	10
4034	San Jacinto	52766	15	15037	15
4035	Santiago Yancuitlalpan	52766	15	15037	14
4036	Zacamulpa	52766	15	15037	14
4037	El Mirasol	52766	15	15037	15
4038	Ignacio Allende	52767	15	15037	14
4039	El Palacio	52767	15	15037	14
4040	El Xiguiro	52767	15	15037	2
4041	San Juan Yautepec	52768	15	15037	14
4042	La Canada	52769	15	15037	15
4043	La Cima	52769	15	15037	4
4044	Agua De Santo	52769	15	15037	15
4045	Paseos Del Bosque	52770	15	15037	5
4046	Las Canteras	52770	15	15037	4
4047	Magdalena Chichicaspa	52773	15	15037	14
4048	Del Rio	52773	15	15037	2
4049	La Manzana (La Rinconada)	52773	15	15037	2
4050	Magdalena Chichicaspa (Las Campanitas)	52773	15	15037	7
4051	El Escobal	52773	15	15037	2
4052	El Manzano	52773	15	15037	2
4053	La Capilla	52773	15	15037	15
4054	El Pedregal	52774	15	15037	4
4055	Bosque Real	52774	15	15037	10
4056	Arenal	52774	15	15037	4
4057	Constituyentes De 1917	52775	15	15037	4
4058	Tierra Y Libertad	52775	15	15037	4
4059	Loma Del Carmen	52776	15	15037	4
4060	La Unidad	52776	15	15037	4
4061	Federal Burocratica	52777	15	15037	4
4062	El Bosque	52777	15	15037	4
4063	Paradice	52777	15	15037	17
4064	Palo Solo	52778	15	15037	4
4065	Ampliacion Palo Solo	52778	15	15037	4
4066	Conjunto Urbano Green House	52779	15	15037	10
4067	Monton Cuarteles	52779	15	15037	4
4068	Pirules	52779	15	15037	4
4069	Lomas Country Club	52779	15	15037	10
4070	Bosques De Las Lomas	52780	15	15037	4
4071	Lomas De Tecamachalco Seccion Bosques I Y Ii	52780	15	15037	10
4072	Lomas De Tecamachalco Seccion Cumbres	52780	15	15037	4
4073	Rinconada De La Herradura	52783	15	15037	10
4074	Bosques De La Herradura	52783	15	15037	10
4075	La Herradura	52784	15	15037	10
4076	La Herradura Seccion Iii	52784	15	15037	10
4077	La Herradura Seccion Ii	52784	15	15037	10
4078	La Herradura Seccion I	52784	15	15037	10
4079	Jardines De La Herradura	52785	15	15037	4
4080	Balcones De La Herradura	52785	15	15037	10
4081	Galardon	52785	15	15037	6
4082	Lomas De La Herradura	52785	15	15037	10
4083	Lomas Anahuac	52786	15	15037	10
4084	Magnocentro	52786	15	15037	10
4085	Parques De La Herradura	52786	15	15037	10
4086	Bosques De Las Palmas	52787	15	15037	10
4087	Paseo De Las Palmas	52787	15	15037	10
4088	Villa De Las Lomas	52787	15	15037	4
4089	Valle De Las Palmas	52787	15	15037	10
4090	Interlomas	52787	15	15037	4
4091	Palmas Altas Residencial	52787	15	15037	5
4092	Frondoso Torres	52788	15	15037	5
4093	Lomas De Las Palmas	52788	15	15037	10
4094	Lomas Del Olivo	52788	15	15037	10
4095	Privada Del Bosque	52788	15	15037	10
4096	El Olivo	52789	15	15037	4
4097	Lomas Del Sol	52789	15	15037	10
4098	San Francisco Dos Rios	52790	15	15037	14
4099	La Pera	52790	15	15037	4
4100	San Bartolome Coatepec	52793	15	15037	14
4101	Paraje El Mirador	52793	15	15037	4
4102	Paraje Trejo (El Chaparral)	52793	15	15037	4
4103	El Obraje	52793	15	15037	4
4104	La Cumbre	52794	15	15037	15
4105	La Glorieta	52794	15	15037	15
4106	El Hielo	52794	15	15037	4
4107	El Guarda (Puerto El Guarda)	52794	15	15037	15
4108	Santa Cruz Ayotuxco	52795	15	15037	14
4109	Canales	52795	15	15037	2
4110	San Cristobal Texcalucan	52796	15	15037	14
4111	Huiloteapan (San Jose Huiloteapan)	52797	15	15037	15
4112	Cerro De San Francisco	52798	15	15037	4
4113	San Francisco Ayotuzco	52798	15	15037	14
4114	Agua Bendita	52799	15	15037	15
4115	Agua Blanca	52799	15	15037	15
4116	El Laurel	52799	15	15037	15
4117	Llano Grande (San Miguel Llano Grande)	52799	15	15037	15
4118	Piedra Grande	52799	15	15037	15
4119	Ciudad Adolfo Lopez Mateos	52900	15	15013	4
4120	Adolfo Lopez Mateos	52910	15	15013	4
4121	Hogares De Atizapan	52910	15	15013	10
4122	Primero De Septiembre	52910	15	15013	4
4123	Los Alamos	52910	15	15013	4
4124	Ex Hacienda Del Pedregal	52910	15	15013	10
4125	Adolfo Lopez Mateos Ampliacion I	52910	15	15013	4
4126	Real Del Pedregal	52910	15	15013	10
4127	Residencial San Mateo	52910	15	15013	10
4128	Adolfo Lopez Mateos Ampliacion Ii	52910	15	15013	4
4129	El Capulin	52915	15	15013	4
4130	Mexico 86	52915	15	15013	4
4131	Villa De Las Torres	52915	15	15013	4
4132	La Nueva Era	52915	15	15013	4
4133	Atizapan 2000	52915	15	15013	4
4134	Jose Maria Morelos Y Pavon	52915	15	15013	4
4135	El Mirador	52915	15	15013	4
4136	Loma De Maria Luisa	52916	15	15013	4
4137	Los Olivos	52916	15	15013	4
4138	El Tunel (Seccion)	52916	15	15013	4
4139	Hacienda Del Pedregal	52918	15	15013	10
4140	Emiliano Zapata	52918	15	15013	4
4141	Ampliacion Emiliano Zapata I	52918	15	15013	4
4142	Miraflores	52918	15	15013	4
4143	Villa De Las Palmas	52918	15	15013	4
4144	Sagitario Ii	52918	15	15013	4
4145	Villa De Las Palmas Ampliacion	52918	15	15013	4
4146	Lomas De Las Torres	52918	15	15013	4
4147	Lomas De Monte Maria	52918	15	15013	4
4148	Ex-Hacienda El Pedregal	52918	15	15013	4
4149	Ampliacion Emiliano Zapata Ii	52918	15	15013	4
4150	Bosques De Ixtacala	52919	15	15013	4
4151	Revolucion	52919	15	15013	4
4152	Universidad Autonoma Metropolitana	52919	15	15013	4
4153	Bosques De Primavera	52919	15	15013	4
4154	Cerro Grande	52920	15	15013	4
4155	Penitas	52920	15	15013	4
4156	Ampliacion Penitas	52920	15	15013	4
4157	San Mateo Tecoloapan	52920	15	15013	14
4158	San Antonio Pocitos	52920	15	15013	4
4159	Villa Jardin	52923	15	15013	4
4160	San Jose El Jaral	52924	15	15013	4
4161	San Jose El Jaral I	52924	15	15013	4
4162	Lomas De La Hacienda	52925	15	15013	10
4163	Jardines De Monterrey	52926	15	15013	4
4164	Margarita Maza De Juarez	52926	15	15013	4
4165	Villa San Jose	52926	15	15013	4
4166	El Cerrito	52927	15	15013	4
4167	San Miguel Xochimanga	52927	15	15013	4
4168	El Campanario	52928	15	15013	10
4169	Lomas De San Miguel Norte	52928	15	15013	4
4170	Lomas De San Miguel Sur	52928	15	15013	4
4171	Lomas De Tepalcapa	52928	15	15013	4
4172	Prados De Ixtacala I	52928	15	15013	4
4173	General Cardenas Del Rio	52928	15	15013	4
4174	San Juan Ixtacala Plano Sur	52928	15	15013	4
4175	San Juan Ixtacala Plano Norte	52928	15	15013	4
4176	Ejidos San Miguel Chalma	52928	15	15013	4
4177	Lomas De Tepalcapa Ampliacion	52928	15	15013	4
4178	Capulin Ampliacion	52928	15	15013	4
4179	Prados De Ixtacala Ii	52928	15	15013	4
4180	Hacienda De La Luz	52929	15	15013	4
4181	Villas De La Hacienda	52929	15	15013	10
4182	Tierra De En Medio	52929	15	15013	4
4183	Lomas De Valle Escondido	52930	15	15013	10
4184	Residencial Chiluca (Club De Golf Chiluca)	52930	15	15013	10
4185	La Estadia	52930	15	15013	10
4186	Plazas Del Condado	52930	15	15013	10
4187	Bosque Esmeralda	52930	15	15013	10
4188	Chiluca	52930	15	15013	14
4189	Rancho Blanco Ejido De Espiritu Santo	52934	15	15013	7
4190	Prado Largo	52936	15	15013	10
4191	Club De Golf Vallescondido	52937	15	15013	10
4192	Hacienda De Valle Escondido	52937	15	15013	10
4193	Valle Escondido	52937	15	15013	10
4194	Condado De Sayavedra	52938	15	15013	10
4195	Fincas De Sayavedra	52938	15	15013	4
4196	Rancho San Juan	52938	15	15013	10
4197	Rinconada Bonfil	52940	15	15013	4
4198	Alfredo V. Bonfil	52940	15	15013	4
4199	Ampliacion Alfredo V Bonfil	52940	15	15013	4
4200	Prof. Cristobal Higuera	52940	15	15013	4
4201	Prof. Cristobal Higuera Ampliacion	52940	15	15013	4
4202	Cinco De Mayo	52940	15	15013	4
4203	Luis Donaldo Colosio	52940	15	15013	4
4204	Atizapan	52945	15	15013	7
4205	Real De Atizapan	52945	15	15013	10
4206	Rinconada De Las Arboledas	52945	15	15013	10
4207	Vergel De Arboledas	52945	15	15013	10
4208	La Explanada	52945	15	15013	4
4209	San Juan Bosco	52946	15	15013	4
4210	Lomas Lindas I Seccion	52947	15	15013	10
4211	La Cima	52947	15	15013	10
4212	Lomas Lindas Ii Seccion	52947	15	15013	10
4213	Boulevares De Atizapan	52948	15	15013	10
4214	El Pedregal De Atizapan	52948	15	15013	10
4215	Central De Abastos	52948	15	15013	18
4216	El Riachuelo	52948	15	15013	4
4217	Las Aguilas	52949	15	15013	4
4218	Sagitario I	52949	15	15013	4
4219	Seis De Octubre	52949	15	15013	4
4220	Las Arboledas	52950	15	15013	10
4221	Ahuehuetes	52953	15	15013	4
4222	Las Colonias	52953	15	15013	4
4223	Laureles	52953	15	15013	10
4224	Torres De Atizapan Vi	52953	15	15013	10
4225	Torres De Atizapan Viii	52953	15	15013	4
4226	Mayorazgos De La Concordia	52957	15	15013	10
4227	Mayorazgos De Los Gigantes	52957	15	15013	10
4228	Mayorazgos Del Bosque	52957	15	15013	10
4229	Club Hipico San Miguel	52957	15	15013	10
4230	Club De Golf Hacienda	52959	15	15013	10
4231	Barrio Norte	52960	15	15013	4
4232	La Condesa	52965	15	15013	10
4233	Mexico Nuevo	52966	15	15013	4
4234	27 De Septiembre	52966	15	15013	17
4235	Bosques De Atizapan	52967	15	15013	10
4236	Coporo	52967	15	15013	4
4237	Rincon De Los Bosques	52967	15	15013	4
4238	Rinconada De Atizapan	52967	15	15013	10
4239	Fraccionamiento Industrial El Pedregal	52968	15	15013	20
4240	Zona Industrial 1 (Prof. Cristobal Higuera)	52968	15	15013	20
4241	Zona Industrial 2 (Mexico Nuevo)	52968	15	15013	20
4242	San Jose	52970	15	15013	10
4243	Valle De Mexico	52970	15	15013	10
4244	La Ermita	52970	15	15013	4
4245	Las Alamedas	52970	15	15013	10
4246	El Potrero	52975	15	15013	4
4247	Lomas De San Lorenzo	52975	15	15013	4
4248	Lomas De San Lorenzo Ampliacion	52975	15	15013	4
4249	Rincon De La Montana	52975	15	15013	10
4250	Atizapan Moderno	52976	15	15013	10
4251	14 De Diciembre	52977	15	15013	17
4252	Lomas De Atizapan	52977	15	15013	10
4253	Lomas De Atizapan Ii	52977	15	15013	10
4254	Jardines De Atizapan	52978	15	15013	10
4255	Las Acacias	52978	15	15013	10
4256	Alborada	52979	15	15013	4
4257	Lazaro Cardenas	52979	15	15013	4
4258	Paseos De Mexico	52979	15	15013	10
4259	Las Flores	52980	15	15013	4
4260	San Martin De Porres	52980	15	15013	4
4261	San Martin De Porres Ampliacion	52980	15	15013	4
4262	Demetrio Vallejo	52980	15	15013	4
4263	Demetrio Vallejo Ampliacion	52980	15	15013	4
4264	La Cruz	52985	15	15013	4
4265	Lomas De Guadalupe	52985	15	15013	4
4266	Morelos	52985	15	15013	4
4267	Rincon De La Charreria	52985	15	15013	4
4268	Ignacio Lopez Rayon	52986	15	15013	4
4269	Conjunto Habitacional Villa Sol	52987	15	15013	10
4270	Capulin Monte Sol	52987	15	15013	4
4271	La Canada	52987	15	15013	10
4272	Lomas De Capistrano	52987	15	15013	4
4273	Bosques De San Martin	52987	15	15013	4
4274	Ex Ejido El Mosco	52987	15	15013	4
4275	Casitas Capistrano	52988	15	15013	10
4276	Residencial Lago Esmeralda	52989	15	15013	10
4277	Nuevo Madin	52989	15	15013	4
4278	Viejo Madin	52989	15	15013	4
4279	Calacoaya	52990	15	15013	14
4280	El Chaparral	52990	15	15013	4
4281	El Chaparral Ampliacion	52990	15	15013	4
4282	Lomas De Bellavista	52994	15	15013	10
4283	Club De Golf Bellavista	52995	15	15013	10
4284	Conjunto Taxco	52996	15	15013	4
4285	Explanada Calacoaya	52996	15	15013	10
4286	Privada De Las Arboledas	52996	15	15013	10
4287	Privada Las Huertas	52996	15	15013	10
4288	Calacoaya Residencial	52996	15	15013	10
4289	Rincon Colonial	52996	15	15013	10
4290	Issemym	52996	15	15013	17
4291	Bellavista	52997	15	15013	10
4292	El Calvario	52997	15	15013	4
4293	Los Cajones	52997	15	15013	4
4294	Fuentes Del Sol	52998	15	15013	10
4295	Fuentes De Satelite	52998	15	15013	10
4296	Rancho Castro	52998	15	15013	4
4297	Mision De La Presa	52998	15	15013	10
4298	San Bartolo Naucalpan (Naucalpan Centro)	53000	15	15057	14
4299	Unidad Morelos	53000	15	15057	4
4300	Conjunto San Miguel	53010	15	15057	10
4301	Bosque De Los Remedios	53030	15	15057	4
4302	Las Americas	53040	15	15057	10
4303	El Mirador	53050	15	15057	10
4304	Loma Taurina	53060	15	15057	4
4305	Adolfo Lopez Mateos	53070	15	15057	4
4306	Ciudad Satelite	53100	15	15057	10
4307	Club Cuicacalli	53100	15	15057	10
4308	Santa Cruz Del Monte	53110	15	15057	14
4309	Fontana Residencial	53110	15	15057	10
4310	Bugambilias	53110	15	15057	10
4311	Lomas De Las Fuentes	53115	15	15057	10
4312	La Alteza	53116	15	15057	10
4313	El Sauzalito	53117	15	15057	10
4314	Cristobal Colon	53117	15	15057	10
4315	Colonial Satelite	53119	15	15057	10
4316	Lomas Verdes 1A Seccion	53120	15	15057	10
4317	Lomas Verdes (Conjunto Lomas Verdes)	53120	15	15057	10
4318	Bosque Alto	53124	15	15057	4
4319	Petroquimica Lomas Verdes	53124	15	15057	17
4320	La Cuspide	53124	15	15057	4
4321	Lomas Verdes 3A Seccion	53125	15	15057	10
4322	Lomas Verdes 4A Seccion	53125	15	15057	10
4323	Lomas Verdes 5A Seccion (La Concordia)	53126	15	15057	10
4324	Lomas Verdes 6A Seccion	53126	15	15057	10
4325	El Cristo	53126	15	15057	4
4326	La Altena I	53127	15	15057	10
4327	La Altena Ii	53127	15	15057	10
4328	La Altena Iii	53127	15	15057	10
4329	Lomas De Santa Cruz	53127	15	15057	10
4330	Conjunto La Ronda	53128	15	15057	4
4331	Residencial Santa Cruz	53128	15	15057	10
4332	Jardines De Satelite	53129	15	15057	10
4333	Telefonistas	53129	15	15057	17
4334	Jardines De La Florida	53130	15	15057	10
4335	Hacienda De Cristo (Exhacienda De Cristo)	53138	15	15057	4
4336	Boulevares	53140	15	15057	10
4337	Misiones	53140	15	15057	10
4338	Ampliacion Misiones	53140	15	15057	10
4339	Jardines De Boulevares	53140	15	15057	10
4340	Santa Cruz Acatlan	53150	15	15057	14
4341	La Florida	53160	15	15057	10
4342	Loma De Cristy	53170	15	15057	10
4343	Rinconada Diligencias	53177	15	15057	10
4344	La Soledad	53178	15	15057	10
4345	Lomas De San Mateo	53200	15	15057	10
4346	La Atalaya	53200	15	15057	10
4347	Casas Viejas (La Era)	53215	15	15057	4
4348	La Huerta San Mateo	53215	15	15057	10
4349	La Barranquilla	53215	15	15057	10
4350	Santiago Tepatlaxco	53216	15	15057	14
4351	La Presa (Tejocote)	53217	15	15057	4
4352	El Tejocote 2Da. Seccion	53217	15	15057	4
4353	El Tejocote	53217	15	15057	4
4354	Ejido Del Tejocote	53217	15	15057	4
4355	Colinas De San Mateo	53218	15	15057	4
4356	Rancho Colorado	53218	15	15057	4
4357	Rincon Verde	53219	15	15057	4
4358	San Mateo Nopala	53220	15	15057	14
4359	Rinconada De Los Parques	53220	15	15057	4
4360	Rincon De Las Fuentes	53220	15	15057	10
4361	Real San Mateo	53220	15	15057	10
4362	La Joya Ii	53220	15	15057	10
4363	La Joya I	53220	15	15057	10
4364	La Joyita	53220	15	15057	10
4365	San Mateo Nopala Zona Norte	53224	15	15057	4
4366	Izcalli San Mateo	53227	15	15057	10
4367	San Mateo Nopala Zona Sur	53227	15	15057	4
4368	Rinconada San Mateo	53227	15	15057	10
4369	Cumbres De San Mateo	53227	15	15057	4
4370	Pedregal De San Mateo	53227	15	15057	10
4371	Praderas De San Mateo	53228	15	15057	4
4372	Santa Rosa	53228	15	15057	4
4373	La Luna (San Mateo Nopala)	53228	15	15057	4
4374	El Risco	53228	15	15057	10
4375	Laderas De La Colmena	53228	15	15057	10
4376	Los Emperadores	53228	15	15057	10
4377	San Mateo Nopala (Bellavista)	53229	15	15057	7
4378	Las Animas (Ex-Hacienda Las Animas)	53229	15	15057	4
4379	Pinos Ii	53229	15	15057	4
4380	Jardines Del Ojo De Agua	53229	15	15057	4
4381	Puente De Piedra	53229	15	15057	4
4382	El Cobradero	53229	15	15057	4
4383	Cipreses (Las Julianas)	53229	15	15057	2
4384	El Puerto	53229	15	15057	4
4385	El Chabacano	53229	15	15057	4
4386	Las Arenillas	53229	15	15057	2
4387	Cordoba	53229	15	15057	4
4388	La Rosa	53229	15	15057	4
4389	La Hiedra	53229	15	15057	4
4390	Juan Gomez	53229	15	15057	2
4391	La Cuesta	53229	15	15057	4
4392	Las Penitas	53229	15	15057	2
4393	Tito	53229	15	15057	2
4394	Agua Buena	53229	15	15057	2
4395	Rancho Viejo	53229	15	15057	2
4396	Los Alamos	53230	15	15057	10
4397	Los Fresnos	53237	15	15057	10
4398	Ampliacion Los Fresnos	53239	15	15057	10
4399	Jardines De San Mateo Seccion Colinas	53240	15	15057	10
4400	Jardines De San Mateo	53240	15	15057	10
4401	Anexo Jardines De San Mateo	53240	15	15057	10
4402	Alcanfores	53240	15	15057	10
4403	Prado San Mateo	53240	15	15057	10
4404	Valle De San Mateo	53240	15	15057	10
4405	Lomas De Occipaco	53247	15	15057	4
4406	Laderas De San Mateo	53248	15	15057	10
4407	Santiago Occipaco	53250	15	15057	14
4408	La Palma	53250	15	15057	10
4409	Mexico 68	53260	15	15057	4
4410	San Juan Totoltepec	53270	15	15057	14
4411	Las Papas	53270	15	15057	10
4412	Izcalli Del Bosque	53278	15	15057	10
4413	Bosques De Moctezuma	53279	15	15057	4
4414	Tercer Mundo	53279	15	15057	4
4415	Ciudad Brisa	53280	15	15057	10
4416	Pedregal De Echegaray	53283	15	15057	10
4417	Tiahui	53283	15	15057	10
4418	Balcones De San Mateo	53290	15	15057	10
4419	Vista Del Valle Seccion Electricistas	53290	15	15057	10
4420	Vista Del Valle Ii, Iii, Iv Y Ix	53296	15	15057	10
4421	Xalpa De La Huerta	53296	15	15057	10
4422	Vista Del Valle Seccion Bosques	53296	15	15057	10
4423	Paseos Del Bosque	53297	15	15057	10
4424	Ex-Ejido Santiago Occipaco	53297	15	15057	4
4425	Cumbres De Himalaya	53298	15	15057	4
4426	Colon Echegaray	53300	15	15057	10
4427	Hacienda De Echegaray	53300	15	15057	10
4428	Rincon Echegaray	53309	15	15057	10
4429	Bosque De Echegaray	53310	15	15057	10
4430	Bosque De Echegaray Seccion Electricistas	53310	15	15057	10
4431	Diez De Abril	53320	15	15057	4
4432	Rivera De Echegaray	53329	15	15057	10
4433	Cervecera Modelo	53330	15	15057	4
4434	Santa Maria Nativitas	53338	15	15057	14
4435	Conjunto La Huerta	53338	15	15057	10
4436	Rincon Del Bosque De Echegaray	53339	15	15057	10
4437	La Perla	53340	15	15057	10
4438	Los Pastores	53340	15	15057	10
4439	Industrial La Perla	53348	15	15057	20
4440	Rancho Atenco	53350	15	15057	4
4441	Industrial Alce Blanco	53370	15	15057	20
4442	Naucalpan	53370	15	15057	20
4443	Ahuizotla (Santiago Ahuizotla)	53378	15	15057	4
4444	Lomas De Sotelo	53390	15	15057	10
4445	El Parque	53398	15	15057	10
4446	Los Remedios	53400	15	15057	14
4447	Ampliacion Los Remedios (El Beato)	53410	15	15057	4
4448	Padre Figueroa	53410	15	15057	4
4449	Union Popular	53410	15	15057	4
4450	Loma Colorada 1Ra. Seccion	53420	15	15057	4
4451	La Universal	53425	15	15057	4
4452	El Corralito	53425	15	15057	4
4453	San Lorenzo Totolinga	53426	15	15057	14
4454	Emiliano Zapata	53426	15	15057	4
4455	La Canada - San Lorenzo Totolinga	53426	15	15057	4
4456	La Raquelito	53426	15	15057	4
4457	Cuartos Ii 1A Seccion	53426	15	15057	4
4458	Cuartos Iii	53426	15	15057	4
4459	San Lorenzo Totolinga 2A Seccion	53426	15	15057	4
4460	San Lorenzo Totolinga 1A Seccion	53426	15	15057	4
4461	Casa Blanca	53426	15	15057	4
4462	Los Cuartos Ii	53426	15	15057	4
4463	Las Huertas 1A Secc	53427	15	15057	4
4464	Las Huertas 2A Seccion	53427	15	15057	4
4465	Las Huertas 3A Seccion	53427	15	15057	4
4466	Luisa Isabel Campos De Jimenez Cantu (Cuartos I)	53427	15	15057	4
4467	Loma Colorada 2Da. Seccion	53427	15	15057	4
4468	El Porvenir	53427	15	15057	4
4469	Lomas De Los Remedios	53427	15	15057	4
4470	Las Caballerizas	53427	15	15057	4
4471	Mexico 86 (La Chacona)	53428	15	15057	4
4472	Los Arcos	53430	15	15057	4
4473	Reubicacion El Torito	53430	15	15057	4
4474	Sierra Nevada	53440	15	15057	4
4475	Union Popular	53440	15	15057	17
4476	Predio El Zapote	53440	15	15057	4
4477	Ciudad De Los Ninos	53450	15	15057	4
4478	Bosque De Los Remedios	53458	15	15057	17
4479	Ampliacion Ciudad De Los Ninos	53459	15	15057	4
4480	Barrio El Torito	53460	15	15057	4
4481	La Rivera	53460	15	15057	4
4482	Los Arcos	53460	15	15057	10
4483	Loma De Canteras (Lomas De Cantera)	53470	15	15057	10
4484	Parque Industrial Naucalpan	53489	15	15057	20
4485	Lomas De San Agustin	53490	15	15057	4
4486	Santa Lilia Chamapa	53490	15	15057	4
4487	Las Tinajas (Predio Las Tinajas)	53490	15	15057	4
4488	La Monera	53490	15	15057	4
4489	El Conde	53500	15	15057	4
4490	San Andres Atoto	53500	15	15057	4
4491	Industrial Atoto	53519	15	15057	20
4492	El Olivar	53520	15	15057	4
4493	Rosa De Castilla	53520	15	15057	4
4494	Industrial Tlatilco	53529	15	15057	20
4495	El Molinito	53530	15	15057	4
4496	Jardines Del Molinito	53530	15	15057	10
4497	Nuevo Molinito	53530	15	15057	4
4498	Campo Militar 1	53533	15	15057	8
4499	Ampliacion San Esteban	53550	15	15057	4
4500	San Esteban Huitzilacasco	53550	15	15057	14
4501	Unidad San Esteban	53550	15	15057	4
4502	Lazaro Cardenas	53560	15	15057	4
4503	San Francisco Cuautlalpan	53569	15	15057	14
4504	La Canada	53570	15	15057	4
4505	Lomas De La Canada	53570	15	15057	4
4506	San Antonio Zomeyucan (Zona Urbana)	53570	15	15057	4
4507	San Antonio Zomeyucan	53570	15	15057	14
4508	Reforma San Luis	53580	15	15057	4
4509	Loma Linda	53580	15	15057	4
4510	Ampliacion Loma Linda	53580	15	15057	4
4511	San Luis Tlatilco	53580	15	15057	14
4512	La Esperanza	53580	15	15057	4
4513	Piedras Negras	53580	15	15057	4
4514	Hidalgo	53598	15	15057	4
4515	Estado De Mexico (El Tambor)	53598	15	15057	4
4516	Nueva San Rafael	53640	15	15057	4
4517	Bosques De Chamapa	53640	15	15057	4
4518	San Miguel Dextha	53650	15	15057	2
4519	San Francisco Chimalpa	53650	15	15057	14
4520	Mojonera	53650	15	15057	2
4521	Dudy	53650	15	15057	2
4522	Chixtu	53650	15	15057	2
4523	La Canada De Boche	53650	15	15057	2
4524	Donity	53650	15	15057	2
4525	Cielito	53650	15	15057	2
4526	Upeny De Gora	53650	15	15057	2
4527	La Mora	53650	15	15057	2
4528	Dayu	53650	15	15057	2
4529	Yongua	53650	15	15057	2
4530	Arenillas (La Capilla)	53650	15	15057	2
4531	Las Cruces	53650	15	15057	2
4532	Salinas	53650	15	15057	2
4533	Tres Piedras (La Loma)	53650	15	15057	2
4534	Chimalpa Viejo	53650	15	15057	2
4535	Batha	53650	15	15057	2
4536	Las Mesas	53650	15	15057	2
4537	Gora	53650	15	15057	2
4538	De Dorani	53650	15	15057	2
4539	Juando	53650	15	15057	2
4540	Depeny	53650	15	15057	2
4541	Shido	53650	15	15057	2
4542	Dongu	53650	15	15057	2
4543	Xoyu	53650	15	15057	2
4544	Moni	53650	15	15057	2
4545	Yongua Bosques	53650	15	15057	2
4546	Boxisda	53650	15	15057	2
4547	Panthe	53650	15	15057	2
4548	Boito	53650	15	15057	2
4549	Chivato	53650	15	15057	2
4550	Shindo	53650	15	15057	2
4551	Bandhi	53650	15	15057	2
4552	Las Trenzonas	53650	15	15057	2
4553	La Cebada (Barrio La Cebada)	53658	15	15057	2
4554	Minas Del Tecolote	53658	15	15057	4
4555	Las Torres	53658	15	15057	4
4556	Paraje Las Rosas	53658	15	15057	4
4557	La Palma (Pie De La Palma)	53658	15	15057	4
4558	La Magnolia	53658	15	15057	2
4559	El Castillo	53658	15	15057	7
4560	Llano De Las Flores (Barrio Del Hueso)	53658	15	15057	2
4561	La Viga (Cerro Loco)	53658	15	15057	2
4562	Villa Alpina	53659	15	15057	10
4563	San Miguel Dorami	53659	15	15057	2
4564	La Magueyera	53659	15	15057	4
4565	Luis Donaldo Colosio (Piedra De Alesna)	53659	15	15057	4
4566	San Jose Tejamanil	53659	15	15057	2
4567	El Guardita	53659	15	15057	4
4568	Valle Tranquilo	53659	15	15057	4
4569	San Rafael Chamapa	53660	15	15057	14
4570	La Presa Chamapa	53660	15	15057	4
4571	San Rafael Chamapa (Tabiquera 5)	53664	15	15057	4
4572	San Rafael Chamapa (Tabiquera 6)	53664	15	15057	4
4573	San Rafael Chamapa (Tabiquera 7)	53664	15	15057	4
4574	San Rafael Chamapa (Tabiquera 8)	53664	15	15057	4
4575	San Rafael Chamapa Ii	53664	15	15057	4
4576	San Rafael Chamapa (Tabiquera 2)	53664	15	15057	4
4577	San Rafael Chamapa (Tabiquera 3)	53664	15	15057	4
4578	San Rafael Chamapa (Tabiquera 4)	53664	15	15057	4
4579	Cuartos Constitucion (San Rafael Chamapa I)	53664	15	15057	4
4580	San Rafael Chamapa I	53664	15	15057	4
4581	Los Cuartos (San Rafael Chamapa I)	53670	15	15057	4
4582	San Rafael Chamapa Iv	53680	15	15057	4
4583	San Rafael Chamapa (Tabiquera 9)	53680	15	15057	4
4584	La Mora	53680	15	15057	4
4585	San Rafael Chamapa (Tabiquera 1)	53687	15	15057	4
4586	Poetas Mexiquenses ( Tabiquera 10 )	53687	15	15057	4
4587	Las Colonias (Predio Las Colonias)	53688	15	15057	4
4588	Izcalli Chamapa	53689	15	15057	4
4589	Isidro Fabela (Tabiqueras 11 Y 12)	53689	15	15057	4
4590	Olimpiada 68 (San Rafael Chamapa Iii)	53690	15	15057	4
4591	Olimpica (San Rafael Chamapa V)	53690	15	15057	4
4592	Ampliacion Olimpica (San Rafael Chamapa Vii)	53690	15	15057	4
4593	Valle Dorado (San Rafael Chamapa Vi)	53690	15	15057	4
4594	Lomas De Chamapa	53690	15	15057	4
4595	Minas El Coyote	53694	15	15057	4
4596	Minas San Martin	53695	15	15057	4
4597	La Palma	53695	15	15057	4
4598	Mina Palacios (Minas Palacio)	53696	15	15057	4
4599	Minas El Tecolote	53697	15	15057	4
4600	3 De Mayo	53697	15	15057	4
4601	El Capulin	53697	15	15057	4
4602	Jardines De San Jose	53697	15	15057	4
4603	Olimpica Radio 2A Seccion (El Caracol)	53698	15	15057	4
4604	Olimpica Radio 1A Seccion (San Rafael Chamapa)	53698	15	15057	4
4605	San Jose Poza Honda	53698	15	15057	4
4606	Altamira	53700	15	15057	4
4607	Ampliacion Altamira	53700	15	15057	4
4608	Torres Zomeyucan (San Antonio Zomeyucan)	53700	15	15057	4
4609	Balcones De Chamapa	53708	15	15057	4
4610	Tierra Y Libertad	53708	15	15057	4
4611	Plan De Ayala	53710	15	15057	4
4612	Vicente Guerrero	53713	15	15057	4
4613	La Mancha Iii	53714	15	15057	4
4614	Alfredo Del Mazo Velez	53716	15	15057	4
4615	La Punta	53716	15	15057	4
4616	La Mancha I	53717	15	15057	4
4617	La Mancha Ii	53717	15	15057	4
4618	Alfredo V. Bonfil	53718	15	15057	4
4619	Lomas Del Cadete	53719	15	15057	4
4620	Capulin Soledad	53730	15	15057	4
4621	Unidad Y Progreso	53730	15	15057	4
4622	San Jose De Los Leones 3A Seccion	53760	15	15057	4
4623	San Jose De Los Leones 2A Seccion	53760	15	15057	4
4624	San Jose De Los Leones 1A Seccion	53760	15	15057	4
4625	El Chamizal	53770	15	15057	4
4626	Martires De Rio Blanco	53780	15	15057	4
4627	Ampliacion Martires De Rio Blanco	53787	15	15057	4
4628	La Tolva	53788	15	15057	4
4629	Benito Juarez	53790	15	15057	4
4630	La Radio Benito Juarez	53798	15	15057	4
4631	Ampliacion Benito Juarez	53799	15	15057	4
4632	Buenavista	53800	15	15057	4
4633	Lomas Del Rio	53800	15	15057	10
4634	Miramar	53809	15	15057	4
4635	San Jose Rio Hondo (Rio Hondo)	53810	15	15057	14
4636	Progreso	53819	15	15057	4
4637	Ricardo Flores Magon	53820	15	15057	4
4638	Independencia	53830	15	15057	4
4639	La Guadalupana	53830	15	15057	4
4640	Rincones Del Bosque	53839	15	15057	10
4641	Lomas Del Huizachal	53840	15	15057	10
4642	Lomas Hipodromo	53900	15	15057	10
4643	Explanada De Las Fuentes	53909	15	15057	10
4644	Lomas Manuel Avila Camacho	53910	15	15057	10
4645	Country Club	53930	15	15057	10
4646	Rio Escondido	53940	15	15057	10
4647	Lomas De Tecamachalco	53950	15	15057	10
4648	Reforma Social (Lomas De San Isidro)	53960	15	15057	4
4649	San Miguel Tecamachalco	53970	15	15057	14
4650	Tlalnepantla Centro	54000	15	15104	4
4651	Alta Vista	54000	15	15104	10
4652	La Riviera	54009	15	15104	10
4653	La Azteca	54010	15	15104	4
4654	La Providencia	54010	15	15104	4
4655	San Pedro Barrientos	54010	15	15104	4
4656	Valle Hermoso	54010	15	15104	10
4657	21 De Marzo	54010	15	15104	4
4658	Barrientos Gustavo Baz	54010	15	15104	17
4659	Conjunto Urbano Terraze	54015	15	15104	5
4660	Barrientos	54015	15	15104	20
4661	Jose Maria Velasco	54016	15	15104	17
4662	Ninos Heroes	54017	15	15104	20
4663	Comunidad Betania	54017	15	15104	10
4664	Benito Juarez (Tequex.)	54020	15	15104	4
4665	El Dorado	54020	15	15104	10
4666	La Joya Chica	54020	15	15104	10
4667	Lomas Boulevares	54020	15	15104	10
4668	Tequexquinahuac Parte Alta	54020	15	15104	4
4669	Valle Dorado	54020	15	15104	10
4670	Condominio Tequexquinahuac	54020	15	15104	17
4671	Tequexquinahuac	54020	15	15104	14
4672	El Gran Dorado	54020	15	15104	6
4673	Loma Azul	54021	15	15104	4
4674	Robles Patera	54022	15	15104	4
4675	Lomas De Valle Dorado	54023	15	15104	10
4676	Lomas De Atlaco	54023	15	15104	4
4677	Los Pirules Ampliacion	54023	15	15104	10
4678	Lomas Tulpan	54023	15	15104	4
4679	Cumbres Del Valle	54025	15	15104	10
4680	Las Arboledas	54026	15	15104	10
4681	Laderas De San Javier	54028	15	15104	10
4682	Centro Industrial Tlalnepantla	54030	15	15104	20
4683	Tlaxcopan	54030	15	15104	20
4684	La Romana	54030	15	15104	10
4685	La Nueva Ferrocarrilera	54030	15	15104	4
4686	San Nicolas	54030	15	15104	20
4687	San Javier	54030	15	15104	10
4688	Imss Tlalnepantla	54030	15	15104	17
4689	Jesus Garcia Corona	54030	15	15104	17
4690	Ampliacion San Javier	54030	15	15104	4
4691	San Lorenzo	54033	15	15104	20
4692	La Ferrocarrilera El Hoyo	54033	15	15104	4
4693	El Triangulo	54037	15	15104	4
4694	Rivera Del Bosque	54038	15	15104	10
4695	Lomas De San Andres Atenco	54040	15	15104	4
4696	Los Pirules	54040	15	15104	10
4697	Rincon Del Valle	54040	15	15104	10
4698	San Andres Atenco	54040	15	15104	14
4699	Valle De Los Pinos 1Ra. Seccion	54040	15	15104	10
4700	Valle Verde	54040	15	15104	10
4701	Leandro Valle	54040	15	15104	4
4702	Lomas De San Andres Atenco Ampliacion	54040	15	15104	4
4703	San Andres Atenco Ampliacion	54040	15	15104	4
4704	Balcones Del Valle	54049	15	15104	4
4705	Bosques De Mexico	54050	15	15104	10
4706	Ex-Hacienda De Santa Monica	54050	15	15104	4
4707	Jacarandas	54050	15	15104	10
4708	Jacarandas Ampliacion	54050	15	15104	10
4709	Jardines De Santa Monica	54050	15	15104	10
4710	Las Margaritas	54050	15	15104	10
4711	Magisterial Vista Bella	54050	15	15104	10
4712	Margaritas Ampliacion	54050	15	15104	10
4713	Bellavista Satelite	54054	15	15104	10
4714	Jardines Bellavista	54054	15	15104	10
4715	Residencial Privanza	54054	15	15104	10
4716	Rincon De Bella Vista	54054	15	15104	10
4717	Club De Golf Bellavista	54054	15	15104	10
4718	San Lucas Tepetlacalco	54055	15	15104	14
4719	San Lucas Tepetlacalco Ampliacion	54055	15	15104	4
4720	Valle De Santa Monica	54057	15	15104	10
4721	Francisco Villa	54059	15	15104	4
4722	Electra	54060	15	15104	10
4723	La Loma	54060	15	15104	14
4724	Arcos Electra	54060	15	15104	10
4725	Miguel Hidalgo	54060	15	15104	4
4726	La Loma	54060	15	15104	20
4727	Valle Del Paraiso	54060	15	15104	10
4728	Viveros Del Rio	54060	15	15104	10
4729	Viveros Del Valle	54060	15	15104	10
4730	Valle De Los Pinos 2Da. Seccion	54060	15	15104	10
4731	Valle Sol	54060	15	15104	10
4732	Rinconada Del Paraiso	54063	15	15104	10
4733	Tlalcalli	54067	15	15104	17
4734	Benito Juarez Centro	54068	15	15104	4
4735	Las Rosas	54069	15	15104	10
4736	Plaza De Las Rosas	54069	15	15104	4
4737	El Cortijo	54070	15	15104	17
4738	San Jose Puente De Vigas	54070	15	15104	20
4739	La Comunidad	54070	15	15104	10
4740	Adolfo Lopez Mateos	54070	15	15104	17
4741	Rancho San Antonio	54070	15	15104	10
4742	Tlalnemex	54070	15	15104	4
4743	Los Reyes	54073	15	15104	20
4744	Los Reyes	54075	15	15104	14
4745	Los Reyes Ixtacala 2Da. Seccion	54075	15	15104	10
4746	Los Tejavanes	54076	15	15104	17
4747	Bellavista Puente De Vigas	54080	15	15104	4
4748	El Mirador	54080	15	15104	4
4749	Las Armas	54080	15	15104	20
4750	Plazas De La Colina	54080	15	15104	10
4751	Residencias Del Parque	54080	15	15104	10
4752	Vista Hermosa	54080	15	15104	4
4753	Ampliacion Vista Hermosa	54080	15	15104	10
4754	Viveros De La Loma	54080	15	15104	10
4755	Xocoyahualco	54080	15	15104	14
4756	Condominios Villas Satelite	54080	15	15104	17
4757	Conjunto Pintores	54080	15	15104	10
4758	Tepetlacalco A. C.	54080	15	15104	17
4759	Natura	54080	15	15104	10
4760	Real Del Ocho	54080	15	15104	10
4761	Rosario 1 Sector Croc Ii	54090	15	15104	17
4762	Rosario 1 Sector Croc Iii-A	54090	15	15104	17
4763	Hogares Ferrocarrileros	54090	15	15104	17
4764	La Escuela	54090	15	15104	4
4765	La Mora	54090	15	15104	4
4766	Los Reyes Ixtacala 1Ra. Seccion	54090	15	15104	10
4767	Puente De Vigas	54090	15	15104	14
4768	San Jeronimo Tepetlacalco	54090	15	15104	14
4769	San Jose Puente De Vigas	54090	15	15104	14
4770	San Pablo Xalpa	54090	15	15104	14
4771	Sedena	54090	15	15104	17
4772	Rosario 1 Sector Croc Vii	54090	15	15104	17
4773	Rosario 1 Sector Ii-Ca	54090	15	15104	17
4774	Rosario 1 Sector Ii-Cb	54090	15	15104	17
4775	Rosario 1 Sector Ii-Cd	54090	15	15104	17
4776	Rosario 1 Sector Iii-A	54090	15	15104	17
4777	Rosario 1 Sector Iii-B	54090	15	15104	17
4778	Rosario 1 Sector Iii-C	54090	15	15104	17
4779	San Jeronimo Tepetlacalco	54090	15	15104	20
4780	Los Cedros	54090	15	15104	17
4781	Puente De Vigas	54090	15	15104	20
4782	Rosario I Sector Croc Iii B	54090	15	15104	17
4783	Rosario Ii Sector I	54090	15	15104	17
4784	Rosario Ii Sector Ii	54090	15	15104	17
4785	Rosario Ii Sector Iii	54090	15	15104	17
4786	Rosario 1 Sector Croc V Bugambilias	54092	15	15104	17
4787	Rosario Ceylan	54092	15	15104	10
4788	Rosario Ii Gasera	54093	15	15104	17
4789	Rosario Ii Hipodromo Textil	54094	15	15104	17
4790	Gustavo Baz Prada Los Reyes Ixtacala	54098	15	15104	17
4791	Las Palomas	54100	15	15104	4
4792	San Lucas Patoni	54100	15	15104	14
4793	Unbidad Croc Solidaridad	54100	15	15104	17
4794	La Sideral	54108	15	15104	4
4795	Ampliacion La Arboleda	54108	15	15104	4
4796	La Arboleda	54109	15	15104	4
4797	Unidad Barrientos	54110	15	15104	17
4798	El Olivo I	54110	15	15104	4
4799	Hogar Obrero	54110	15	15104	4
4800	Isidro Fabela	54110	15	15104	4
4801	La Blanca	54110	15	15104	4
4802	Reforma Urbana	54110	15	15104	4
4803	Santa Maria Tlayacampa	54110	15	15104	14
4804	Franja Municipal	54110	15	15104	4
4805	Nuevo Mexico	54110	15	15104	10
4806	Lomas Del Calvario	54110	15	15104	4
4807	Cooperativa La Romana	54110	15	15104	4
4808	Franja Ferrea	54118	15	15104	4
4809	El Olivo Ii Parte Alta Carlos Pichardo Cruz	54119	15	15104	10
4810	El Olivo Ii Parte Baja	54119	15	15104	10
4811	Gustavo Baz Prada	54120	15	15104	4
4812	Gustavo Baz Prada Ampliacion	54120	15	15104	4
4813	Loma Bonita	54120	15	15104	10
4814	Los Parajes	54120	15	15104	4
4815	San Rafael	54120	15	15104	14
4816	Tlayapa	54120	15	15104	4
4817	Rancho San Rafael Amates	54120	15	15104	4
4818	San Rafael	54120	15	15104	10
4819	La Canada	54120	15	15104	10
4820	Cuauhtemoc	54124	15	15104	4
4821	Tabla Honda	54126	15	15104	4
4822	Tabla Honda	54126	15	15104	20
4823	Rio San Javier	54126	15	15104	4
4824	Ferrocarrilera San Rafael	54127	15	15104	4
4825	Condominios San Rafael	54128	15	15104	17
4826	El Rosal	54130	15	15104	4
4827	Ex Ejido De Santa Cecilia	54130	15	15104	4
4828	Independencia	54130	15	15104	4
4829	Independencia Ampliacion	54130	15	15104	4
4830	Izcalli Del Rio	54130	15	15104	10
4831	Los Angeles	54130	15	15104	4
4832	Santa Cecilia	54130	15	15104	10
4833	Santa Cecilia Acatitlan	54130	15	15104	14
4834	Valle De Las Piramides	54130	15	15104	10
4835	Jardines De La Canada	54130	15	15104	17
4836	Media Luna	54130	15	15104	4
4837	Jardines Santa Cecilia Infonavit	54130	15	15104	17
4838	Jardines De Santa Cecilia	54134	15	15104	10
4839	San Buenaventura	54135	15	15104	20
4840	San Buenaventura	54136	15	15104	17
4841	El Puerto	54140	15	15104	4
4842	Izcalli Acatitlan	54140	15	15104	10
4843	Izcalli Piramide	54140	15	15104	10
4844	Izcalli Piramide Ii	54140	15	15104	17
4845	La Cantera	54140	15	15104	4
4846	Ex-Ejido De San Lucas Patoni	54140	15	15104	4
4847	San Miguel Chalma	54140	15	15104	14
4848	El Tenayo Centro	54140	15	15104	4
4849	El Tenayo Norte	54140	15	15104	4
4850	Ffcc Cecilia Mora Viuda De Gomez	54140	15	15104	4
4851	El Tenayo Sur	54140	15	15104	4
4852	Chalma La Union	54142	15	15104	10
4853	Chalma La Barranca	54143	15	15104	10
4854	Tabla Honda	54145	15	15104	17
4855	La Cuchilla	54146	15	15104	4
4856	El Tenayo	54147	15	15104	17
4857	Valle Del Tenayo	54147	15	15104	17
4858	Hugo Cervantes Del Rio	54149	15	15104	10
4859	Acueducto Tenayuca	54150	15	15104	4
4860	Ahuehuetes	54150	15	15104	4
4861	Arenal Tenayuca	54150	15	15104	4
4862	Loma Escondida	54150	15	15104	17
4863	San Bartolo Tenayuca	54150	15	15104	14
4864	Valle Ceylan	54150	15	15104	10
4865	Ampliacion Valle Ceylan	54150	15	15104	10
4866	La Purisima	54152	15	15104	4
4867	Poder De Dios	54158	15	15104	4
4868	Artemisa	54160	15	15104	17
4869	La Joya Ixtacala	54160	15	15104	4
4870	Miraflores	54160	15	15104	10
4871	Nueva Ixtacala	54160	15	15104	10
4872	P.I.P.S.A.	54160	15	15104	17
4873	Prado Ixtacala	54160	15	15104	4
4874	San Antonio Ixtacala	54160	15	15104	4
4875	San Felipe Ixtacala	54160	15	15104	4
4876	San Juan Ixtacala	54160	15	15104	14
4877	El Tejocote	54160	15	15104	17
4878	Ceylan Ixtacala	54162	15	15104	4
4879	San Juan Ixtacala Ampliacion Norte	54168	15	15104	4
4880	Parque Industrial San Pablo Xalpa	54170	15	15104	20
4881	Prado Vallejo	54170	15	15104	10
4882	Prensa Nacional	54170	15	15104	4
4883	Venustiano Carranza	54170	15	15104	4
4884	Bosques De Ceylan	54170	15	15104	4
4885	Ex Hacienda De En Medio	54172	15	15104	17
4886	Maravillas Ceylan	54173	15	15104	17
4887	Lomas De San Juan Ixhuatepec	54180	15	15104	4
4888	San Jose Ixhuatepec	54180	15	15104	4
4889	San Juan Ixhuatepec	54180	15	15104	14
4890	Atras Del Tequiquil	54180	15	15104	4
4891	La Presa	54187	15	15104	20
4892	Ecuestre Residencial San Jose	54187	15	15104	4
4893	Magisterial Siglo Xxi	54187	15	15104	17
4894	Lazaro Cardenas 1Ra. Seccion	54189	15	15104	4
4895	Lazaro Cardenas 2Da. Seccion	54189	15	15104	4
4896	Lazaro Cardenas 3Ra. Seccion	54189	15	15104	4
4897	Ffcc Concepcion Zepeda Viuda De Gomez Z.	54190	15	15104	4
4898	Constitucion De 1917	54190	15	15104	4
4899	Constituyentes De 1857	54190	15	15104	4
4900	Division Del Norte	54190	15	15104	4
4901	Dr. Jorge Jimenez Cantu	54190	15	15104	4
4902	La Laguna	54190	15	15104	4
4903	Marina Nacional	54190	15	15104	4
4904	La Petrolera	54190	15	15104	4
4905	Ex-Ejido De Tepeolulco	54193	15	15104	4
4906	Santa Virginia	54195	15	15104	10
4907	Colinas De San Jose	54195	15	15104	10
4908	Bahia Del Copal	54196	15	15104	17
4909	Angeles San Jose	54196	15	15104	6
4910	San Isidro Ixhuatepec	54197	15	15104	4
4911	Lomas De Lindavista El Copal	54198	15	15104	10
4912	Los Angeles	54198	15	15104	10
4913	Polotitlan De La Ilustracion	54200	15	15071	14
4914	Loma Bonita	54203	15	15071	4
4915	El Alamo	54204	15	15071	4
4916	San Francisco Acazuchitlaltongo	54220	15	15071	14
4917	Tildio	54223	15	15071	15
4918	Ruano	54223	15	15071	14
4919	La Loma Del Pino (Pachuquilla)	54223	15	15071	15
4920	Encinillas	54224	15	15071	7
4921	El Panal	54225	15	15071	15
4922	Ranchito De Ruano	54225	15	15071	15
4923	San Isidro	54225	15	15071	15
4924	San Isidro El Chico	54225	15	15071	15
4925	San Isidrito	54225	15	15071	15
4926	San Antonio El Viejo	54226	15	15071	14
4927	Estacion Polotitlan (Casas Viejas)	54227	15	15071	14
4928	Cerro Gordo	54227	15	15071	14
4929	Satelite	54227	15	15071	15
4930	El Gavillero De La Trinidad (La Curva)	54233	15	15071	14
4931	La Magdalena	54233	15	15071	15
4932	Lazaro Cardenas (San Rafael)	54234	15	15071	2
4933	La Purisima (Buenavista)	54234	15	15071	14
4934	San Nicolas De Los Cerritos	54235	15	15071	14
4935	San Antonio Polotitlan	54235	15	15071	15
4936	San Antonio Escobedo	54236	15	15071	14
4937	Taxhie	54236	15	15071	14
4938	Pueblo Nuevo	54236	15	15071	15
4939	Celayita (San Jose Celayita)	54237	15	15071	4
4940	San Agustin El Cuervo	54237	15	15071	14
4941	El Tesoro	54237	15	15071	14
4942	San Antonio Escobedo Norte	54239	15	15071	15
4943	Jilotepec De Molina Enriquez	54240	15	15045	14
4944	La Cruz De Dendho	54240	15	15045	4
4945	Vista Hermosa	54246	15	15045	4
4946	Magisterio Estatal	54246	15	15045	17
4947	Potrero Nuevo	54250	15	15045	15
4948	San Pablo Huantepec	54250	15	15045	14
4949	Ojo De Agua	54250	15	15045	15
4950	Coscomate Del Progreso	54253	15	15045	14
4951	Dexcani Alto	54253	15	15045	14
4952	Dexcani Bajo	54253	15	15045	15
4953	La Merced	54253	15	15045	4
4954	La Manzanilla (Tercera Manzana De Dexcani Bajo)	54253	15	15045	15
4955	El Huisache (Tercera Manzana De Dexcani Alto)	54253	15	15045	15
4956	Ejido De Coscomate Del Progreso	54253	15	15045	15
4957	Denjhi	54253	15	15045	15
4958	Doxhicho	54254	15	15045	14
4959	Ejido De Jilotepec	54254	15	15045	15
4960	Danxho	54254	15	15045	15
4961	Las Manzanas	54255	15	15045	14
4962	San Lorenzo Octeyuco	54255	15	15045	14
4963	Xhimojay	54255	15	15045	14
4964	El Durazno De Cuauhtemoc	54255	15	15045	14
4965	Magueycitos	54255	15	15045	15
4966	Octeyuco 2000	54255	15	15045	15
4967	El Magueyal	54255	15	15045	15
4968	Ejido De San Lorenzo Octeyuco	54255	15	15045	15
4969	El Barrete	54255	15	15045	15
4970	Xhixhata	54256	15	15045	14
4971	Agua Escondida	54256	15	15045	14
4972	Las Huertas	54256	15	15045	14
4973	Santa Martha De La Cruz	54256	15	15045	15
4974	Parque Industrial Jilotepec	54257	15	15045	20
4975	El Quichi	54257	15	15045	4
4976	Javier Barrios	54257	15	15045	4
4977	El Xhitey	54257	15	15045	15
4978	Bosque De Canalejas (Manzana Sexta Canalejas)	54260	15	15045	4
4979	Buenavista	54260	15	15045	14
4980	Canalejas	54260	15	15045	14
4981	Aldama	54263	15	15045	14
4982	El Rincon	54263	15	15045	15
4983	Teupan (Piedras Negras)	54263	15	15045	15
4984	Llano Grande	54263	15	15045	15
4985	La Huaracha	54263	15	15045	15
4986	El Saltillo	54264	15	15045	14
4987	El Saltillito (Calpulalpan Cuarta Manzana)	54265	15	15045	15
4988	Las Jaras (Calpulalpan Segunda Manzana)	54265	15	15045	15
4989	El Fresno	54265	15	15045	15
4990	Calpulalpan (Primera Manzana Centro)	54265	15	15045	14
4991	La Comunidad	54265	15	15045	14
4992	San Vicente (Calpulalpan Tercera Manzana)	54265	15	15045	15
4993	El Majuay	54265	15	15045	14
4994	San Martin Tuchicuitlapilco	54270	15	15045	14
4995	San Miguel De La Victoria	54270	15	15045	14
4996	Tecolapan	54270	15	15045	15
4997	El Rosal	54273	15	15045	14
4998	San Lorenzo Nenamicoyan	54273	15	15045	14
4999	Dedeni Dolores	54273	15	15045	15
5000	Mataxhi	54273	15	15045	15
5001	La Maqueda (Ejido De San Lorenzo Nenamicoyan)	54273	15	15045	15
5002	San Ignacio De Loyola (San Ignacio)	54273	15	15045	14
5003	San Juan Acazuchitlan (San Juanico)	54274	15	15045	14
5004	Santiago Oxthoc	54275	15	15045	14
5005	Emiliano Zapata	54275	15	15045	14
5006	El Durazno De Guerrero	54275	15	15045	14
5007	Ejido Acazuchitlan (Ejido San Juan Bautista)	54276	15	15045	15
5008	El Progreso	54280	15	15079	4
5009	El Ventorillo	54280	15	15079	4
5010	La Providencia	54280	15	15079	4
5011	Rancho Jesus Maria	54280	15	15079	4
5012	San Francisco Soyaniquilpan	54280	15	15079	14
5013	Loma Del Perdon	54280	15	15079	4
5014	El Atoron	54280	15	15079	4
5015	El Chiquinte	54280	15	15079	4
5016	El Capulin	54283	15	15079	14
5017	El Quinte	54283	15	15079	4
5018	San Agustin Buenavista	54284	15	15079	14
5019	El Divisadero Fresno (El Divisadero)	54285	15	15079	14
5020	El Divisadero De Zapata	54285	15	15079	14
5021	San Juan Del Cuervo (El Cuervo)	54285	15	15079	15
5022	Gavillero De Santa Ana	54285	15	15079	15
5023	San Isidro	54285	15	15079	4
5024	Ignacio Zaragoza (Zaragoza)	54290	15	15079	14
5025	La Goleta	54290	15	15079	15
5026	Santa Cruz (Ejido De Palos Altos)	54290	15	15079	15
5027	Quinta Manzana De San Jose Deguedo	54293	15	15079	15
5028	Vistahermosa (Vista Hermosa)	54294	15	15079	15
5029	Palos Altos	54295	15	15079	15
5030	San Jose Deguedo	54296	15	15079	14
5031	San Juan Daxthi	54297	15	15079	14
5032	Villa Del Carbon	54300	15	15112	14
5033	San Jeronimo Zacapexco	54310	15	15112	14
5034	La Capilla	54313	15	15112	14
5035	Palo Hueco (Kilometro 5)	54313	15	15112	15
5036	Loma De La Hacienda	54313	15	15112	15
5037	Bocanegra	54313	15	15112	15
5038	Los Dominguez	54313	15	15112	2
5039	Magisterial	54314	15	15112	10
5040	Los Gutierrez	54314	15	15112	2
5041	La Bellota	54314	15	15112	2
5042	Club Campestre Villa Del Actor	54314	15	15112	10
5043	Monte De Pena	54315	15	15112	14
5044	El Plan Villa	54315	15	15112	2
5045	La Canada	54320	15	15112	14
5046	San Salvador De La Laguna	54320	15	15112	14
5047	La Arrastradera	54320	15	15112	10
5048	La Cruz Y Carrizal	54324	15	15112	14
5049	Loma Alta Taxhimay	54324	15	15112	14
5050	El Arenal	54324	15	15112	15
5051	El Palomar	54324	15	15112	15
5052	Golondrinas	54325	15	15112	15
5053	San Luis Taxhimay	54325	15	15112	14
5054	San Luis Anahuac (Toriles)	54326	15	15112	14
5055	Las Moras	54326	15	15112	14
5056	Los Oratorios	54326	15	15112	15
5057	Xajay (Loma Del Xajay)	54326	15	15112	15
5058	La Escalera	54326	15	15112	16
5059	Potrero Largo (Villa Del Potrero)	54326	15	15112	15
5060	Santa Catarina	54327	15	15112	15
5061	Los Madronos	54327	15	15112	16
5062	Villa Del Carbon	54327	15	15112	10
5063	El Ocotal	54330	15	15112	14
5064	Llano De Zacapexco	54330	15	15112	14
5065	San Lucas	54330	15	15112	15
5066	Loma Alta	54333	15	15112	14
5067	San Martin Cachihuapan	54333	15	15112	14
5068	Loma De Don Juan	54333	15	15112	15
5069	Loma De Trojes	54333	15	15112	15
5070	Los Platitos (Colonia Los Platitos)	54333	15	15112	2
5071	La Cienega	54333	15	15112	4
5072	El Varal	54334	15	15112	15
5073	La Cruz Del Arenal	54334	15	15112	15
5074	La Centinela	54334	15	15112	15
5075	Molinitos (Comunidad De Los Molinitos)	54334	15	15112	14
5076	Piequexhimo	54334	15	15112	15
5077	Temanacoya (Barrio De Temanacoya)	54335	15	15112	15
5078	Santa Maria	54336	15	15112	14
5079	Los Barbechos	54337	15	15112	14
5080	San Isidro Del Bosque	54337	15	15112	14
5081	Las Vigas	54337	15	15112	15
5082	Los Rueda	54337	15	15112	15
5083	Pueblo Nuevo	54340	15	15112	14
5084	Los Arana	54345	15	15112	14
5085	La Esperanza	54346	15	15112	14
5086	El Cerrito	54346	15	15112	15
5087	El Aguila	54346	15	15112	15
5088	Llano Grande	54346	15	15112	15
5089	Chapa De Mota	54350	15	15026	14
5090	Macavaca (Santa Ana Macavaca)	54360	15	15026	15
5091	Barajas (Hacienda Vieja)	54360	15	15026	7
5092	Ventey	54360	15	15026	2
5093	El Chabacano	54360	15	15026	15
5094	Barajas	54363	15	15026	14
5095	Damate	54363	15	15026	14
5096	La Soledad (El Mogote)	54363	15	15026	2
5097	San Jose Ampabi	54364	15	15026	15
5098	San Francisco De Las Tablas	54364	15	15026	14
5099	Las Animas	54364	15	15026	14
5100	Xhone	54365	15	15026	2
5101	Venu	54365	15	15026	2
5102	La Loma	54365	15	15026	15
5103	Mefi	54366	15	15026	2
5104	Santa Maria	54367	15	15026	15
5105	Xhote	54367	15	15026	15
5106	Tenjay	54373	15	15026	15
5107	Los Limones	54373	15	15026	15
5108	La Palma	54374	15	15026	15
5109	La Concepcion	54374	15	15026	2
5110	Cadenqui	54375	15	15026	14
5111	El Salto	54375	15	15026	2
5112	La Alameda (Las Lajas)	54375	15	15026	2
5113	Dhalle (Ejido De Dongu)	54380	15	15026	15
5114	Santa Elena	54380	15	15026	14
5115	Danxho	54380	15	15026	2
5116	La Ladera	54383	15	15026	2
5117	La Esperanza	54384	15	15026	14
5118	Dongu	54385	15	15026	14
5119	San Felipe Coamango	54385	15	15026	14
5120	San Juan Tuxtepec	54386	15	15026	14
5121	San Gabriel	54386	15	15026	14
5122	El Puerto	54386	15	15026	14
5123	El Quinte	54387	15	15026	14
5124	San Felipe Coamango	54387	15	15026	7
5125	Benito Juarez 1A. Seccion (Cabecera Municipal)	54400	15	15060	4
5126	Barron	54402	15	15060	14
5127	Benito Juarez	54405	15	15060	4
5128	Ampliacion El Rosario	54407	15	15060	4
5129	Libertad 1A. Seccion	54407	15	15060	4
5130	Libertad 2A Seccion	54407	15	15060	4
5131	Aquiles Cordova Moran	54407	15	15060	4
5132	Jorge Jimenez Cantu	54408	15	15060	4
5133	Independencia 1A. Seccion	54409	15	15060	4
5134	Independencia 2A. Seccion	54409	15	15060	4
5135	San Marcos	54409	15	15060	10
5136	Torres Peregrina	54409	15	15060	10
5137	El Globo	54410	15	15060	10
5138	Cinco De Febrero	54413	15	15060	4
5139	Guadalupe San Ildefonso	54413	15	15060	4
5140	San Juan	54413	15	15060	4
5141	Buenavista	54414	15	15060	4
5142	Vista Hermosa 1A. Seccion	54414	15	15060	4
5143	Vista Hermosa 2A. Seccion	54414	15	15060	4
5144	Ampliacion Vista Hermosa	54414	15	15060	4
5145	Rinconada Lago De Guadalupe	54416	15	15060	10
5146	Santa Anita La Bolsa	54416	15	15060	4
5147	Cantaros Iii	54416	15	15060	10
5148	Cumbres	54416	15	15060	10
5149	Azotlan Parte Alta	54417	15	15060	4
5150	Lomas De Guadalupe	54417	15	15060	4
5151	Azotlan Parte Baja	54417	15	15060	4
5152	Los Manantiales	54420	15	15060	10
5153	San Miguel Hila	54424	15	15060	14
5154	Vicente Guerrero 2A. Seccion	54425	15	15060	4
5155	Vicente Guerrero 1A. Seccion	54425	15	15060	4
5156	Vicente Guerrero Barron	54426	15	15060	4
5157	San Jose Los Barbechos (Los Barbechos)	54430	15	15060	4
5158	Quinto Barrio (Ejido Cahuacan)	54430	15	15060	4
5159	Miranda	54430	15	15060	4
5160	Puentecillas Cahuacan	54430	15	15060	4
5161	Santa Maria Magdalena Cahuacan	54430	15	15060	14
5162	Guadalupe	54430	15	15060	2
5163	Loma De Chapultepec	54430	15	15060	2
5164	Hidalgo	54434	15	15060	4
5165	Ignacio Capetillo	54434	15	15060	4
5166	Santa Anita	54434	15	15060	4
5167	Llano Grande Atzacaputzaltongo	54435	15	15060	4
5168	El Trafico	54435	15	15060	4
5169	Himno Nacional	54435	15	15060	4
5170	Veintidos De Febrero	54435	15	15060	4
5171	Ciudad Campestre	54435	15	15060	10
5172	Transfiguracion	54439	15	15060	14
5173	La Estancia	54439	15	15060	2
5174	San Jose	54440	15	15060	4
5175	San Francisco Magu	54440	15	15060	14
5176	San Juan De Las Tablas	54447	15	15060	14
5177	Puerto Magu	54448	15	15060	14
5178	De La Luz	54448	15	15060	2
5179	El Mirador	54448	15	15060	4
5180	El Esclavo	54448	15	15060	4
5181	Pueblo Nuevo	54448	15	15060	2
5182	Bosques De San Nicolas	54449	15	15060	10
5183	San Jose El Vidrio	54449	15	15060	14
5184	San Miguel	54449	15	15060	4
5185	Loma De Guadalupe (La Biznaga)	54449	15	15060	2
5186	Morelos	54455	15	15060	4
5187	Loma De San Jose	54455	15	15060	10
5188	Ignacio Zaragoza	54457	15	15060	4
5189	El Gavillero	54459	15	15060	4
5190	Loma Larga	54459	15	15060	4
5191	Progreso Industrial	54460	15	15060	14
5192	Caja De Agua	54460	15	15060	4
5193	"Y" Griega	54460	15	15060	4
5194	La Concepcion	54460	15	15060	4
5195	Los Tubos	54460	15	15060	4
5196	Joya Del Tejocote	54460	15	15060	4
5197	San Pablo De La Cruz	54460	15	15060	4
5198	Villas Del Bosque	54460	15	15060	10
5199	Loma Del Rio	54463	15	15060	10
5200	Llano Grande (Nuevo Ejido)	54463	15	15060	4
5201	El Tanque	54463	15	15060	2
5202	La Concepcion (El Escobal)	54464	15	15060	15
5203	San Juan Tlihuaca	54466	15	15060	4
5204	Paseo De San Carlos	54466	15	15060	10
5205	San Carlos	54466	15	15060	10
5206	Cantaros I	54466	15	15060	10
5207	Cantaros Ii	54466	15	15060	10
5208	Fuentes De San Jose	54466	15	15060	6
5209	Unidad Magisterial	54466	15	15060	17
5210	Elsa Cordova Moran	54467	15	15060	4
5211	Arcoiris	54467	15	15060	10
5212	Francisco I. Madero 1A. Seccion	54467	15	15060	4
5213	Francisco I. Madero Seccion 20	54467	15	15060	4
5214	Mirador Del Conde	54467	15	15060	17
5215	Benito Juarez Barron	54469	15	15060	4
5216	San Ildefonso	54470	15	15060	14
5217	Campestre Liberacion	54473	15	15060	4
5218	Francisco Sarabia 1A. Seccion	54473	15	15060	4
8187	San Juan	56905	15	15009	2
5219	Bulevares Del Lago	54473	15	15060	10
5220	Francisco Sarabia 2A. Seccion	54473	15	15060	4
5221	Granjas De Guadalupe 1A. Seccion	54474	15	15060	4
5222	Clara Cordova Moran	54474	15	15060	4
5223	Vista Verde	54474	15	15060	10
5224	Ampliacion Granjas De Guadalupe	54474	15	15060	4
5225	La Colmena	54475	15	15060	14
5226	Loma De La Cruz 1A. Seccion	54475	15	15060	4
5227	Hacienda Santo Tomas	54476	15	15060	10
5228	Lomas Del Lago	54476	15	15060	4
5229	Sitio 217	54476	15	15060	17
5230	Bosques De La Colmena	54476	15	15060	4
5231	Pueblo Viejo	54476	15	15060	4
5232	Ricardo Flores Magon	54476	15	15060	4
5233	Colonial Del Lago	54476	15	15060	10
5234	San Isidro La Paz 1A. Seccion	54477	15	15060	4
5235	San Isidro La Paz 2A. Seccion	54477	15	15060	4
5236	San Isidro La Paz 3A. Seccion	54477	15	15060	4
5237	Tlazala De Fabela	54480	15	15038	14
5238	Tlazala	54480	15	15038	4
5239	Laureles	54483	15	15038	4
5240	Miraflores	54484	15	15038	4
5241	La Palma	54485	15	15038	4
5242	Aurora	54486	15	15038	4
5243	Endeguido	54487	15	15038	15
5244	Presa Iturbide	54488	15	15038	15
5245	Las Palomas (Los Tachos)	54489	15	15038	15
5246	Miraflores	54490	15	15038	7
5247	Palma (Ejido San Francisco)	54493	15	15038	7
5248	Los Jarros	54494	15	15038	7
5249	Canada De Onofres	54495	15	15038	7
5250	La Cruz	54570	15	15046	15
5251	Espiritu Santo	54570	15	15046	14
5252	San Luis Ayucan	54570	15	15046	14
5253	Santa Ana Jilotzingo	54570	15	15046	14
5254	Santa Maria Mazatla	54570	15	15046	14
5255	Endonica	54570	15	15046	2
5256	Ensido	54570	15	15046	2
5257	Monfi	54570	15	15046	2
5258	La Cuesta	54570	15	15046	2
5259	San Miguel Tecpan	54571	15	15046	14
5260	Doditay	54573	15	15046	15
5261	Quishiguada	54573	15	15046	15
5262	San Jose De Las Manzanas	54574	15	15046	15
5263	Dangu	54575	15	15046	14
5264	La Cuesta De Xinte	54576	15	15046	15
5265	San Mateo Xoloc	54600	15	15095	14
5266	Tepotzotlan Centro	54600	15	15095	4
5267	San Martin	54600	15	15095	2
5268	San Jose	54602	15	15095	2
5269	El Refugio	54602	15	15095	2
5270	Guadalupe	54602	15	15095	2
5271	La Palmita	54602	15	15095	4
5272	El Tejocote	54602	15	15095	15
5273	Capula	54603	15	15095	2
5274	Ejido Santiago	54604	15	15095	4
5275	Santa Cruz	54604	15	15095	14
5276	Texcacoa	54605	15	15095	2
5277	Tlacateco	54605	15	15095	2
5278	Villas Del Convento	54605	15	15095	10
5279	Parque Industrial Cedros	54605	15	15095	20
5280	Ricardo Flores Magon	54607	15	15095	4
5281	San Jose La Teja	54607	15	15095	9
5282	Loma Bonita	54607	15	15095	4
5283	Ampliacion Los Potros (Tres Piedras)	54607	15	15095	4
5284	El Arroyo	54607	15	15095	16
5285	La Lumbrera	54607	15	15095	4
5286	Los Alamos	54608	15	15095	10
5287	Paseo Los Virreyes	54608	15	15095	10
5288	Industrial El Trebol	54610	15	15095	10
5289	Puente Grande	54610	15	15095	4
5290	Parque Industrial El Convento	54610	15	15095	20
5291	Reserva Ecologica Xochitla	54610	15	15095	8
5292	El Trebol	54614	15	15095	17
5293	La Tecla	54615	15	15095	2
5294	Lumbrera Ii	54615	15	15095	4
5295	Axotlan Ii	54615	15	15095	4
5296	San Sebastian	54615	15	15095	4
5297	Arboleda	54616	15	15095	6
5298	Las Animas	54616	15	15095	2
5299	Los Dolores (Ex-Hacienda Los Dolores)	54640	15	15095	4
5300	El Gavillero	54640	15	15095	4
5301	Arcos Del Sitio	54645	15	15095	4
5302	Santiago El Alto	54650	15	15095	7
5303	Tierras Blancas Del Sur	54650	15	15095	4
5304	Canada De Cisneros	54650	15	15095	14
5305	Santiago Cuautlalpan Centro	54650	15	15095	4
5306	Club Virreyes	54650	15	15095	10
5307	El Mirador	54650	15	15095	10
5308	Granjas Hogar Y Petrohuertos Delegacion	54650	15	15095	10
5309	De La Luz	54650	15	15095	2
5310	San Vicente	54650	15	15095	2
5311	Santiago	54650	15	15095	2
5312	Hacienda La Concepcion	54650	15	15095	10
5313	Titini	54650	15	15095	2
5314	La Luz	54650	15	15095	2
5315	San Jose	54650	15	15095	2
5316	Santa Rita	54650	15	15095	2
5317	San Bartolo	54650	15	15095	2
5318	Lanzarote	54650	15	15095	9
5319	Hacienda La Concepcion (Ex-Rancho La Joya)	54650	15	15095	10
5320	Las Lechuguillas	54650	15	15095	2
5321	La Concepcion	54655	15	15095	2
5322	El Jaguey	54655	15	15095	4
5323	La Pedrera (La Mina)	54655	15	15095	4
5324	El Puerto De Los Huizaches	54655	15	15095	4
5325	San Miguel Canadas	54656	15	15095	14
5326	Las Cabanas	54658	15	15095	10
5327	Coyotepec	54660	15	15023	14
5328	La Renda	54665	15	15023	15
5329	La Planada	54665	15	15023	2
5330	Santa Barbara	54665	15	15023	2
5331	Reyes	54665	15	15023	2
5332	Caltenco	54665	15	15023	2
5333	El Gavillero (Barrio Caltenco)	54665	15	15023	7
5334	Cimapan	54666	15	15023	2
5335	Ixtapacalco	54666	15	15023	2
5336	San Francisco	54666	15	15023	2
5337	Acoacalco	54667	15	15023	2
5338	Chautonco	54667	15	15023	2
5339	Santiago	54667	15	15023	2
5340	La Bolsa	54667	15	15023	4
5341	Lomas De Guadalupe	54668	15	15023	4
5342	Pueblo Nuevo	54668	15	15023	2
5343	San Juan	54668	15	15023	2
5344	Huehuetoca	54680	15	15035	14
5345	San Bartolo	54683	15	15035	14
5346	San Pedro Xalpa	54683	15	15035	14
5347	Ex-Hacienda De Xalpa	54683	15	15035	10
5348	Puente Grande	54684	15	15035	14
5349	Jardines De Huehuetoca	54684	15	15035	10
5350	Real De Huehuetoca	54684	15	15035	10
5351	Paseos Del Prado	54685	15	15035	10
5352	Salitrillo	54685	15	15035	14
5353	La Canada	54685	15	15035	2
5354	Casa Nueva	54685	15	15035	10
5355	Portal Del Sol	54685	15	15035	10
5356	Arboledas De Huehuetoca	54685	15	15035	10
5357	Huehuetoca Del Maurel	54685	15	15035	10
5358	Galaxia Huehuetoca	54685	15	15035	10
5359	Parque Industrial O Donnell Intermodal Huehuetoca	54687	15	15035	20
5360	Santa Maria	54687	15	15035	14
5361	Barranca Prieta	54687	15	15035	2
5362	Hacienda Las Misiones	54687	15	15035	6
5363	El Sitio (Ejido De Jalpa)	54690	15	15035	7
5364	San Miguel De Los Jagueyes	54693	15	15035	14
5365	Urbi Villa Del Rey	54693	15	15035	6
5366	Privadas Del Valle	54693	15	15035	10
5367	Santa Teresa	54694	15	15035	6
5368	La Guadalupana Bicentenario Huehuetoca	54694	15	15035	4
5369	El Dorado Huehuetoca	54696	15	15035	10
5370	Citara	54696	15	15035	10
5371	Loma Bonita	54697	15	15035	2
5372	Jorobas	54697	15	15035	2
5373	Campo Militar San Miguel Jagueyes	54697	15	15035	19
5374	Lumbrera 13	54697	15	15035	2
5375	Lumbrera 14 A	54697	15	15035	2
5376	Cuautitlan Izcalli Centro Urbano	54700	15	15121	4
5377	Elite Plaza	54700	15	15121	17
5378	El Cerrito	54710	15	15121	4
5379	Las Tinajas	54710	15	15121	4
5380	Prados De Cuautitlan	54710	15	15121	10
5381	Bellavista	54710	15	15121	4
5382	San Jose Buenavista	54710	15	15121	4
5383	El Rosario	54710	15	15121	14
5384	San Jose Huilango	54710	15	15121	14
5385	San Pablo De Los Gallos	54710	15	15121	4
5386	Santa Maria Tianguistengo	54710	15	15121	14
5387	Lomas De Los Angeles	54710	15	15121	4
5388	Ejido Santa Maria Tianguistengo	54710	15	15121	4
5389	La Era	54710	15	15121	17
5390	Ejido Santiago Cuautlalpan	54710	15	15121	4
5391	Bosques De Xhala	54712	15	15121	4
5392	San Mateo Ixtacalco Fraccion La Capilla	54712	15	15121	4
5393	Las Animas	54712	15	15121	4
5394	San Lorenzo Rio Tenco	54713	15	15121	14
5395	San Mateo Ixtacalco	54713	15	15121	14
5396	Santa Barbara	54713	15	15121	14
5397	El Sabino	54713	15	15121	4
5398	El Socorro	54714	15	15121	4
5399	San Sebastian Xhala	54714	15	15121	14
5400	Parque Industrial Xhala	54714	15	15121	20
5401	Adolfo Lopez Mateos	54715	15	15121	17
5402	Bosques De La Hacienda 1A Seccion	54715	15	15121	10
5403	Valle De La Hacienda	54715	15	15121	10
5404	Ex-Hacienda San Miguel	54715	15	15121	10
5405	Jardines De San Miguel	54715	15	15121	10
5406	Cofradia De San Miguel	54715	15	15121	10
5407	Cofradia Ii	54715	15	15121	10
5408	Arboledas De San Miguel	54715	15	15121	10
5409	Bosques De La Hacienda 3A Seccion	54715	15	15121	17
5410	Bosques De La Hacienda 2A Seccion	54715	15	15121	10
5411	Cofradia Iii	54715	15	15121	10
5412	Cofradia Iv	54715	15	15121	10
5413	Rinconada Cuautitlan	54715	15	15121	10
5414	Jardines De San Miguel Lll	54715	15	15121	17
5415	Residencial La Luz	54716	15	15121	10
5416	Parque Industrial La Luz	54716	15	15121	20
5417	Claustros De San Miguel	54719	15	15121	10
5418	Paseos De Izcalli	54719	15	15121	10
5419	Paseos Del Encanto	54719	15	15121	4
5420	Urbi Quinta Montecarlo	54719	15	15121	10
5421	Axotlan	54719	15	15121	14
5422	Infonavit Norte	54720	15	15121	17
5423	Seccion Parques	54720	15	15121	10
5424	Jardines De La Hacienda Sur	54720	15	15121	10
5425	La Piedad	54720	15	15121	4
5426	Ctm Nr1 Nucleos	54720	15	15121	17
5427	Infonavit Norte Consorcio	54720	15	15121	17
5428	Ferrocarrilera	54720	15	15121	17
5429	Mexico	54720	15	15121	17
5430	La Piedad	54720	15	15121	17
5431	Lomas De San Francisco Tepojaco	54720	15	15121	10
5432	Viveros Ii	54720	15	15121	17
5433	Del Rio	54720	15	15121	17
5434	San Marcos Cuamatla	54720	15	15121	4
5435	La Aurora	54725	15	15121	4
5436	Las Auroritas	54725	15	15121	4
5437	San Antonio	54725	15	15121	17
5438	Rinconada San Miguel	54725	15	15121	10
5439	Jardines De La Hacienda Norte	54729	15	15121	10
5440	San Juan Atlamica	54729	15	15121	14
5441	San Isidro	54730	15	15121	4
5442	Arcos De La Hacienda	54730	15	15121	10
5443	Complejo Industrial Cuamatla	54730	15	15121	20
5444	Rincon Colonial	54730	15	15121	10
5445	Ejidos De San Isidro	54730	15	15121	4
5446	El Cerrito	54730	15	15121	17
5447	Parque Industrial Cuamatla	54730	15	15121	20
8188	Tepollo	56905	15	15009	2
5448	Parque Industrial La Joya	54730	15	15121	20
5449	Atlanta	54740	15	15121	10
5450	Cumbria	54740	15	15121	10
5451	Ensuenos	54740	15	15121	10
5452	La Perla	54740	15	15121	4
5453	Residencial Los Lirios	54740	15	15121	17
5454	Santa Rosa De Lima	54740	15	15121	4
5455	Urbi Hacienda Balboa	54740	15	15121	10
5456	Fuentes Del Tepeyac	54743	15	15121	10
5457	Colonial Taxco	54743	15	15121	10
5458	Tulipanes	54743	15	15121	17
5459	Fidel Velazquez	54743	15	15121	17
5460	Francisco Villa	54743	15	15121	4
5461	Plaza Dorada	54743	15	15121	17
5462	Santa Maria Guadalupe Las Torres	54743	15	15121	4
5463	Valle De San Lucas	54743	15	15121	4
5464	Santiago Tepalcapa	54743	15	15121	14
5465	Infonavit Centro	54743	15	15121	17
5466	Infonavit Tepalcapa	54743	15	15121	17
5467	Campo 1	54743	15	15121	17
5468	Colinas Del Lago	54744	15	15121	10
5469	Nopaltepec	54744	15	15121	17
5470	Jorge Jimenez Cantu	54744	15	15121	4
5471	La Joyita	54744	15	15121	4
5472	Valle De Las Flores	54744	15	15121	4
5473	Los Ailes	54745	15	15121	4
5474	Ejido De Guadalupe	54745	15	15121	4
5475	San Francisco Tepojaco	54745	15	15121	14
5476	Los Pinos	54745	15	15121	4
5477	La Conasupo	54745	15	15121	10
5478	Arcos Del Alba	54750	15	15121	10
5479	Jardines Del Alba	54750	15	15121	10
5480	Las Conchitas	54750	15	15121	4
5481	Generalisimo Jose Maria Morelos Y Pavon Seccion Norte	54750	15	15121	17
5482	Generalisimo Jose Maria Morelos Y Pavon Seccion Sur	54750	15	15121	17
5483	Residencial Bosques Del Alba	54753	15	15121	17
5484	Joyas Del Alba	54753	15	15121	10
5485	Bosques Del Alba I	54753	15	15121	17
5486	Luis Echeverria	54753	15	15121	4
5487	Fuentes Del Bosque	54753	15	15121	10
5488	Bosques Del Alba Ii	54753	15	15121	17
5489	Loma Bonita	54759	15	15121	4
5490	Bosques De Morelos	54760	15	15121	4
5491	Lago De Guadalupe	54760	15	15121	10
5492	Plan De Guadalupe	54760	15	15121	4
5493	Tres De Mayo	54760	15	15121	4
5494	Rincon Del Bosque	54760	15	15121	10
5495	La Presita	54763	15	15121	4
5496	Ampliacion Ejidal San Isidro	54763	15	15121	4
5497	Infonavit Sur "Ninos Heroes"	54763	15	15121	17
5498	Ejidal San Isidro	54763	15	15121	4
5499	San Martin Tepetlixpa	54763	15	15121	14
5500	Unidad Civica Bacardi	54763	15	15121	10
5501	Los Pajaros	54763	15	15121	17
5502	Las Gaviotas	54763	15	15121	17
5503	Villas Del Sol	54763	15	15121	10
5504	Residencial La Joya	54763	15	15121	10
5505	Las Mariposas	54763	15	15121	17
5506	Las Huertas	54763	15	15121	17
5507	San Martin Obispo O Tepetlixpan	54763	15	15121	7
5508	Tres Picos	54763	15	15121	4
5509	Santa Maria De Guadalupe La Quebrada	54764	15	15121	4
5510	Lomas Del Bosque	54765	15	15121	4
5511	Mirador Santa Rosa	54765	15	15121	4
5512	El Tikal	54765	15	15121	4
5513	Bosques Del Lago	54766	15	15121	10
5514	Campestre Del Lago	54766	15	15121	10
5515	Granjas Lomas De Guadalupe	54767	15	15121	4
5516	Hacienda Del Parque	54769	15	15121	10
5517	La Quebrada Centro	54769	15	15121	10
5518	La Quebrada Ampliacion	54769	15	15121	10
5519	Valle Esmeralda	54769	15	15121	17
5520	Paseo De Los Jardines	54769	15	15121	17
5521	Cumbre Norte	54769	15	15121	17
5522	Torres Algibe	54769	15	15121	10
5523	Villas Del Perinorte	54769	15	15121	17
5524	Bosques Del Perinorte	54769	15	15121	17
5525	Parque Industrial San Martin Obispo	54769	15	15121	20
5526	Tlatilco	54770	15	15091	2
5527	Tlatenco	54770	15	15091	2
5528	Misiones Teoloyucan	54770	15	15091	10
5529	Villas Teoloyucan	54770	15	15091	10
5530	Hacienda Beatriz	54770	15	15091	10
5531	Analco	54783	15	15091	2
5532	San Juan	54783	15	15091	2
5533	Santa Maria Caliacac	54783	15	15091	2
5534	Santo Tomas	54783	15	15091	2
5535	Tepanquiahuac	54783	15	15091	2
5536	Fresno 2000	54783	15	15091	10
5537	Santa Cruz	54783	15	15091	2
5538	La Providencia	54783	15	15091	10
5539	Santo Tomas	54783	15	15091	4
5540	San Bartolo	54784	15	15091	2
5541	Santiago	54784	15	15091	2
5542	Atzacoalco	54784	15	15091	2
5543	Sagitario	54784	15	15091	10
5544	San Jose	54785	15	15091	4
5545	Los Olivos	54785	15	15091	10
5546	Ex-Hacienda San Jose Puente Grande	54785	15	15091	4
5547	La Victoria	54785	15	15091	4
5548	Cuaxoxoca	54786	15	15091	2
5549	Santa Cruz Del Monte	54786	15	15091	4
5550	Zimapan	54786	15	15091	2
5551	San Sebastian	54786	15	15091	2
5552	Acolco	54786	15	15091	2
5553	Axalpa	54786	15	15091	2
5554	La Era	54786	15	15091	4
5555	Guadalupe	54786	15	15091	4
5556	Cuautitlan Centro	54800	15	15024	4
5557	Los Morales 1A Seccion	54800	15	15024	10
5558	Paseo De Santa Maria	54800	15	15024	10
5559	Romita	54800	15	15024	4
5560	San Juan	54800	15	15024	10
5561	El Nopalito	54800	15	15024	2
5562	Misiones Ii	54800	15	15024	10
5563	Hacienda De Cuautitlan	54803	15	15024	10
5564	Joyas De Cuautitlan	54803	15	15024	10
5565	La Alborada	54803	15	15024	10
5566	Tecoac-Monales	54804	15	15024	2
5567	Ejidos De Guadalupe	54805	15	15024	4
5568	El Huerto	54807	15	15024	2
5569	San Francisco Cascantitla	54807	15	15024	10
5570	Paseos De Cuautitlan	54807	15	15024	10
5571	Villa Maria (Ejido Villa Maria)	54820	15	15024	16
5572	El Tejado	54820	15	15024	7
5573	El Mecate	54820	15	15024	16
5574	La Garita	54820	15	15024	16
5575	Cantarranas	54820	15	15024	16
5576	Las Palomas	54820	15	15024	16
5577	Venecia	54820	15	15024	4
5578	Villa Maria	54820	15	15024	16
5579	La Arboleda	54830	15	15024	10
5580	El Machero	54830	15	15024	7
5581	Parque San Mateo (Hacienda San Mateo)	54830	15	15024	10
5582	El Mirador	54831	15	15024	4
5583	Santa Maria Huecatitla	54831	15	15024	14
5584	Santa Barbara	54831	15	15024	7
5585	Macolo	54831	15	15024	4
5586	San Jose Puente Grande	54834	15	15024	4
5587	La Toscana	54840	15	15024	10
5588	Villas Xaltipa	54840	15	15024	10
5589	San Mateo Ixtacalco	54840	15	15024	14
5590	El Carmen	54840	15	15024	2
5591	San Roque	54840	15	15024	4
5592	Dos Rios Segunda Seccion	54840	15	15024	4
5593	Juan Diego	54840	15	15024	10
5594	Los Morales 2A Seccion	54840	15	15024	10
5595	La Laguna	54840	15	15024	4
5596	La Guadalupana	54840	15	15024	10
5597	Galaxia Cuautitlan	54840	15	15024	10
5598	El Tejocote	54850	15	15024	4
5599	Dos Rios Primera Seccion	54850	15	15024	4
5600	Villas Xaltipa Ii	54850	15	15024	10
5601	La Trinidad	54850	15	15024	14
5602	Rancho Santa Elena	54850	15	15024	10
5603	Paseos Del Bosque	54850	15	15024	10
5604	Real De San Fernando	54850	15	15024	10
5605	Tizoc	54855	15	15024	10
5606	Villas De Cuautitlan	54857	15	15024	10
5607	Villas Olivo	54857	15	15024	10
5608	Cebadales Primera Seccion	54858	15	15024	17
5609	San Mateo Ixtacalco Fraccion Tlaxculpas	54860	15	15024	7
5610	El Paraiso	54870	15	15024	17
5611	Lazaro Cardenas	54870	15	15024	4
5612	San Blas I	54870	15	15024	10
5613	San Blas Ii	54870	15	15024	10
5614	San Jose Milla	54870	15	15024	2
5615	Santa Ana Tlaltepan	54870	15	15024	2
5616	Misiones I	54870	15	15024	10
5617	Rancho San Blas	54870	15	15024	10
5618	Foresta Residencial	54875	15	15024	10
5619	Cristal	54875	15	15024	10
5620	Mayorazgos	54875	15	15024	10
5621	Las Patricias I Y Ii	54875	15	15024	10
5622	Los Olivos	54875	15	15024	10
5623	El Paraiso Fovissste	54877	15	15024	17
5624	El Infiernillo	54878	15	15024	4
5625	El Cerrito	54879	15	15024	4
5626	El Partidor	54879	15	15024	4
5627	La Palma	54879	15	15024	4
5628	Loma Bonita	54879	15	15024	4
5629	Nueva Espanita	54879	15	15024	4
5630	Villa Jardin	54879	15	15024	10
5631	Puente Jabonero	54879	15	15024	2
5632	Necapa	54879	15	15024	4
5633	Rancho El Banadero	54880	15	15053	15
5634	Torresco	54880	15	15053	2
5635	Melchor Ocampo Centro	54880	15	15053	4
5636	San Isidro	54880	15	15053	2
5637	San Antonio	54880	15	15053	2
5638	Educacion	54880	15	15053	4
5639	Xacopinca	54880	15	15053	4
5640	El Mirador	54880	15	15053	4
5641	Senor De Los Milagros	54884	15	15053	2
5642	Tepetongo	54884	15	15053	2
5643	Revolucionaria	54890	15	15053	4
5644	Xochimiquia	54890	15	15053	4
5645	Bicentenario	54890	15	15053	4
5646	Villas Del Fresno	54890	15	15053	10
5647	La Palma De Visitacion	54890	15	15053	16
5648	Alamos Iii	54890	15	15053	10
5649	Visitacion	54890	15	15053	14
5650	San Francisco Tenopalco	54890	15	15053	14
5651	Los Alamos	54890	15	15053	10
5652	2 De Septiembre	54890	15	15053	4
5653	Canaditas	54890	15	15053	4
5654	Lomas De Tenopalco	54890	15	15053	4
5655	La Canada	54890	15	15053	4
5656	La Florida	54890	15	15053	4
5657	Los Alamos Ii	54890	15	15053	10
5658	Belem	54900	15	15109	2
5659	La Concepcion	54900	15	15109	2
5660	Los Reyes	54900	15	15109	2
5661	Nativitas	54900	15	15109	2
5662	San Bartolo	54900	15	15109	2
5663	San Juan	54900	15	15109	2
5664	Santiaguito	54900	15	15109	2
5665	Tultitlan De Mariano Escobedo Centro	54900	15	15109	4
5666	Residencial Los Reyes	54900	15	15109	5
5667	Rincon Colonial	54900	15	15109	5
5668	Universidad Politecnica Del Valle De Mexico	54910	15	15109	8
5669	Ejido La Reyna (La Reyna)	54910	15	15109	4
5670	Fuentes Del Valle	54910	15	15109	10
5671	Villas De San Jose	54910	15	15109	10
5672	Villa Esmeralda	54910	15	15109	4
5673	Los Agaves Tultitlan	54910	15	15109	5
5674	Los Portales	54910	15	15109	10
5675	Ex Hacienda Casco La Mariscala	54910	15	15109	10
5676	La Ponderosa	54910	15	15109	10
5677	Jardines De Tultitlan	54910	15	15109	5
5678	Central De Abastos	54910	15	15109	18
8189	Nestor Soriano	56905	15	15009	4
5679	Privada San Marcos	54913	15	15109	5
5680	Cocem	54913	15	15109	10
5681	Residencial Sol De Tultitlan	54913	15	15109	5
5682	Recursos Hidraulicos	54913	15	15109	4
5683	Villas Jardin	54913	15	15109	5
5684	Bosques De Tultitlan	54913	15	15109	5
5685	Quinta El Angel	54913	15	15109	17
5686	Ampliacion Cocem	54913	15	15109	5
5687	Unidad Electricistas	54914	15	15109	5
5688	Independencia	54915	15	15109	4
5689	El Obelisco	54915	15	15109	5
5690	Independencia	54915	15	15109	20
5691	Los Reyes	54915	15	15109	4
5692	Porto Alegre	54915	15	15109	5
5693	Lazaro Cardenas (Zona Hornos)	54916	15	15109	4
5694	Parque Industrial Cartagena	54918	15	15109	20
5695	Parque Industrial Tultitlan	54918	15	15109	20
5696	El Cueyamil	54918	15	15109	4
5697	Hogares De Castera	54920	15	15109	5
5698	Jardines De Los Claustros Iii	54920	15	15109	10
5699	San Pablo Castera	54920	15	15109	10
5700	Las Llanuras	54924	15	15109	10
5701	El Kiosco	54924	15	15109	5
5702	Conjunto Cristal	54924	15	15109	5
5703	Lote 104 (Tehuantepec)	54924	15	15109	5
5704	Hacienda San Pablo	54925	15	15109	10
5705	Prados Seccion B	54925	15	15109	6
5706	Las Estepas	54926	15	15109	10
5707	Lote 55 (Los Tejados)	54926	15	15109	5
5708	Sustitucion Arista	54926	15	15109	17
5709	Los Agaves (Lote 71)	54926	15	15109	5
5710	Galaxias Tultitlan	54926	15	15109	10
5711	Las Tortolas	54927	15	15109	10
5712	Mariano Escobedo (Los Faroles)	54927	15	15109	17
5713	Hogares De Castera Lote 73	54927	15	15109	4
5714	Lote 41 (El Carmen)	54927	15	15109	5
5715	Emilio Chuayffet Chemor	54927	15	15109	4
5716	Alborada I	54929	15	15109	10
5717	La Alborada Vallas	54929	15	15109	17
5718	Nuevo Infonavit	54929	15	15109	17
5719	Unidad Morelos 3Ra. Seccion Infonavit	54929	15	15109	10
5720	El Crepusculo (Lote 12)	54929	15	15109	5
5721	Villas Loreto	54929	15	15109	5
5722	Jardines De Los Claustros Vi	54929	15	15109	10
5723	Fraccion Lote 77	54930	15	15109	10
5724	Granjas San Pablo	54930	15	15109	10
5725	Izcalli Rinconada	54930	15	15109	10
5726	Jardines De Los Claustros Iv	54930	15	15109	10
5727	Jardines De Los Claustros V	54930	15	15109	10
5728	La Granja	54930	15	15109	17
5729	Llanura Verde	54930	15	15109	5
5730	Pensamientos	54930	15	15109	17
5731	San Pablo De Las Salinas	54930	15	15109	17
5732	San Pablo De Las Salinas	54930	15	15109	14
5733	Solidaridad Social (Lote 105)	54930	15	15109	10
5734	Unidad Morelos 2Da. Seccion	54930	15	15109	10
5735	Lote 92 (Las Rosas)	54930	15	15109	5
5736	La Granja Ctm	54930	15	15109	17
5737	Privada Los Prados	54930	15	15109	5
5738	Solar San Pablo	54930	15	15109	5
5739	Quintas San Pablo	54930	15	15109	5
5740	San Pablo	54930	15	15109	6
5741	Lomas De San Pablo	54930	15	15109	4
5742	Conjunto Habitacional Magnolias (Lote 117-B)	54932	15	15109	17
5743	Conjunto Fortuna	54932	15	15109	5
5744	Immex Ii	54932	15	15109	10
5745	Isidro Fabela	54932	15	15109	5
5746	Magnolias 2000	54932	15	15109	10
5747	Lote 105 (Ebano)	54932	15	15109	5
5748	Villas De San Pablo	54932	15	15109	5
5749	Residencial Magnolias	54932	15	15109	10
5750	San Pablo Iii-B	54932	15	15109	5
5751	San Pablo Iii-A	54932	15	15109	17
5752	Residencial San Pablo Ii	54932	15	15109	17
5753	Villas San Pablo (Lote 117 Sur)	54932	15	15109	5
5754	Azul Cielo	54933	15	15109	5
5755	Coyoli Martinez	54933	15	15109	5
5756	Izcalli San Pablo	54933	15	15109	10
5757	Jardines De San Pablo	54933	15	15109	17
5758	Parque San Pablo	54933	15	15109	5
5759	Verde Claro	54933	15	15109	5
5760	Lote 93 (Amalia)	54933	15	15109	5
5761	El Campanario	54933	15	15109	5
5762	Plaza Jardines	54933	15	15109	18
5763	Residencial La Esperanza	54933	15	15109	5
5764	El Rocio	54934	15	15109	5
5765	Gustavo Baz	54934	15	15109	5
5766	Prados Seccion A	54934	15	15109	6
5767	Las Cruces	54935	15	15109	4
5768	Casitas San Pablo	54935	15	15109	5
5769	Jardines De Los Claustros I	54935	15	15109	10
5770	Jardines De Los Claustros Ii	54935	15	15109	10
5771	Alborada Ii	54935	15	15109	17
5772	La Isla	54935	15	15109	5
5773	Unidad Morelos 3Ra. Seccion	54935	15	15109	10
5774	Residencial Morelos	54935	15	15109	5
5775	Lote 84 (Las Adelas)	54935	15	15109	5
5776	Lote 82 (Guillermo Gonzalez C.)	54935	15	15109	6
5777	El Faro (Lote 3 Pte.)	54935	15	15109	5
5778	Lote 52 (Torres Tultitlan)	54935	15	15109	5
5779	Las Calderas	54935	15	15109	4
5780	Portal San Pablo	54935	15	15109	5
5781	Portal San Pablo Ii	54935	15	15109	5
5782	Las Almenas	54935	15	15109	5
5783	Lava 46	54935	15	15109	17
5784	Las Fuentes	54935	15	15109	5
5785	La Chinampa	54935	15	15109	4
5786	Lote 64 (Octavio Paz)	54938	15	15109	10
5787	Lote 47 (El Reloj Residencial)	54938	15	15109	5
5788	Lote 48 (El Reloj Cronos)	54938	15	15109	5
5789	Lote 49 (Las Arboledas)	54938	15	15109	17
5790	Lote 62 Oriente (Juan Rulfo)	54938	15	15109	5
5791	Arcos I	54938	15	15109	5
5792	Lote 50 B (Las Laderas)	54938	15	15109	5
5793	Lote 46 (El Reloj Villas)	54938	15	15109	5
5794	Lote 63	54938	15	15109	5
5795	Lote 50 A	54938	15	15109	5
5796	Lote 50 D	54938	15	15109	5
5797	Lote 50 C (Real De Tultitlan)	54938	15	15109	5
5798	Lote 59 (Torres Del Reloj)	54938	15	15109	5
5799	Lote 76 (El Reloj)	54938	15	15109	5
5800	El Laurel	54938	15	15109	5
5801	Villas Tultitlan	54938	15	15109	5
5802	Arcos V	54938	15	15109	5
5803	Arcos Iv	54938	15	15109	5
5804	Arcos Iii	54938	15	15109	5
5805	Arcos Ii	54938	15	15109	5
5806	Villas Santa Teresita	54938	15	15109	5
5807	Bonito Tultitlan (Lote 60)	54938	15	15109	10
5808	El Alcazar	54938	15	15109	5
5809	Paraje San Pablito	54939	15	15109	4
5810	Lecheria	54940	15	15109	4
5811	Corredor Lecheria-Cuautitlan	54940	15	15109	20
5812	Benito Juarez	54942	15	15109	4
5813	La Libertad	54942	15	15109	4
5814	Ampliacion Las Torres Segunda Seccion	54942	15	15109	4
5815	Las Torres	54942	15	15109	4
5816	Ciudad Labor	54943	15	15109	10
5817	Ojo De Agua Primera Seccion	54943	15	15109	4
5818	Ojo De Agua Segunda Seccion	54943	15	15109	4
5819	San Francisco Chilpan	54944	15	15109	14
5820	Buenavista Parte Alta	54944	15	15109	4
5821	El Fresno	54944	15	15109	4
5822	La Joya	54944	15	15109	4
5823	La Loma I	54944	15	15109	5
5824	Villas De San Francisco I	54944	15	15109	10
5825	Santa Clara	54944	15	15109	4
5826	Buenavista Parte Baja	54944	15	15109	4
5827	El Golfo	54944	15	15109	5
5828	Arbolada La Loma	54944	15	15109	5
5829	Residencial La Loma Ii	54944	15	15109	10
5830	Ampliacion El Fresno	54944	15	15109	4
5831	Conjunto Urbano La Loma	54944	15	15109	5
5832	Villas De San Francisco Ii	54944	15	15109	5
5833	Ejido De Buenavista	54944	15	15109	4
5834	Izcalli Del Valle	54945	15	15109	10
5835	Valle De Tules	54945	15	15109	4
5836	Nueva Tultitlan	54945	15	15109	4
5837	Valle Verde	54945	15	15109	4
5838	Estado De Mexico	54945	15	15109	20
5839	Ferrocarrilera	54946	15	15109	4
5840	Mariano Escobedo	54946	15	15109	4
5841	Ejido De San Antonio Tultitlan	54947	15	15109	4
5842	Bello Horizonte	54948	15	15109	4
5843	San Mateo Cuautepec	54948	15	15109	14
5844	Solidaridad 1Ra. Seccion	54948	15	15109	4
5845	Real Del Bosque	54948	15	15109	10
5846	Solidaridad 3Ra. Seccion	54948	15	15109	4
5847	Solidaridad 2Da. Seccion	54948	15	15109	4
5848	Las Terrazas	54949	15	15109	5
5849	Residencial Duraznos	54949	15	15109	5
5850	Conjunto Brillante	54949	15	15109	5
5851	Santa Maria Cuautepec	54949	15	15109	14
5852	Mayorazgo De Tultitlan	54949	15	15109	6
5853	Ejido Santa Maria Cuautepec	54949	15	15109	4
5854	Los Sauces	54949	15	15109	5
5855	La Sardana	54950	15	15109	4
5856	Rinconada San Marcos	54954	15	15109	4
5857	Ampliacion San Marcos	54954	15	15109	4
5858	Ampliacion Buenavista	54955	15	15109	4
5859	Ampliacion Buenavista 2Da. Seccion	54955	15	15109	4
5860	Ampliacion Buenavista 1Ra. Seccion	54955	15	15109	4
5861	El Tesoro	54957	15	15109	4
5862	Ampliacion El Tesoro	54957	15	15109	4
5863	Sierra De Guadalupe	54957	15	15109	4
5864	Jardines De La Canada	54958	15	15109	10
5865	Lomas De Cartagena	54958	15	15109	10
5866	Lomas Del Parque	54958	15	15109	10
5867	Ampliacion La Sardana	54958	15	15109	4
5868	Los Tulipanes	54958	15	15109	10
5869	Lomas Del Parque Iii	54958	15	15109	10
5870	Lomas Del Parque Ii	54958	15	15109	10
5871	El Paraje San Francisco Chilpan	54959	15	15109	4
5872	Corredor Lopez Portillo	54959	15	15109	20
5873	Fimesa I	54959	15	15109	4
5874	San Juan Xocotla	54960	15	15108	2
5875	Tultepec Centro	54960	15	15108	4
5876	San Rafael Ixtlahuaca	54960	15	15108	2
5877	El Carmen	54960	15	15108	2
5878	Xacopinca	54962	15	15108	4
5879	Tlamelaca	54962	15	15108	4
5880	San Pablo Otlica	54962	15	15108	4
5881	Paraje Trigo Tenco	54962	15	15108	4
5882	San Martin	54963	15	15108	2
5883	San Martin El Calvario	54963	15	15108	2
5884	San Antonio El Cuadro	54963	15	15108	2
5885	Ejido El Quemado	54963	15	15108	4
5886	Antigua	54963	15	15108	4
5887	El Cuquio	54963	15	15108	16
5888	Nodin	54963	15	15108	16
5889	Santa Isabel Nepantla	54964	15	15108	2
5890	San Miguel Otlica	54964	15	15108	4
5891	La Cantera	54964	15	15108	4
5892	Oxtoc	54964	15	15108	4
5893	Mexico	54965	15	15108	4
5894	Jardines De Santa Cruz	54965	15	15108	4
5895	La Morita	54965	15	15108	4
5896	La Piedad	54965	15	15108	2
5897	Tepetlixco	54965	15	15108	4
5898	Santa Rita	54965	15	15108	4
5899	Emiquia	54965	15	15108	4
5900	La Canada	54965	15	15108	4
5901	Ampliacion La Piedad	54965	15	15108	4
5902	Guadalupe Tlazintla	54966	15	15108	2
5903	El Mirador	54967	15	15108	4
5904	La Palma	54967	15	15108	4
5905	Vicente Suarez	54970	15	15108	4
5906	Las Brisas	54970	15	15108	4
5907	Lomas De Tultepec	54970	15	15108	4
5908	San Marcos	54970	15	15108	4
5909	Fresnos	54970	15	15108	4
5910	La Aurora	54972	15	15108	4
5911	El Progreso (Villa Esmeralda)	54972	15	15108	4
5912	La Joya	54972	15	15108	4
5913	Cajiga (Ejido De Tultepec)	54972	15	15108	7
5914	Adoberas	54974	15	15108	4
5915	La Rinconada	54974	15	15108	4
5916	Amado Nervo	54975	15	15108	4
5917	San Antonio Xahuento	54976	15	15108	4
5918	La Saucera	54977	15	15108	20
5919	La Manzana	54980	15	15108	2
5920	Santiago Teyahualco	54980	15	15108	14
5921	Hacienda Del Jardin	54980	15	15108	10
5922	Villas De Loreto	54980	15	15108	4
5923	San Pablito (Paraje San Pablito)	54983	15	15108	7
5924	San Joaquin	54984	15	15108	16
5925	Paseos De Tultepec I	54984	15	15108	10
5926	Paseos De Tultepec Ii	54984	15	15108	10
5927	El Bosque Tultepec	54984	15	15108	4
5928	El Tecompa	54984	15	15108	15
5929	La Mitra	54984	15	15108	17
5930	El Dorado	54984	15	15108	10
5931	Infonavit C.T.M. San Pablo Tultepec	54985	15	15108	17
5932	Diez De Junio	54986	15	15108	4
5933	Hacienda Real De Tultepec	54987	15	15108	10
5934	Arcos Tultepec	54987	15	15108	4
5935	Teyahualco	54990	15	15108	7
5936	San Cristobal Centro	55000	15	15033	4
5937	Ecatepec Centro	55000	15	15033	17
5938	La Cruz De San Cristobal	55000	15	15033	2
5939	Bonito Arboledas	55010	15	15033	10
5940	Privada De Ecatepec	55010	15	15033	10
5941	Los Lirios	55010	15	15033	10
5942	Camino Nacional	55010	15	15033	10
5943	Laureles Residencial	55010	15	15033	10
5944	Guadalupe Victoria	55010	15	15033	14
5945	Ampliacion Guadalupe Victoria	55010	15	15033	4
5946	Villa Esmeralda	55010	15	15033	6
5947	Pozo De La Pila	55010	15	15033	17
5948	El Progreso De Guadalupe Victoria	55010	15	15033	4
5949	Rancho Victoria Ii	55010	15	15033	17
5950	Barrio Nuevo Tultitlan	55010	15	15033	10
5951	Rancho Victoria	55010	15	15033	6
5952	El Obraje (Diamante)	55010	15	15033	4
5953	Mathzi Ii	55010	15	15033	4
5954	Mathzi I	55010	15	15033	4
5955	El Diamante	55010	15	15033	4
5956	Las Piedras	55010	15	15033	4
5957	El Manchon	55010	15	15033	4
5958	Bonito Las Flores	55010	15	15033	6
5959	Mathzi Iii	55010	15	15033	4
5960	Parque Residencial Coacalco	55014	15	15033	10
5961	La Joya	55016	15	15033	4
5962	Tio Marin	55016	15	15033	17
5963	Guadalupe Victoria	55016	15	15033	17
5964	Tia Joaquina	55016	15	15033	17
5965	Villas De La Joya	55016	15	15033	17
5966	Torres De Altavista	55016	15	15033	17
5967	Mesa De Los Leones	55016	15	15033	4
5968	El Tejocote	55017	15	15033	4
5969	El Capulin	55018	15	15033	10
5970	Fovissste (Jose Maria Morelos Y Pavon)	55018	15	15033	17
5971	Granja El Rosal	55018	15	15033	10
5972	Ecatepec 2000	55018	15	15033	17
5973	San Carlos	55018	15	15033	17
5974	La Monera	55020	15	15033	4
5975	Mision De Los 40	55020	15	15033	17
5976	Panitzin	55020	15	15033	4
5977	Sergio Mendez Arceo	55020	15	15033	17
5978	Boulevares De San Cristobal	55020	15	15033	10
5979	El Calvario	55020	15	15033	2
5980	Boulevares La Nacional	55020	15	15033	10
5981	Tierra Blanca	55020	15	15033	4
5982	Ex-Hacienda Jauregui	55020	15	15033	4
5983	La Monera	55020	15	15033	17
5984	Magisterial 2000	55020	15	15033	17
5985	10 De Abril	55020	15	15033	4
5986	Bosques De San Javier	55020	15	15033	6
5987	La Palma Ii	55020	15	15033	10
5988	El Terremote	55020	15	15033	10
5989	Martell	55020	15	15033	10
5990	Bursaab	55020	15	15033	10
5991	Plazas Ecatepec	55020	15	15033	10
5992	Residencial San Cristobal	55020	15	15033	10
5993	Tierra Blanca Segunda Seccion (Ejido Ecatepec)	55020	15	15033	4
5994	Los Heroes Ecatepec Seccion I	55023	15	15033	10
5995	Los Heroes Ecatepec Seccion Iii	55023	15	15033	10
5996	Los Heroes Ecatepec Seccion Ii	55023	15	15033	10
5997	Los Heroes Ecatepec Seccion Iv	55023	15	15033	10
5998	Ejidos De San Cristobal	55024	15	15033	4
5999	El Carmen	55024	15	15033	4
6000	Ejidal Emiliano Zapata	55024	15	15033	4
6001	San Benjamin	55025	15	15033	10
6002	Santa Agueda	55025	15	15033	10
6003	Los Sauces	55025	15	15033	4
6004	Galaxia Ecatepec	55025	15	15033	17
6005	Ampliacion El Carmen	55025	15	15033	4
6006	El Arbol	55027	15	15033	4
6007	La Huerta	55027	15	15033	4
6008	Vista Hermosa	55028	15	15033	4
6009	Granjas Ecatepec 1A Seccion	55029	15	15033	4
6010	Granjas Ecatepec 2A Seccion	55029	15	15033	4
6011	Ehecatl (Paseos De Ecatepec)	55029	15	15033	17
6012	Ejidos De San Andres	55029	15	15033	4
6013	San Francisco De Asis	55029	15	15033	4
6014	Laguna Del Rey	55029	15	15033	4
6015	Luis Donaldo Colosio	55029	15	15033	4
6016	Potrero De Rey	55029	15	15033	4
6017	Abel Martinez Montanez	55029	15	15033	10
6018	Playa Golondrinas	55029	15	15033	4
6019	Golondrinas	55029	15	15033	4
6020	Independencia	55029	15	15033	4
6021	Colinas De Ecatepec	55030	15	15033	6
6022	Chula Vista	55030	15	15033	4
6023	Doce De Diciembre	55030	15	15033	2
6024	Tata Felix	55030	15	15033	4
6025	Hogares Marla	55030	15	15033	10
6026	Izcalli Ecatepec	55030	15	15033	17
6027	Ampliacion Izcalli Ecatepec Tata Felix	55030	15	15033	10
6028	La Curiela	55030	15	15033	2
6029	La Mora	55030	15	15033	2
6030	La Floresta	55030	15	15033	10
6031	La Palma I	55030	15	15033	10
6032	La Panoramica	55036	15	15033	4
6033	El Capulin	55037	15	15033	2
6034	Alamos De San Cristobal	55040	15	15033	10
6035	Boulevares Impala	55040	15	15033	10
6036	Casas Coloniales Morelos	55040	15	15033	10
6037	Fuentes De San Cristobal	55040	15	15033	10
6038	Hogares Mexicanos	55040	15	15033	17
6039	Jardines De Ecatepec	55040	15	15033	10
6040	La Propiedad	55040	15	15033	10
6041	Renovacion Jajalpa	55040	15	15033	10
6042	San Juan Alcahuacan	55040	15	15033	2
6043	El Salado	55050	15	15033	4
6044	La Pradera	55050	15	15033	10
6045	Vivienda Del Taxista	55050	15	15033	4
6046	Adolfo Ruiz Cortines	55050	15	15033	4
6047	Aquiles Serdan	55050	15	15033	4
6048	Bosques De Ecatepec	55050	15	15033	10
6049	Residencial Fuentes De Ecatepec	55050	15	15033	10
6050	Gustavo Baz Prada	55050	15	15033	4
6051	Izcalli Jardines	55050	15	15033	17
6052	Nuevo Diaz Ordaz	55050	15	15033	4
6053	San Martin De Porres	55050	15	15033	4
6054	Rinconada San Martin	55050	15	15033	17
6055	Hacienda Santa Maria	55050	15	15033	10
6056	Ex Rancho Jajalpa	55050	15	15033	4
6057	Rancho Jajalpa	55050	15	15033	4
6058	Pirules De Villancico 2A Seccion	55050	15	15033	17
6059	La Veleta	55055	15	15033	17
6060	Jardines De Los Baez 1A Seccion	55055	15	15033	10
6061	Jardines De Los Baez 2A Seccion	55055	15	15033	10
6062	Jardines De Los Baez 3A Seccion	55055	15	15033	10
6063	Llano De Los Baez	55055	15	15033	17
6064	Llano De Los Baez	55055	15	15033	4
6065	Ampliacion Llano De Los Baez Seccion Izcalli	55055	15	15033	4
6066	Jubilados Y Pensionados	55055	15	15033	4
6067	El Sol De Ecatepec	55055	15	15033	4
6068	Villas De Ecatepec	55056	15	15033	10
6069	Pirules De Villancico 1A Seccion	55059	15	15033	17
6070	Venta De Carpio	55060	15	15033	10
6071	La Guadalupana	55060	15	15033	10
6072	Los Heroes Ecatepec Seccion V	55060	15	15033	10
6073	Privadas De Ecatepec	55060	15	15033	17
6074	Ciudad Cuauhtemoc Seccion Chiconautla 3000	55063	15	15033	4
6075	Ciudad Cuauhtemoc Seccion Nopalera I Y Ii	55064	15	15033	4
6076	San Isidro Atlautenco	55064	15	15033	14
6077	Ampliacion San Isidro Atlautenco	55064	15	15033	4
6078	San Isidro Atlautenco	55064	15	15033	10
6079	Vistas De Ecatepec (Seccion B)	55064	15	15033	10
6080	La Venta (La Guadalupana)	55064	15	15033	10
6081	Vistas De Ecatepec (Seccion A)	55064	15	15033	10
6082	Joyas De Atlautenco	55064	15	15033	17
6083	Santa Cruz Venta De Carpio	55065	15	15033	2
6084	El Potrero	55066	15	15033	10
6085	Terremote	55066	15	15033	2
6086	Pirules De Bayisco	55066	15	15033	4
6087	Casas Reales	55066	15	15033	4
6088	Las Brisas	55066	15	15033	4
6089	Santa Maria Chiconautla	55066	15	15033	14
6090	Santo Tomas Chiconautla	55066	15	15033	14
6091	Zopilocalco	55066	15	15033	4
6092	Bosques De Santo Tomas	55066	15	15033	10
6093	Portal Chiconautla	55066	15	15033	17
6094	Campo Santo	55066	15	15033	4
6095	Los Idolos	55066	15	15033	10
6096	Jaime Salvador	55066	15	15033	4
6097	La Cerca	55066	15	15033	4
6098	La Preciosa	55066	15	15033	4
6099	Mexico Nuevo	55066	15	15033	4
6100	Ciudad Cuauhtemoc Seccion Geo 2000	55067	15	15033	4
6101	Ciudad Cuauhtemoc Seccion Tepoztlaco	55067	15	15033	4
6102	Ciudad Cuauhtemoc Seccion Cuitlahuac	55067	15	15033	4
6103	Ciudad Cuauhtemoc Seccion Embajada	55067	15	15033	4
6104	Ciudad Cuauhtemoc Seccion Moctezuma	55067	15	15033	4
6105	Ciudad Cuauhtemoc Seccion Quetzalcoatl	55067	15	15033	4
6106	Ciudad Cuauhtemoc Seccion Tizoc	55067	15	15033	4
6107	Ciudad Cuauhtemoc Seccion Tonatiuh	55067	15	15033	4
6108	Ciudad Cuauhtemoc Seccion Xochiquetzal	55067	15	15033	4
6109	Los Llanetes	55067	15	15033	10
6110	Coyometla	55067	15	15033	4
6111	Ninos Heroes	55067	15	15033	4
6112	Ciudad Cuauhtemoc Seccion Tlaloc	55067	15	15033	4
6113	La Fortaleza	55067	15	15033	17
6114	Moneda De 100 Pesos	55067	15	15033	10
6115	Tepetzingo El Chico	55067	15	15033	4
6116	Ciudad Cuauhtemoc Seccion Tepetzingo	55067	15	15033	4
6117	C.T.M. Guadalupana	55067	15	15033	10
6118	Tepopotla	55067	15	15033	4
6119	El Hoyo Del Tepetate	55067	15	15033	4
6120	Santo Tomas Chiconautla	55068	15	15033	7
6121	El Hoyo	55068	15	15033	10
6122	Ignacio Pichardo Pagaza	55068	15	15033	4
6123	El Mirador	55068	15	15033	10
6124	La Preciosa	55069	15	15033	4
6125	Los Pajaritos	55069	15	15033	4
6126	La Garita	55069	15	15033	4
6127	La Cerca	55069	15	15033	4
6128	Carlos Salinas De Gortari	55070	15	15033	4
6129	Colonial Ecatepec	55070	15	15033	10
6130	19 De Septiembre	55070	15	15033	4
6131	Ampliacion 19 De Septiembre	55070	15	15033	4
6132	Plan De Arroyo	55070	15	15033	4
6133	Jardines De Morelos Seccion Cerros	55070	15	15033	10
6134	Jardines De Morelos Seccion Elementos	55070	15	15033	10
6135	Jardines De Morelos Seccion Flores	55070	15	15033	10
6136	Jardines De Morelos Seccion Fuentes	55070	15	15033	10
6137	Jardines De Morelos Seccion Islas	55070	15	15033	10
6138	Jardines De Morelos Seccion Bosques	55070	15	15033	10
6139	Jardines De Morelos Seccion Lagos	55070	15	15033	10
6140	Jardines De Morelos Seccion Montes	55070	15	15033	10
6141	Jardines De Morelos Seccion Playas	55070	15	15033	10
6142	Jardines De Morelos Seccion Rios	55070	15	15033	10
6143	Llanos De Morelos I	55070	15	15033	4
6144	Villas Del Sol	55070	15	15033	10
6145	Llanos De Morelos Ii	55070	15	15033	4
6146	Sol Ii	55070	15	15033	4
6147	Julia Marin	55070	15	15033	10
6148	Profopec (Poligonos Vii)	55070	15	15033	10
6149	La Purisima	55074	15	15033	4
6150	Mexicanos Unidos I	55074	15	15033	4
6151	Playas De San Juan	55074	15	15033	4
6152	Uprovi	55074	15	15033	4
6153	Viento Nuevo	55074	15	15033	4
6154	Los Alcatraces	55074	15	15033	10
6155	Los Pinos	55074	15	15033	4
6156	Ampliacion 19 De Septiembre 1A Seccion	55074	15	15033	4
6157	Los Cordeles	55074	15	15033	4
6158	Mexicanos Unidos Ii	55074	15	15033	4
6159	Ejido De Atlautenco	55074	15	15033	4
6160	Jardines De Morelos 5A Seccion	55075	15	15033	10
6161	Las Americas	55076	15	15033	4
6162	Arboledas De San Carlos	55080	15	15033	17
6163	Xochicuac I	55080	15	15033	4
6164	El Bosque	55080	15	15033	10
6165	Francisco Villa	55080	15	15033	4
6166	Jesus Sanchez	55080	15	15033	6
6167	Nuevo Laredo	55080	15	15033	10
6168	Xochicuac Ii	55080	15	15033	4
6169	Lomas De Ecatepec	55080	15	15033	17
6170	Lomas De Atzolco	55080	15	15033	4
6171	San Carlos	55080	15	15033	4
6172	El Ranchito	55084	15	15033	4
6173	Viveros Tulpetlac	55085	15	15033	4
6174	Lomas De San Carlos Zona Comunal	55087	15	15033	4
6175	El Potrero	55090	15	15033	10
6176	El Arbolito Jajalpa	55090	15	15033	4
6177	El Jaguey	55090	15	15033	10
6178	San Jose Jajalpa	55090	15	15033	4
6179	Jajalpa	55090	15	15033	17
6180	Las Palmas Ecatepec	55090	15	15033	4
6181	Los Laureles	55090	15	15033	10
6182	Obrera Jajalpa	55090	15	15033	4
6183	Jajalpa Olimpica	55090	15	15033	10
6184	Rio Piedras	55090	15	15033	10
6185	Bonito Ecatepec	55090	15	15033	10
6186	El Pocito	55090	15	15033	4
6187	Ecatepec 40 Casas	55090	15	15033	17
6188	Villas Jajalpa	55094	15	15033	10
6189	Jajalpa	55095	15	15033	20
6190	Jardines De Cerro Gordo	55100	15	15033	10
6191	Los Reyes Ecatepec	55100	15	15033	4
6192	Rio De Luz	55100	15	15033	10
6193	Industrias Ecatepec	55100	15	15033	10
6194	Tulpetlac	55100	15	15033	6
6195	Francisco I. Madero	55100	15	15033	4
6196	Villas 1O De Agosto	55100	15	15033	10
6197	Pro Revolucion	55100	15	15033	10
6198	Viviendas Venta De Carpio	55100	15	15033	4
6199	Primero De Mayo	55100	15	15033	10
6200	Patrimonio Social	55100	15	15033	4
6201	Villa 1O De Mayo	55100	15	15033	17
6202	Granjas Populares Guadalupe Tulpetlac	55104	15	15033	4
6203	El Paraiso	55105	15	15033	4
6204	Ignacio L. Vallarta	55105	15	15033	4
6205	Industrias Tulpetlac	55107	15	15033	10
6206	Tolotzin I	55114	15	15033	4
6207	Jose Maria Morelos Y Pavon Sagitario X	55115	15	15033	4
6208	Josefa Ortiz De Dominguez Sagitario Vii	55117	15	15033	4
6209	Alfredo Del Mazo	55118	15	15033	4
6210	Progreso De La Union	55118	15	15033	4
6211	Joyas De Ecatepec	55118	15	15033	4
6212	Colonos De Mexico (Alfredo Torres Martinez)	55118	15	15033	4
6213	Juan De La Barrera	55118	15	15033	4
6214	Ampliacion Joyas De Ecatepec	55118	15	15033	4
6215	Sosa Ecatepec	55118	15	15033	17
6216	Cuchilla De La Draga	55118	15	15033	4
6217	El Dique	55119	15	15033	4
6218	Potrero Chico	55119	15	15033	4
6219	Valle De Ecatepec Estado De Mexico Ctm Xiii	55119	15	15033	10
6220	Ciudad Azteca Seccion Poniente	55120	15	15033	10
6221	Ciudad Azteca Seccion Oriente	55120	15	15033	10
6222	Aldeas De Aragon I	55125	15	15033	17
6223	Aldeas De Aragon Ii	55125	15	15033	17
6224	Profopec (Poligono I)	55126	15	15033	10
6225	Profopec Iv (Poligono Iv El Cegor)	55127	15	15033	10
6226	Jose Antonio Torres	55128	15	15033	4
6227	La Florida (Ciudad Azteca)	55129	15	15033	10
6228	Josefa Ortiz De Dominguez	55129	15	15033	4
6229	Nuevo Paseo De San Agustin	55130	15	15033	10
6230	Nuevo Paseo De San Agustin 2A Secc	55130	15	15033	10
6231	Nuevo Paseo De San Agustin 3A Seccion	55130	15	15033	10
6232	Olimpica 68 I	55130	15	15033	4
6233	Plaza De Santa Clara	55130	15	15033	10
6234	Vicente Coss Ramirez	55130	15	15033	4
6235	Ciudad Y Puerto	55130	15	15033	17
6236	Nuevo Paseo San Agustin 3A B	55130	15	15033	10
6237	Laderas Del Penon	55135	15	15033	17
6238	Indeco Santa Clara (Campinas De Aragon)	55137	15	15033	17
6239	Valle De Santiago	55138	15	15033	10
6240	Campinas De Aragon	55139	15	15033	4
6241	Jardines De Aragon	55140	15	15033	10
6242	Rinconada De Aragon	55140	15	15033	10
6243	Tolotzin Ii	55146	15	15033	4
6244	Los Alamos	55147	15	15033	10
6245	Villas De Aragon	55148	15	15033	4
6246	Alborada De Aragon	55148	15	15033	17
6247	Ignacio Allende	55149	15	15033	4
6248	Profopec (Poligono Ii)	55158	15	15033	10
6249	Central Michoacana	55170	15	15033	4
6250	16 De Septiembre	55170	15	15033	4
6251	Sagitario Iv	55170	15	15033	4
6252	Profopec (Poligono V)	55176	15	15033	10
6253	Mexico Colonial Ii	55180	15	15033	4
6254	Profopec (Poligono Iii)	55187	15	15033	10
6255	Mexico Colonial I	55188	15	15033	4
6256	Novela Mexicana I	55189	15	15033	4
6257	Lazaro Cardenas V Zona	55190	15	15033	4
6258	Division Del Norte	55200	15	15033	4
6259	Emiliano Zapata 1A Seccion	55200	15	15033	4
6260	Gustavo Diaz Ordaz	55200	15	15033	4
6261	Granjas Valle De Guadalupe Seccion B	55200	15	15033	4
6262	La Estrella	55210	15	15033	4
6263	La Popular	55210	15	15033	4
6264	Valle De Anahuac Seccion A	55210	15	15033	10
6265	Cuchilla A. Rosales	55218	15	15033	4
6266	Jardines De San Gabriel	55220	15	15033	10
6267	Jardines Del Tepeyac	55220	15	15033	4
6268	Vicente Guerrero	55220	15	15033	4
6269	Emiliano Zapata 1A Seccion A	55220	15	15033	4
6270	La Media Luna	55230	15	15033	4
6271	La Glorieta	55234	15	15033	4
6272	Unidad Obrero Ctm Xiv	55235	15	15033	17
6273	Codice Mendocino Ii	55236	15	15033	4
6274	Codice Mendocino I	55236	15	15033	4
6275	Sagitario V	55236	15	15033	4
6276	Ampliacion Codice Mendocino	55236	15	15033	4
6277	Estrella De Oriente	55237	15	15033	10
6278	Ejercito Del Trabajo Ii	55238	15	15033	4
6279	Izcalli Santa Clara	55238	15	15033	10
6280	Sagitario I	55238	15	15033	4
6281	Felipe Angeles (Antes Sagitario Ii)	55238	15	15033	4
6282	Sagitario Iii	55238	15	15033	4
6283	Alborada	55240	15	15033	17
6284	La Florida	55240	15	15033	4
6285	Melchor Muzquiz	55240	15	15033	4
6286	Villas Cosmos	55242	15	15033	4
6287	Haciendas De Aragon	55243	15	15033	10
6288	Parques De Aragon	55244	15	15033	4
6289	Paseos De Aragon	55244	15	15033	4
6290	Castillos De Aragon	55244	15	15033	4
6291	Mexico Independiente	55245	15	15033	4
6292	Petroquimica Ecatepec	55246	15	15033	10
6293	Ciudad Oriente	55247	15	15033	4
6294	Croc Aragon	55247	15	15033	17
6295	Fuentes De Aragon	55248	15	15033	10
6296	Ecatepec Federacion (Martires De Rio Blanco)	55249	15	15033	17
6297	Poesia Mexicana	55249	15	15033	4
6298	Nueva Aragon	55260	15	15033	4
6299	Prizo I	55264	15	15033	17
6300	Prizo Ii	55264	15	15033	17
6301	Fernando De Alba Nezahualpilli	55264	15	15033	4
6302	Prizo Iii	55264	15	15033	17
6303	Mexico Insurgente	55266	15	15033	4
6304	Mexico Revolucionario	55266	15	15033	4
6305	Ciudad Amanecer	55267	15	15033	4
6306	Quinto Sol	55267	15	15033	4
6307	Sauces V	55267	15	15033	10
6308	Sauces Ii	55267	15	15033	10
6309	Sauces Vi	55268	15	15033	17
6310	Sauces Coalicion	55268	15	15033	10
6311	Novela Mexicana Ii	55268	15	15033	4
6312	Sauces I	55269	15	15033	10
6313	Mexico Prehispanico I	55269	15	15033	4
6314	Mexico Prehispanico Ii	55269	15	15033	4
6315	Sauces P.R.I.	55269	15	15033	10
6316	Emiliano Zapata 2A Secc	55270	15	15033	4
6317	El Chamizal	55270	15	15033	4
6318	Granjas Valle De Guadalupe Seccion A	55270	15	15033	4
6319	Granjas Valle De Guadalupe Seccion C	55270	15	15033	4
6320	Renacimiento De Aragon	55280	15	15033	4
6321	Valle De Aragon 3Ra. Seccion Oriente	55280	15	15033	10
6322	Ampliacion Valle De Aragon Seccion A	55280	15	15033	4
6323	Valle De Aragon 3Ra. Seccion Poniente	55280	15	15033	10
6324	Nuevo Valle De Aragon	55280	15	15033	4
6325	Renacimiento Chico	55284	15	15033	4
6326	Fernando Alba Ixtlaxochitl	55287	15	15033	4
6327	Nezahualpilli	55288	15	15033	4
6328	Bugambilias De Aragon	55289	15	15033	6
6329	Arboledas De Aragon	55290	15	15033	10
6330	Granjas Independencia	55290	15	15033	4
6331	Granjas Independencia Seccion A	55290	15	15033	4
6332	Granjas Independencia Seccion B	55290	15	15033	4
6333	Granjas Independencia Seccion C	55290	15	15033	4
6334	Solidaridad 90 (Martires De Rio Blanco)	55290	15	15033	4
6335	Av. Central Croc	55294	15	15033	17
6336	Licenciado Pedro Ojeda Paullada	55295	15	15033	17
6337	Ampliacion Pedro Ojeda Paullada	55295	15	15033	4
6338	Ampliacion Nicolas Bravo	55295	15	15033	4
6339	Franja Valle De Guadalupe	55295	15	15033	4
6340	Nicolas Bravo	55296	15	15033	4
6341	A.S.A.	55296	15	15033	17
6342	Las Flores De Aragon	55296	15	15033	17
6343	Heroes De Granaditas	55297	15	15033	4
6344	Ejercito Del Trabajo Iii	55298	15	15033	4
6345	Ejercito Del Trabajo I	55299	15	15033	4
6346	Piedra Grande	55300	15	15033	4
6347	Benito Juarez Xalostoc Norte	55308	15	15033	4
6348	Benito Juarez La Mesa	55308	15	15033	4
6349	Cuauhtemoc Xalostoc	55310	15	15033	4
6350	San Pedro Xalostoc	55310	15	15033	14
6351	Ampliacion San Pedro Xalostoc	55316	15	15033	4
6352	El Arbolito Xalostoc	55317	15	15033	4
6353	El Cardonal Xalostoc	55320	15	15033	4
6354	El Nardo	55320	15	15033	4
6355	Esfuerzo Nacional	55320	15	15033	20
6356	Santa Maria Xalostoc	55320	15	15033	4
6357	Tolotzin V	55330	15	15033	4
6358	5 De Septiembre	55330	15	15033	4
6359	Jardines De Xalostoc	55330	15	15033	4
6360	Las Vegas Xalostoc	55330	15	15033	4
6361	San Francisco Xalostoc	55330	15	15033	4
6362	Ampliacion San Francisco Xalostoc	55330	15	15033	4
6363	Prados De Xalostoc	55330	15	15033	4
6364	La Laguna 21	55330	15	15033	4
6365	Melchor Ocampo	55338	15	15033	4
6366	Villas De Guadalupe Xalostoc	55339	15	15033	10
6367	Benito Juarez Xalostoc	55340	15	15033	4
6368	Rustica Xalostoc	55340	15	15033	4
6369	Viveros De Xalostoc	55340	15	15033	4
6370	Ampliacion San Jose Xalostoc	55347	15	15033	4
6371	Parque Industrial Xalostoc	55348	15	15033	20
6372	Urbana Ixhuatepec	55349	15	15033	4
6373	El Salado	55360	15	15033	4
6374	San Jose Xalostoc	55360	15	15033	4
6375	Ampliacion San Miguel Xalostoc	55369	15	15033	4
6376	Altavilla	55390	15	15033	10
6377	San Miguel Xalostoc	55390	15	15033	4
6378	Santa Maria Tulpetlac	55400	15	15033	14
6379	Aldeas I	55400	15	15033	17
6380	Aldeas Ii	55400	15	15033	17
6381	Nieves	55400	15	15033	17
6382	Issemym	55400	15	15033	17
6383	Ejido De Santa Maria Tulpetlac	55404	15	15033	4
6384	Ecatepec Las Fuentes	55404	15	15033	17
6385	El Charco	55404	15	15033	4
6386	El Chamizalito	55404	15	15033	4
6387	El Charco Ii	55404	15	15033	4
6388	La Purisima	55405	15	15033	4
6389	Talleres Graficos	55407	15	15033	17
6390	Cuchilla Lazaro Cardenas	55407	15	15033	17
6391	Tecuescomac	55410	15	15033	4
6392	Lomas De San Carlos Cantera	55410	15	15033	4
6393	El Ostor	55410	15	15033	4
6394	Xochitenco	55414	15	15033	4
6395	El Parque	55414	15	15033	4
6396	Nueva Rufino Tamayo	55414	15	15033	4
6397	Tepetlac Texalpa	55414	15	15033	4
6398	La Nopalera 2A. Seccion Tulpetlac	55414	15	15033	4
6399	Lomas Verdes Tlaljuyaca	55414	15	15033	4
6400	Margarita Maza De Juarez	55414	15	15033	4
6401	Buenos Aires	55415	15	15033	4
6402	El Rosal	55415	15	15033	4
6403	Mexihuiloya	55415	15	15033	4
6404	El Almarcigo Norte	55415	15	15033	4
6405	El Almarcigo Sur	55415	15	15033	4
6406	Ampliacion Almarcigo	55415	15	15033	4
6407	Texalpa	55416	15	15033	4
6408	Benito Juarez 1Ra. Seccion	55416	15	15033	17
6409	Benito Juarez 2Da. Seccion	55416	15	15033	17
6410	Benito Juarez 3Ra. Seccion	55416	15	15033	17
6411	La Virgen	55416	15	15033	4
6412	Progreso Tlajoyuca	55416	15	15033	4
6413	Guadalupe Coatzochico	55417	15	15033	4
6414	Mexicalco I	55418	15	15033	4
6415	Rufino Tamayo	55418	15	15033	4
6416	Ampliacion Santa Maria Tulpetlac	55418	15	15033	4
6417	Cuauhtemoc	55418	15	15033	4
6418	El Callejon	55418	15	15033	4
6419	Progreso Chico Tulpetlac	55418	15	15033	4
6420	Villas Tulpetlac	55418	15	15033	10
6421	Mexicalco Ii Y Iv	55418	15	15033	4
6422	Mexicalco Iii	55418	15	15033	4
6423	Tlatempa	55419	15	15033	4
6424	El Cortijo	55419	15	15033	4
6425	Cerro Gordo	55420	15	15033	20
6426	Cerro Gordo	55425	15	15033	4
6427	Bellavista	55429	15	15033	17
6428	Tepetzicasco	55429	15	15033	4
6429	La Cuesta Santa Clara	55429	15	15033	4
6430	Jose Maria Pino Suarez	55430	15	15033	4
6431	Jardines De Casa Nueva	55430	15	15033	10
6432	Conjunto Ejecutivo	55430	15	15033	6
6433	Junta De San Juan	55430	15	15033	17
6434	Jardines De Santa Clara	55450	15	15033	10
6435	Prados De Santa Clara	55450	15	15033	10
6436	Conjunto Guanajuato	55458	15	15033	6
6437	America Santa Clara	55459	15	15033	4
6438	Faja De Oro	55490	15	15033	4
6439	Miguel Hidalgo	55490	15	15033	4
6440	Finca San Miguel	55490	15	15033	17
6441	Heroes De La Independencia	55498	15	15033	4
6442	Conjunto Tepeyac Hidalgo	55500	15	15033	6
6443	Buenavista	55506	15	15033	4
6444	La Palma	55507	15	15033	4
6445	Ampliacion Coanalco	55508	15	15033	4
6446	Coanalco Buenavista	55508	15	15033	4
6447	La Presa	55509	15	15033	4
6448	Plan De Ayala	55509	15	15033	4
6449	Tablas Del Pozo	55510	15	15033	4
6450	Tepeolulco	55510	15	15033	4
6451	El Pozo	55510	15	15033	4
6452	Los Bordos	55515	15	15033	4
6453	La Teja	55515	15	15033	4
6454	Boca Barranca	55516	15	15033	4
6455	El Mirador	55517	15	15033	4
6456	La Aguita	55518	15	15033	4
6457	La Lomita	55518	15	15033	4
6458	Arboledas De Xalostoc	55518	15	15033	4
6459	San Andres De La Canada	55519	15	15033	14
6460	La Esperanza	55519	15	15033	4
6461	Carlos Hank Gonzalez	55520	15	15033	4
6462	El Gallito	55530	15	15033	4
6463	San Jaco (El Gallito)	55530	15	15033	4
6464	Santa Clara	55530	15	15033	17
6465	El Gallito	55530	15	15033	17
6466	Santa Clara Coatitla	55540	15	15033	14
6467	Real De Santa Clara	55540	15	15033	17
6468	Rinconada De Santa Clara	55540	15	15033	17
6469	Santa Clara	55547	15	15033	20
6470	Area Zapotecas	55548	15	15033	4
6471	Cantera Guadalupana	55548	15	15033	4
6472	Dos De Octubre	55548	15	15033	4
6473	Area Santa Cruz	55549	15	15033	4
6474	Paseos De La Laguna	55600	15	15120	10
6475	Zumpango	55600	15	15120	10
6476	Santiago 1Ra. Seccion	55600	15	15120	2
6477	San Sebastian	55600	15	15120	14
6478	Independencia	55600	15	15120	4
6479	San Juan	55600	15	15120	2
6480	Santa Rosa	55600	15	15120	10
6481	Del Bosque	55600	15	15120	10
6482	San Miguel	55600	15	15120	2
6483	Magisterial	55600	15	15120	4
6484	Santiago 2Da. Seccion	55600	15	15120	2
6485	San Miguel (Camino A Bata)	55600	15	15120	2
6486	San Lorenzo	55604	15	15120	2
6487	Hombres Ilustres	55604	15	15120	4
6488	Portales De San Juan	55604	15	15120	10
6489	Unidad Familiar C.T.C. De Jaltenco	55604	15	15120	10
6490	San Miguel (Camino A Valle Hermoso)	55604	15	15120	2
6491	Santa Maria El Llano	55605	15	15120	4
6492	San Antonio De Las Arenas	55605	15	15120	4
6493	Ctc De Zumpango (Santa Maria)	55605	15	15120	17
6494	Santa Maria	55606	15	15120	2
6495	San Marcos	55606	15	15120	2
6496	Pueblo Nuevo De San Pedro	55606	15	15120	4
6497	San Marcos Del Llano	55606	15	15120	7
6498	Paseos Del Lago Ii	55607	15	15120	10
6499	Jardines Del Lago	55607	15	15120	10
6500	Primero De Mayo	55607	15	15120	4
6501	Villas 2000	55607	15	15120	10
6502	Fovissste	55607	15	15120	10
6503	Paseos Del Lago	55607	15	15120	10
6504	Nuevo Paseos De San Juan	55607	15	15120	10
6505	San Pedro De La Laguna	55609	15	15120	2
6506	Santa Maria Cuevas	55610	15	15120	14
6507	El Rincon	55610	15	15120	2
6508	Espana (Cuevas)	55610	15	15120	2
6509	Loma Larga (Barrio De Loma Larga)	55613	15	15120	2
6510	Villas De Zumpango	55614	15	15120	10
6511	Jardines De La Laguna	55614	15	15120	10
6512	Solares	55614	15	15120	10
6513	Jardines De Girasoles	55614	15	15120	10
6514	Nuevo Zumpango	55614	15	15120	10
6515	Valle De Los Lirios	55614	15	15120	10
6516	Santa Maria	55614	15	15120	10
6517	Villas De La Laguna	55614	15	15120	10
6518	La Trinidad	55614	15	15120	10
6519	El Nido	55614	15	15120	10
6520	Los Romeros	55614	15	15120	4
6521	San Miguel Bocanegra	55619	15	15120	14
6522	El Colorado	55620	15	15120	4
6523	La Soledad	55620	15	15120	15
6524	San Jose De La Loma	55620	15	15120	4
6525	El Potrero	55627	15	15120	4
6526	Santa Maria De Guadalupe	55628	15	15120	4
6527	San Pedro (Zitlaltepec)	55628	15	15120	2
6528	San Miguel (Zitlaltepec)	55628	15	15120	2
6529	Santa Maria (Zitlaltepec)	55628	15	15120	2
6530	San Lorenzo (Zitlaltepec)	55628	15	15120	2
6531	Lazaro Cardenas	55629	15	15120	4
6532	Jardines De Acacias	55630	15	15120	10
6533	San Bartolo Cuautlalpan	55630	15	15120	14
6534	Los Alcanfores	55630	15	15120	4
6535	San Juan De Guadalupe	55630	15	15120	4
6536	La Esmeralda	55630	15	15120	10
6537	Ex Hacienda De Guadalupe	55630	15	15120	17
6538	Santa Fe	55630	15	15120	10
6539	Olmos	55630	15	15120	10
6540	El Solar	55630	15	15120	4
6541	Ampliacion Jardines De San Bartolo	55630	15	15120	4
6542	Miltenco	55630	15	15120	2
6543	Paseos De San Juan	55634	15	15120	10
6544	Santa Lucia	55634	15	15120	4
6545	Jardines De Magnolias	55635	15	15120	10
6546	Jardines De Castalias	55635	15	15120	10
6547	Ejido San Bartolo	55635	15	15120	15
6548	Buenavista	55635	15	15120	15
6549	Los Hornos	55635	15	15120	4
6550	Arbolada Los Sauces	55635	15	15120	10
6551	Las Plazas	55635	15	15120	10
6552	Hacienda Los Encinos	55635	15	15120	10
6553	Santa Isabel	55635	15	15120	10
6554	Letigio	55635	15	15120	4
6555	Los Rivero	55636	15	15120	4
6556	Pueblo Nuevo De Morelos	55636	15	15120	4
6557	La Noria	55637	15	15120	10
6558	Santa Cecilia	55637	15	15120	10
6559	Santa Lucia Base Aerea Militar	55640	15	15120	19
6560	Adolfo Lopez Mateos	55650	15	15096	4
6561	San Miguel	55650	15	15096	2
6562	Tequixquiac Centro	55650	15	15096	14
6563	Ex-Hacienda San Sebastian	55650	15	15096	15
6564	Tlapanaloya	55653	15	15096	14
6565	La Rinconada	55653	15	15096	2
6566	Monte Alto	55653	15	15096	2
6567	La Esperanza	55653	15	15096	4
6568	San Jose	55654	15	15096	2
6569	El Crucero	55654	15	15096	2
6570	La Heredad	55654	15	15096	2
6571	El Refugio	55655	15	15096	2
6572	Palo Grande	55655	15	15096	2
6573	Ejidal General Wenceslao Labra	55656	15	15096	4
6574	San Mateo	55657	15	15096	2
6575	El Cenicero	55657	15	15096	2
6576	Apaxco De Ocampo	55660	15	15010	14
6577	Arboledas	55660	15	15010	4
6578	23 De Noviembre	55660	15	15010	4
6579	Olimpica	55660	15	15010	4
6580	Santa Cecilia	55663	15	15010	4
6581	3 De Mayo	55663	15	15010	4
6582	Coyotillos	55664	15	15010	2
6583	Juarez	55664	15	15010	4
6584	San Jose Tena	55664	15	15010	16
6585	Perez De Galeana	55665	15	15010	2
6586	Tablon Chico (Tabloncito)	55666	15	15010	15
6587	Loma Bonita	55666	15	15010	4
6588	Los Arbolitos	55666	15	15010	4
6589	La Tarjea	55666	15	15010	8
6590	Tablon Grande	55666	15	15010	4
6591	Santa Maria Apaxco	55667	15	15010	14
6592	El Mirador	55667	15	15010	4
6593	El Pisquay	55667	15	15010	2
6594	La Ermita	55667	15	15010	4
6595	Ejidos De Santa Maria	55667	15	15010	4
6596	Roma	55670	15	15036	4
6597	Centenario	55670	15	15036	4
6598	Espana	55670	15	15036	4
6599	Huicalco	55670	15	15036	4
6600	Hueypoxtla	55670	15	15036	14
6601	Juarez	55670	15	15036	4
6602	Casa Blanca (Ex-Hacienda Casa Blanca)	55676	15	15036	14
6603	San Miguel Tepetates	55679	15	15036	4
6604	Santa Maria Ajoloapan	55679	15	15036	14
6605	San Francisco Zacacalco	55680	15	15036	14
6606	Tianguistongo	55683	15	15036	14
6607	San Pedro La Gloria	55684	15	15036	15
6608	Tezontlalpa De Zapata (Tezontlalpan)	55685	15	15036	14
6609	Nopala (Guadalupe Nopala)	55689	15	15036	14
6610	Jilotzingo	55690	15	15036	14
6611	El Carmen	55694	15	15036	14
6612	Emiliano Zapata (San Jose Bata)	55697	15	15036	14
6613	Residencial Paraiso I	55700	15	15020	5
6614	Residencial Paraiso Ii	55700	15	15020	5
6615	El Vergel	55700	15	15020	5
6616	Residencial Sirapark	55700	15	15020	5
6617	Hacienda Cruztitla I	55700	15	15020	6
6618	Fuentes De San Francisco	55700	15	15020	5
6619	Las Hiedras	55700	15	15020	5
6620	San Francisco Coacalco	55700	15	15020	14
6621	Zacuautitla	55700	15	15020	4
6622	El Laurel (El Gigante)	55700	15	15020	6
6623	Conjunto Salamanca	55700	15	15020	5
6624	Bonito Coacalco	55700	15	15020	5
6625	Residencial Hacienda Capultitla	55700	15	15020	5
6626	La Cualac	55700	15	15020	5
6627	Residencial Santander	55700	15	15020	10
6628	Rincon Colonial Coacalco	55700	15	15020	5
6629	Hacienda Las Garzas	55700	15	15020	6
6630	El Toloache	55700	15	15020	5
6631	Privadas Coacalco	55700	15	15020	5
6632	Bonito Coacalco I (La Cruz)	55700	15	15020	5
6633	Colonial Coacalco	55700	15	15020	6
6634	Hacienda Cruztitla Ii	55700	15	15020	6
6635	Parque Taxco Viejo	55700	15	15020	5
6636	Residencial Bonito La Loma Ii	55700	15	15020	6
6637	Villa Florencia	55700	15	15020	5
6638	Chabacano	55700	15	15020	10
6639	Real De Coacalco	55700	15	15020	5
6640	Republica Mexicana	55705	15	15020	4
6641	El Obelisco	55707	15	15020	6
6642	La Cima	55707	15	15020	5
6643	Ejidal Canuto Luna	55707	15	15020	4
6644	Calpulli Del Valle	55707	15	15020	6
6645	Ex-Rancho San Felipe	55707	15	15020	4
6646	Lomas San Felipe	55707	15	15020	4
6647	Hidalgo	55708	15	15020	4
6648	Coor Coacalco	55709	15	15020	17
6649	El Gigante	55709	15	15020	4
6650	Villas Gigante	55709	15	15020	10
6651	Conjunto San Diego	55709	15	15020	5
6652	Residencial Las Dalias I,Ii,Iii Y Iv	55710	15	15020	10
6653	Villa De Las Flores 1A Seccion (Unidad Coacalco)	55710	15	15020	10
6654	Villa De Las Flores 2A Seccion (Unidad Coacalco)	55710	15	15020	10
6655	Rancho La Providencia	55710	15	15020	6
6656	Arcos Las Torres	55710	15	15020	5
6657	Las Rosas	55710	15	15020	6
6658	Seccion Jardin "Las Plazas" (Unidad Coacalco)	55710	15	15020	10
6659	San Francisco Coacalco (Seccion Hacienda)	55712	15	15020	6
6660	Los Heroes Coacalco	55712	15	15020	10
6661	Dalias	55712	15	15020	6
6662	La Floresta	55713	15	15020	5
6663	Rincon De Las Fuentes	55713	15	15020	5
6664	Rinconada Coacalco	55713	15	15020	5
6665	Villa De Reyes	55713	15	15020	5
6666	Ampliacion Villa De Reyes	55713	15	15020	4
6667	Residencial Plaza Coacalco	55714	15	15020	5
6668	Rincon Coahuilense	55714	15	15020	5
6669	San Lorenzo Tetlixtac	55714	15	15020	14
6670	Ninos Heroes	55714	15	15020	5
6671	Los Almendros	55714	15	15020	5
6672	Hacienda San Pablo	55714	15	15020	6
6673	Potrero Ii	55714	15	15020	5
6674	Los Olivos	55714	15	15020	5
6675	Tetlacolili	55714	15	15020	5
6676	Santa Maria Magdalena Huizachitla	55715	15	15020	14
6677	Los Sabinos Ii	55715	15	15020	10
6678	Jardines De San Jose 1A Secc	55716	15	15020	10
6679	Jardines De San Jose 2A Secc	55716	15	15020	10
6680	Seccion Las Villas (Unidad Coacalco)	55716	15	15020	10
6681	Ex-Hacienda San Felipe 1A. Seccion	55717	15	15020	6
6682	Rancho La Palma 1A Seccion	55717	15	15020	6
6683	Bosques Del Valle 1A Seccion	55717	15	15020	10
6684	Bosques Del Valle 2A Seccion	55717	15	15020	10
6685	Periodistas Revolucionarios	55717	15	15020	6
6686	El Laurel	55717	15	15020	5
6687	Los Portales Oriente	55717	15	15020	17
6688	Ex-Hacienda San Felipe 2A. Seccion	55717	15	15020	6
6689	Rancho La Palma 2A Seccion	55717	15	15020	6
6690	Rancho La Palma 3A Seccion	55717	15	15020	6
6691	El Chaparral	55717	15	15020	5
6692	Ex-Hacienda San Felipe 3A. Seccion	55717	15	15020	6
6693	Las Bugambilias	55717	15	15020	6
6694	Los Portales Poniente	55717	15	15020	17
6695	Rancho La Palma 4A. Seccion	55717	15	15020	6
6696	Parque Industrial Zi-1 Y Zi-2	55718	15	15020	20
6697	Potrero Popular I	55718	15	15020	4
6698	Potrero La Laguna 1A Seccion	55718	15	15020	17
6699	Potrero La Laguna 2A Seccion	55718	15	15020	17
6700	Jose Maria Morelos Y Pavon	55718	15	15020	17
6701	Santa Maria Ii	55718	15	15020	6
6702	Las Garzas	55718	15	15020	10
6703	Potrero I	55718	15	15020	5
6704	Joyas De Coacalco	55718	15	15020	5
6705	Los Cedros I Y Ii	55718	15	15020	10
6706	La Guadalupana	55718	15	15020	5
6707	Privada Las Garzas	55718	15	15020	6
6708	Santa Maria Iii	55718	15	15020	6
6709	Potrero Popular Ii	55718	15	15020	4
6710	El Pantano	55719	15	15020	10
6711	San Rafael Coacalco	55719	15	15020	17
6712	Rinconada San Felipe Ii	55719	15	15020	6
6713	Santa Maria I	55719	15	15020	6
6714	Rinconada San Felipe I	55719	15	15020	6
6715	Plaza Las Flores	55719	15	15020	10
6716	Parque Residencial Coacalco 1A Seccion	55720	15	15020	10
6717	Parque Residencial Coacalco 2A Seccion	55720	15	15020	10
6718	Parque Residencial Coacalco 3A Seccion	55720	15	15020	10
6719	Camino Real El Granero	55726	15	15020	10
6720	Villa Florida	55726	15	15020	6
6721	Granjas San Cristobal	55726	15	15020	10
6722	Hacienda Del Teruel	55726	15	15020	5
6723	Star I	55726	15	15020	5
6724	Star Ii	55726	15	15020	5
6725	La Vista	55726	15	15020	6
6726	Valle Florido	55726	15	15020	10
6727	Las Brisas	55728	15	15020	5
6728	El Granero	55728	15	15020	4
6729	Coor Granjas	55728	15	15020	17
6730	El Oasis	55728	15	15020	6
6731	Los Sabinos I	55729	15	15020	10
6732	Sitatyr	55729	15	15020	5
6733	Villa Las Manzanas	55730	15	15020	5
6734	Lomas De Coacalco 1A. Seccion	55736	15	15020	10
6735	Lomas De Coacalco 2A. Seccion (Bosques)	55736	15	15020	10
6736	Basurero Municipal (La Aurora)	55736	15	15020	8
6737	Jalatlaco	55737	15	15020	6
6738	Mediterraneo	55737	15	15020	5
6739	Arte Y Publicidad Miguel Hidalgo	55738	15	15020	6
6740	Loma Bonita	55738	15	15020	4
6741	Asociacion De Comerciantes De Coacalco	55738	15	15020	5
6742	Hacienda Taxco Viejo	55738	15	15020	5
6743	El Ranchito (Imevis)	55738	15	15020	4
6744	Los Acuales	55739	15	15020	4
6745	Ejido Santa Ana	55740	15	15081	4
6746	Tecamac De Felipe Villanueva Centro	55740	15	15081	14
6747	El Calvario	55740	15	15081	2
6748	Galaxias El Llano	55740	15	15081	10
6749	Real Granada	55743	15	15081	10
6750	Isidro Fabela	55743	15	15081	4
6751	Rancho La Luz	55743	15	15081	5
6752	La Palma	55743	15	15081	4
6753	Hacienda Del Bosque	55743	15	15081	10
6754	San Nicolas La Redonda	55743	15	15081	10
6755	San Pedro Potzohuacan	55744	15	15081	14
6756	Real Granada Iv	55745	15	15081	10
6757	Reserva Castilla	55745	15	15081	10
6758	San Jeronimo Xonacahuacan	55745	15	15081	14
6759	Ampliacion San Jeronimo	55745	15	15081	4
6760	Nuevo Mexico	55745	15	15081	4
6761	Jardines De Xonacahuacan	55745	15	15081	4
6762	Ex Hacienda San Miguel Tenopala	55746	15	15081	15
6763	Rancho La Capilla	55746	15	15081	10
6764	Real Belmonte	55746	15	15081	10
6765	Club De Polo (Rancho Azul)	55746	15	15081	16
6766	Santa Cruz Tecamac	55746	15	15081	10
6767	San Pablo Tecalco	55747	15	15081	14
6768	San Isidro Citlalcoatl	55747	15	15081	4
6769	Jema	55748	15	15081	10
6770	San Jose	55748	15	15081	4
6771	San Martin Azcatepec	55748	15	15081	4
6772	San Mateo Tecalco	55748	15	15081	4
6773	Ejido De Tecamac	55748	15	15081	4
6774	Primero De Marzo	55748	15	15081	4
6775	Los Olivos	55748	15	15081	4
6776	Los Olivos	55748	15	15081	10
6777	Ampliacion Ejido De Tecamac	55748	15	15081	4
6778	Montecarlo	55749	15	15081	10
6779	5 De Mayo	55749	15	15081	4
6780	Hueyotenco	55749	15	15081	4
6781	Nueva Santa Maria	55749	15	15081	4
6782	Villa Del Real	55749	15	15081	10
6783	Ampliacion 5 De Mayo	55749	15	15081	4
6784	La Nopalera	55749	15	15081	4
6785	Electricistas	55749	15	15081	4
6786	Sierra Hermosa	55749	15	15081	10
6787	Texcaltitla	55749	15	15081	4
6788	Ixotitla	55749	15	15081	4
6789	Vista Hermosa	55749	15	15081	4
6790	Del Catillo	55749	15	15081	10
6791	Jardines De Tecamac	55749	15	15081	10
6792	El Tanque	55750	15	15081	4
6793	Santa Maria Ajoloapan	55750	15	15081	14
6794	San Juan Pueblo Nuevo	55752	15	15081	14
6795	Santo Domingo Ajoloapan	55754	15	15081	14
6796	Paseos De Tecamac	55754	15	15081	10
6797	Loma De San Jeronimo (Ampliacion Santo Domingo)	55754	15	15081	4
6798	Los Reyes Acozac	55755	15	15081	14
6799	La Campina	55755	15	15081	4
6800	Buenavista	55755	15	15081	4
6801	Guadalupe De Reyes Acozac	55755	15	15081	2
6802	La Michapa	55755	15	15081	4
6803	La Palma De Reyes	55755	15	15081	4
6804	Progreso	55755	15	15081	4
6805	El Calvario De Reyes Acozac	55755	15	15081	2
6806	San Miguel	55755	15	15081	4
6807	San Lucas Xolox	55757	15	15081	14
6808	Ejidal	55757	15	15081	4
6809	Ampliacion La Palma (Zona Industrial)	55758	15	15081	20
6810	San Francisco Cuautliquixca	55760	15	15081	14
6811	Santa Maria Ozumbilla	55760	15	15081	14
6812	Norchuca	55760	15	15081	4
6813	Mexicanos Unidos	55760	15	15081	10
6814	Magisterial	55760	15	15081	4
6815	Atlautenco	55760	15	15081	4
6816	El Calvario De Ozumbilla	55760	15	15081	2
6817	Portal Ojo De Agua	55760	15	15081	10
6818	Vitalia	55763	15	15081	10
6819	Los Heroes Tecamac	55763	15	15081	17
6820	Margarito F. Ayala	55764	15	15081	4
6821	Los Heroes Tecamac Ii	55764	15	15081	17
6822	Los Heroes Ozumbilla	55764	15	15081	17
6823	Nuevo Paraiso	55764	15	15081	4
6824	Los Heroes San Pablo	55765	15	15081	10
6825	Nueva Tlalnepantla	55765	15	15081	4
6826	Esmeralda	55765	15	15081	4
6827	Lomas De Tecamac	55765	15	15081	10
6828	La Canada	55765	15	15081	4
6829	Jesus Romero Flores	55765	15	15081	4
6830	Granjas Valle De Guadalupe	55765	15	15081	4
6831	Mexico Independiente	55765	15	15081	4
6832	21 De Agosto	55765	15	15081	4
6833	10 De Junio	55765	15	15081	4
6834	Soto Y Gama	55765	15	15081	4
6835	Ampliacion Ozumbilla	55766	15	15081	4
6836	Conjunto Urbano Real Verona	55767	15	15081	10
6837	Real Toscana	55767	15	15081	10
6838	Punta Palermo	55767	15	15081	10
6839	Bosques De Los Heroes	55767	15	15081	10
6840	Paseos Del Bosque	55767	15	15081	10
6841	Real Carrara	55767	15	15081	10
6842	Real Alcala	55767	15	15081	10
6843	Alcazar	55767	15	15081	10
6844	Quinta Versalles	55767	15	15081	10
6845	Real Vizcaya	55767	15	15081	10
6846	Loma Bonita	55767	15	15081	4
6847	Santa Cruz	55767	15	15081	4
6848	Los Arcos	55767	15	15081	4
6849	Real Del Sol	55767	15	15081	10
6850	Real Del Cid	55767	15	15081	10
6851	Real Castell	55767	15	15081	10
6852	Real Firenze	55767	15	15081	10
6853	Valle San Pedro Urbi Villa Del Campo	55767	15	15081	10
6854	Cuauhtemoc	55768	15	15081	4
6855	Lomas De Ozumbilla	55768	15	15081	4
6856	San Antonio (De San Francisco Cuautliquixca)	55768	15	15081	4
6857	La Azteca	55768	15	15081	4
6858	Vista Hermosa (De Ozumbilla)	55768	15	15081	4
6859	Tezontla	55768	15	15081	4
6860	San Pedro (El Terremoto)	55770	15	15081	4
6861	Rinconada San Pedro	55770	15	15081	10
6862	Ojo De Agua	55770	15	15081	10
6863	San Pedro Atzompa	55770	15	15081	14
6864	Hacienda Provenzal	55773	15	15081	6
6865	Lomas De San Pedro Atzompa	55776	15	15081	4
6866	Ampliacion De La Concepcion	55778	15	15081	4
6867	San Andres Jaltenco	55780	15	15044	14
6868	La Lagunilla	55780	15	15044	2
6869	San Martin	55780	15	15044	2
6870	Alborada Jaltenco Ctm Xi	55783	15	15044	17
6871	Pro Vivienda	55783	15	15044	4
6872	Bahias De Jaltenco	55783	15	15044	4
6873	Privadas Del Sol	55783	15	15044	10
6874	San Juan Zacazontla	55785	15	15125	4
6875	Las Chinampas	55785	15	15125	4
6876	Valle Verde	55785	15	15125	4
6877	Pemex	55785	15	15125	4
6878	Santa Maria Tonanitla	55785	15	15125	14
6879	Villas De Santa Maria	55785	15	15125	10
6880	La Asuncion	55786	15	15125	4
6881	Villas De Tonanitla	55787	15	15125	10
6882	Ejido De Santana	55790	15	15059	4
6883	San Miguel Jaltocan	55790	15	15059	14
6884	Central	55790	15	15059	2
6885	Las Malvinas	55793	15	15059	4
6886	San Esteban Ecatitlan	55793	15	15059	2
6887	San Francisco Molonco	55793	15	15059	2
6888	San Pedro Miltenco	55793	15	15059	2
6889	Macan	55794	15	15059	15
6890	Terrenos Comunales Xaltocan	55794	15	15059	4
6891	Compuerta Oriente	55795	15	15059	4
6892	Laguna	55795	15	15059	11
6893	Los Pastales	55795	15	15059	15
6894	Paseos Del Valle	55796	15	15059	10
6895	Villas De Nextlalpan	55796	15	15059	10
6896	Ex-Hacienda Santa Ines	55796	15	15059	10
6897	Los Aguiluchos	55796	15	15059	4
6898	Pozos Y Vias (Fraccion Diecisiete A)	55796	15	15059	4
6899	Prados San Francisco	55796	15	15059	4
6900	San Antonio (El Oasis)	55796	15	15059	15
6901	Tierra De Santa Ines	55796	15	15059	15
6902	Santiago Atocan	55797	15	15059	14
6903	San Juan Atenanco	55797	15	15059	2
6904	San Mateo Acuitlapilco	55799	15	15059	14
6905	Cuatro Caballerias	55799	15	15059	4
6906	Teotihuacan De Arista Centro	55800	15	15092	14
6907	Acatitla	55803	15	15092	4
6908	Colatitla	55803	15	15092	4
6909	Nueva San Pedro	55803	15	15092	4
6910	Huepalco	55803	15	15092	4
6911	El Tejocote	55803	15	15092	4
6912	Purificacion	55804	15	15092	14
6913	Puxtla	55805	15	15092	14
6914	Nueva Teotihuacan	55806	15	15092	4
6915	Nueva Evangelista	55806	15	15092	4
6916	El Mirador	55807	15	15092	4
6917	Villas De Teotihuacan	55807	15	15092	14
6918	San Juan Teotihuacan (El Cuartel)	55807	15	15092	8
6919	Santa Maria Cozotlan	55810	15	15092	14
6920	Oxtoyahuatl (Barrio Purificacion)	55810	15	15092	7
6921	San Juan Evangelista	55816	15	15092	14
6922	El Portal	55816	15	15092	10
6923	Loma Del Cerro Colorado	55817	15	15092	4
6924	San Francisco Mazapa	55820	15	15092	14
6925	San Sebastian Xolalpa	55824	15	15092	14
6926	Ampliacion Ejidal Tlajinga	55825	15	15092	4
6927	Ampliacion San Francisco	55826	15	15092	4
6928	San Juan Teotihuacan Zona Arqueologica	55829	15	15092	8
6929	San Lorenzo Tlalmimilolpan	55830	15	15092	14
6930	De Los Deportes	55830	15	15092	4
6931	Del Valle	55830	15	15092	4
6932	El Potrero	55833	15	15092	4
6933	La Ventilla	55833	15	15092	4
6934	Santiago Atlatongo	55834	15	15092	14
6935	Santa Maria Coatlan	55835	15	15092	14
6936	Santa Maria Coatlan	55835	15	15092	7
6937	Nueva Santa Maria	55835	15	15092	4
6938	Santa Catarina	55835	15	15092	4
6939	Metepec (Estacion Metepec)	55835	15	15092	15
6940	San Sebastian	55836	15	15092	7
6941	San Lorenzo	55837	15	15092	7
6942	El Potrero (Ejido Purificacion)	55838	15	15092	7
6943	Atlatongo	55838	15	15092	7
6944	Santa Maria Maquixco	55840	15	15092	4
6945	Ampliacion Ejidal Maquixco	55840	15	15092	4
6946	San Agustin Actipac	55843	15	15092	14
6947	Ampliacion Cadena Maquixco	55843	15	15092	4
6948	El Cayahual	55843	15	15092	4
6949	Hacienda Cadena	55844	15	15092	17
6950	Palomar Maquixco	55845	15	15092	4
6951	Palomar Atlatongo	55845	15	15092	4
6952	Tercera Seccion De Atlatongo (Cerro Ocuilan)	55845	15	15092	7
6953	Santiago Zacualuca	55846	15	15092	14
6954	San Isidro Del Progreso	55847	15	15092	14
6955	San Martin De Las Piramides Centro	55850	15	15075	14
6956	San Martin	55850	15	15075	7
6957	Ixtlahuaca	55852	15	15075	14
6958	Santa Maria Tezompa	55852	15	15075	14
6959	Alvaro Obregon	55852	15	15075	4
6960	El Saltito	55852	15	15075	15
6961	Cozotlan Norte	55853	15	15075	4
6962	San Antonio De Las Palmas	55853	15	15075	2
6963	Tlachinolpa	55853	15	15075	15
6964	San Marcos Cerro Gordo	55854	15	15075	4
6965	La Noria	55854	15	15075	15
6966	San Jose Cerro Gordo	55854	15	15075	15
6967	Chimalpa (Kilometro 34 Carretera Mexico-Tulancingo)	55855	15	15075	15
6968	San Pablo Ixquitlan	55855	15	15075	14
6969	Predio Palma Y Raya	55855	15	15075	15
6970	Tlacatecpan	55855	15	15075	15
6971	Las Erres (Club Campestre Teotihuacan)	55855	15	15075	16
6972	Santa Maria Palapa	55856	15	15075	14
6973	Santiago Tepetitlan	55859	15	15075	14
6974	Acolman De Nezahualcoyotl Centro	55870	15	15002	4
6975	Los Pinos	55870	15	15002	17
6976	La Virgen	55870	15	15002	17
6977	Tenango	55875	15	15002	14
6978	Emiliano Zapata	55875	15	15002	14
6979	Santa Catarina	55875	15	15002	14
6980	Lomas De Santa Catarina	55875	15	15002	4
6981	La Gitana	55875	15	15002	17
6982	Santa Maria Acolman	55880	15	15002	14
6983	San Juanico	55880	15	15002	14
6984	San Bartolo	55880	15	15002	14
6985	San Bartolo El Chico	55880	15	15002	4
6986	San Jose	55880	15	15002	4
6987	Los Reyes	55880	15	15002	4
6988	Santa Maria Y Potreritos (La Represa)	55880	15	15002	7
6989	Ampliacion Lazaro Cardenas	55882	15	15002	4
6990	Lazaro Cardenas	55882	15	15002	4
6991	Los Angeles	55882	15	15002	4
6992	Radio Faro Totolcingo	55882	15	15002	4
6993	Ampliacion Los Angeles	55882	15	15002	4
6994	Paraje El Faro	55882	15	15002	4
6995	Geovillas De Terranova 1A Seccion	55883	15	15002	10
6996	Real Del Valle 1Ra. Seccion	55883	15	15002	10
6997	Las Brisas	55883	15	15002	4
6998	Laguna De Chiconautla	55883	15	15002	4
6999	Geovillas De Terranova 2A Seccion	55883	15	15002	10
7000	Real Del Valle 2A Seccion	55883	15	15002	10
7001	Anahuac 1A Secc	55884	15	15002	4
7002	Anahuac 2A Secc	55884	15	15002	4
7003	El Potrero	55884	15	15002	4
7004	San Miguel Totolcingo	55884	15	15002	14
7005	Santa Cruz	55884	15	15002	4
7006	La Era	55884	15	15002	4
7007	Plan De Guadalupe	55884	15	15002	4
7008	El Olivo	55884	15	15002	4
7009	Las Cazuelas	55884	15	15002	4
7010	Totolzingo	55884	15	15002	7
7011	Privadas De Santa Catarina	55885	15	15002	10
7012	Granjas Familiares	55885	15	15002	14
7013	Tepexpan	55885	15	15002	14
7014	Chimalpa	55885	15	15002	4
7015	Stunam	55885	15	15002	10
7016	La Lola	55885	15	15002	17
7017	La Lagunilla	55885	15	15002	17
7018	San Martin (Stunam)	55885	15	15002	17
7019	Los Reyes	55885	15	15002	2
7020	Mision San Agustin	55885	15	15002	6
7021	La Cazuela Tepexpan (Santa Maria Magdalena)	55885	15	15002	7
7022	Tepexpan (San Luis Grande)	55885	15	15002	7
7023	Benito Juarez	55886	15	15002	4
7024	Cuanalan	55886	15	15002	14
7025	Tetexcala	55886	15	15002	4
7026	Santa Maria De Guadalupe	55886	15	15002	4
7027	Loma Bonita	55886	15	15002	4
7028	Nueva Colonia El Calvario	55887	15	15002	4
7029	El Pastal (San Damian)	55887	15	15002	4
7030	Ejido De San Marcos Nepantla	55887	15	15002	4
7031	Las Huertas (Pozo San Isidro)	55887	15	15002	4
7032	San Marcos Nepantla	55887	15	15002	14
7033	Besana De Santa Catarina Y Tepango	55887	15	15002	16
7034	Pirules	55888	15	15002	4
7035	Guerrero	55888	15	15002	4
7036	Prados De San Juan	55888	15	15002	4
7037	San Marcos	55890	15	15002	7
7038	San Mateo Chipiltepec	55890	15	15002	14
7039	Loma Linda	55890	15	15002	4
7040	Pilares	55890	15	15002	4
7041	Ahuaxtla	55890	15	15002	4
7042	San Mateo (Pasando La Via)	55893	15	15002	7
7043	San Pedro Tepetitlan	55894	15	15002	14
7044	El Ranchito	55894	15	15002	4
7045	San Lucas Tepango	55895	15	15002	14
7046	San Miguel Xometla	55895	15	15002	14
7047	La Concepcion (Xometla)	55895	15	15002	4
7048	Quinta Las Flores	55895	15	15002	4
7049	El Calvario Acolman	55896	15	15002	7
7050	San Francisco Zacango	55899	15	15002	14
7051	Otumba De Gomez Farias	55900	15	15065	14
7052	El Chabacano	55900	15	15065	4
7053	Xamimilolpa (Xolpa)	55913	15	15065	2
7054	El Ranchito	55913	15	15065	4
7055	Estado De Mexico	55913	15	15065	4
7056	Infonavit San Esteban	55913	15	15065	17
7057	La Trinidad	55913	15	15065	2
7058	La Estacion	55913	15	15065	4
7059	Adolfo Lopez Mateos	55913	15	15065	4
7060	El Rosario	55914	15	15065	4
7061	Magisterial	55914	15	15065	17
7062	San Cosme	55914	15	15065	2
7063	Puentes Cuates	55914	15	15065	2
7064	San Ignacio	55914	15	15065	4
7065	La Conchita	55914	15	15065	4
7066	Santiago Tolman	55920	15	15065	14
7067	La Cruz	55920	15	15065	4
7068	Coyotepec	55923	15	15065	14
7069	San Miguel Xolco	55923	15	15065	14
7070	Chacalco	55924	15	15065	4
7071	San Juan Tocuila (Tocuila)	55924	15	15065	14
7072	San Lorenzo	55924	15	15065	15
7073	Poyoxco	55924	15	15065	14
7074	Tlalmimilolpa	55924	15	15065	14
7075	Tlahuico	55924	15	15065	4
7076	Jacarandas	55924	15	15065	4
7077	Tepa Grande (Rancho Guadalupe Tepa)	55924	15	15065	4
7078	Centro De Readaptacion Social Otumba	55924	15	15065	8
7079	San Francisco Tlaltica	55925	15	15065	14
7080	Oxtotipac	55925	15	15065	14
7081	La Zumbona	55925	15	15065	15
7082	Cuautlatcingo	55926	15	15065	14
7083	Rancho El Mayorazgo	55926	15	15065	15
7084	Nueva Colonia De Axalco	55926	15	15065	4
7085	San Miguel Axalco Chico	55926	15	15065	4
7086	El Potrero	55926	15	15065	7
7087	Belem	55927	15	15065	14
7088	Altica	55927	15	15065	15
7089	Tecalco	55927	15	15065	15
7090	Zr	55927	15	15065	15
7091	San Martin Ahuatepec	55930	15	15065	14
7092	Santa Brigida	55930	15	15065	15
7093	Los Capulines	55930	15	15065	4
7094	Liberacos Uno	55930	15	15065	11
7095	Los Conquianes	55930	15	15065	11
7096	La Providencia (Florencio Juarez)	55930	15	15065	16
7097	Rancho La Puente	55930	15	15065	15
7098	San Cosme	55930	15	15065	11
7099	Xochihuacan	55934	15	15065	15
7100	San Marcos (San Marcos Tlaxuchilco)	55935	15	15065	14
7101	Buenavista	55936	15	15065	14
7102	Las Papas (Rancho De Don Jorge Olvera)	55936	15	15065	16
7103	Rancho Colorado	55936	15	15065	15
7104	Santa Barbara	55937	15	15065	14
7105	Santa Gertrudis	55937	15	15065	15
7106	San Telmo	55937	15	15065	15
7107	Coamilpa	55937	15	15065	15
7108	San Jose De Las Presas (Cuautenco)	55937	15	15065	15
7109	San Jose Coamilpa (Ejido De Otumba)	55937	15	15065	7
7110	La Escondida	55937	15	15065	7
7111	Axapusco	55940	15	15016	14
7112	Tlamapa	55940	15	15016	14
7113	San Bartolo Alto	55940	15	15016	2
7114	San Martin	55940	15	15016	2
7115	Cuauhtemoc	55940	15	15016	4
7116	San Antonio	55940	15	15016	2
7117	Soapayuca	55943	15	15016	12
7118	Tezoncalli	55943	15	15016	4
7119	La Canada	55950	15	15016	4
7120	Guadalupe Relinas	55950	15	15016	14
7121	San Felipe Zacatepec	55950	15	15016	14
7122	San Antonio Coayuca	55950	15	15016	14
7123	San Mateo	55952	15	15016	2
7124	Santa Maria Actipac	55952	15	15016	14
7125	Zacatepec	55952	15	15016	15
7126	San Pablo Xuchitl	55954	15	15016	14
7127	Santo Domingo Aztacameca	55955	15	15016	14
7128	San Nicolas Tetepantla	55955	15	15016	9
7129	Los Remedios	55956	15	15016	4
7130	San Antonio Ometusco	55960	15	15016	14
7131	San Miguel Ometusco	55963	15	15016	12
7132	Xala	55963	15	15016	14
7133	Santa Ana	55963	15	15016	15
7134	Jaltepec	55965	15	15016	14
7135	Atla (Tecuautitlan Atla)	55966	15	15016	14
7136	Hidalgo A	55970	15	15061	2
7137	Hidalgo B	55970	15	15061	2
7138	Morelos A	55970	15	15061	2
7139	Morelos B	55970	15	15061	2
7140	Vicente Guerrero	55970	15	15061	2
7141	Ex-Hacienda La Puerta	55973	15	15061	16
7142	San Felipe Teotitlan	55975	15	15061	14
7143	Huilotongo	55975	15	15061	2
7144	Tlaxixilco	55975	15	15061	2
7145	Roma	55975	15	15061	4
7146	Ex-Hacienda De Tepatepec	55975	15	15061	16
7147	Tepetzingo	55976	15	15061	15
7148	San Miguel Atepoxco	55976	15	15061	15
7149	San Felipe (Moratepec)	55976	15	15061	15
7150	Venta De Cruz	55977	15	15061	4
7151	Las Ambrises	55978	15	15061	16
7152	Santa Ines Amiltepec	55978	15	15061	9
7153	San Bartolome Actopan	55980	15	15084	14
7154	San Juan Teacalco	55980	15	15084	14
7155	San Miguel	55980	15	15084	2
7156	San Antonio	55980	15	15084	2
7157	De La Cruz	55980	15	15084	2
7158	De Dolores	55980	15	15084	2
7159	Alvaro Obregon	55980	15	15084	4
7160	El Abrojal O Barranquillas	55980	15	15084	15
7161	El Chopo	55980	15	15084	15
7162	La Presa	55980	15	15084	15
7163	Atempan	55980	15	15084	15
7164	Tepehuixco	55980	15	15084	15
7165	San Jose	55980	15	15084	2
7166	Belen	55984	15	15084	4
7167	Ocotitlan	55984	15	15084	15
7168	San Cipriano (Rancho El Piojo)	55984	15	15084	15
7169	San Ignacio	55984	15	15084	15
7170	Las Pintas	55988	15	15084	15
7171	Presa Del Rey	55989	15	15084	14
7172	Ixtlahuaca De Cuauhtemoc	55990	15	15084	14
7173	San Mateo Teopancala	55993	15	15084	14
7174	Ex Hacienda De Paula	55993	15	15084	10
7175	Santa Ana Tlachihualpa	55994	15	15084	14
7176	Axalpa	55994	15	15084	4
7177	Tontiopa	55994	15	15084	4
7178	La Estrella	55994	15	15084	15
7179	San Luis Tecuautitlan	55995	15	15084	14
7180	San Luis	55995	15	15084	4
7181	Mihuacan	55995	15	15084	15
7182	Santa Maria Maquixco (El Alto)	55996	15	15084	15
7183	San Cristobal Colhuacan	55997	15	15084	15
7184	San Miguel Atlamajac	55998	15	15084	14
7185	El Tejocote	55998	15	15084	7
7186	Tezoyuca	56000	15	15100	14
7187	Buenos Aires	56003	15	15100	2
7188	Ejido El Rosario	56004	15	15100	4
7189	Resurreccion	56004	15	15100	2
7190	La Ascension	56005	15	15100	2
7191	Santiago	56006	15	15100	2
7192	El Oasis	56006	15	15100	2
7193	Ejido De Las Casas Viejas	56007	15	15100	4
7194	El Ejido San Felipe (Calle De La Mina)	56007	15	15100	4
7195	San Felipe	56007	15	15100	2
7196	Ampliacion Tezoyuca	56010	15	15100	4
7197	Tequisistlan	56020	15	15100	14
7198	Guadalupano (Ejido Tequisistlan)	56023	15	15100	2
7199	De Tequisistlan Primero	56024	15	15100	7
7200	San Andres Chiautla Centro	56030	15	15028	4
7201	San Sebastian	56030	15	15028	2
7202	San Juan	56030	15	15028	2
7203	Pueblo Nuevo	56030	15	15028	2
7204	San Francisco	56030	15	15028	2
7205	Huitznahuac	56030	15	15028	14
7206	Santa Catarina	56030	15	15028	2
7207	San Antonio	56030	15	15028	5
7208	Residencial San Andres	56030	15	15028	10
7209	California	56030	15	15028	10
7210	Residencial San Luis	56030	15	15028	10
7211	Santiago Chimalpa (Chimalpa)	56033	15	15028	14
7212	Ixquitlan	56033	15	15028	2
7213	San Bartolo	56034	15	15028	2
7214	La Concepcion	56035	15	15028	4
7215	Ocopulco	56035	15	15028	14
7216	La Frontera	56035	15	15028	4
7217	Atenguillo	56036	15	15028	14
7218	Amajac	56036	15	15028	2
7219	Residencial Los Pirules	56036	15	15028	10
7220	San Alberto	56037	15	15028	10
7221	Nonoalco	56037	15	15028	14
7222	Arboledas	56037	15	15028	10
7223	Chiautla (Colonia Guadalupe)	56038	15	15028	7
7224	San Lucas Huitzilhuacan	56040	15	15028	14
7225	Tepetitlan	56040	15	15028	14
7226	Tlaltecahuacan	56040	15	15028	14
7227	Papalotla	56050	15	15069	14
7228	Belem	56053	15	15069	2
7229	Chimalpa	56054	15	15069	2
7230	Coxotla	56055	15	15069	2
7231	Mazatla	56056	15	15069	2
7232	Ixayoc	56057	15	15069	2
7233	Huerta Padilla	56070	15	15093	2
7234	Concepcion Jolalpan Centro	56070	15	15093	14
7235	San Pablo Jolalpan	56070	15	15093	14
7236	Tepetlaoxtoc De Hidalgo	56070	15	15093	14
7237	Los Reyes Nopala	56070	15	15093	14
7238	La Loma (La Loma San Isidro)	56070	15	15093	4
7239	San Francisco Jolalpan	56070	15	15093	14
7240	El Tepetloxto (Colonia Lomas De San Gabriel)	56070	15	15093	4
7241	Santiago	56077	15	15093	4
7242	Tulteca Teopan	56078	15	15093	4
7243	La Venta (La Loma)	56080	15	15093	4
7244	San Juan Totolapan	56080	15	15093	14
7245	Santo Tomas Apipilhuasco (Santo Tomas)	56080	15	15093	14
7246	San Bernardo Tlalmimilolpan	56085	15	15093	14
7247	San Andres De Las Peras	56086	15	15093	14
7248	San Pedro Chiautzingo	56087	15	15093	14
7249	La Trinidad	56087	15	15093	14
7250	Texcoco De Mora Centro	56100	15	15099	4
7251	San Pedro	56105	15	15099	2
7252	Las Salinas	56106	15	15099	4
7253	Joyas De San Mateo	56110	15	15099	4
7254	Zaragoza-San Pablo	56110	15	15099	4
7255	Infonavit	56120	15	15099	17
7256	San Juanito	56120	15	15099	2
7257	El Retiro	56120	15	15099	4
7258	Santa Cruz De Arriba	56120	15	15099	4
7259	Valle De Santa Cruz	56120	15	15099	4
7260	La Conchita	56130	15	15099	4
7261	San Sebastian	56130	15	15099	4
7262	La Paz	56130	15	15099	4
7263	Issemym	56130	15	15099	17
7264	La Trinidad	56130	15	15099	4
7265	Conjunto La Trinidad	56130	15	15099	10
7266	Los Jilgueros	56130	15	15099	17
7267	Condominios Maye	56130	15	15099	17
7268	Ahuehuetes	56140	15	15099	4
7269	San Lorenzo	56140	15	15099	4
7270	San Martin	56140	15	15099	4
7271	El Carmen	56140	15	15099	4
7272	Las Vegas	56150	15	15099	17
7273	Salitreria	56150	15	15099	4
7274	Santa Ursula	56150	15	15099	2
7275	Embotelladores	56150	15	15099	17
7276	San Antonio	56150	15	15099	10
7277	Ninos Heroes	56160	15	15099	4
7278	San Pedro	56160	15	15099	10
7279	Los Sauces	56160	15	15099	5
7280	Tex Plus	56160	15	15099	17
7281	San Mateo	56170	15	15099	4
7282	Las Americas	56170	15	15099	4
7283	Joyas De Santa Ana	56170	15	15099	4
7284	El Xolache I	56170	15	15099	10
7285	El Xolache Ii	56170	15	15099	17
7286	Vicente Riva Palacio	56200	15	15099	14
7287	La Magdalena Panoaya	56203	15	15099	14
7288	Emiliano Zapata	56204	15	15099	4
7289	San Felipe	56205	15	15099	4
7290	Santa Cruz De Abajo	56205	15	15099	4
7291	Lazaro Cardenas	56207	15	15099	4
7292	San Miguel Tocuila	56208	15	15099	14
7293	San Simon	56210	15	15099	14
7294	San Jose Texopa	56213	15	15099	14
7295	Los Reyes San Salvador	56214	15	15099	14
7296	Pentecostes	56215	15	15099	14
7297	La Resurreccion	56216	15	15099	14
7298	Santiaguito	56217	15	15099	14
7299	Santa Maria Tulantongo	56217	15	15099	14
7300	Xala	56217	15	15099	4
7301	San Luis Huexotla	56220	15	15099	14
7302	Bellavista	56223	15	15099	4
7303	Buenavista	56224	15	15099	16
7304	Lomas De Cristo	56225	15	15099	10
7305	Villas De Tolimpa	56225	15	15099	4
7306	Leyes De Reforma	56225	15	15099	4
7307	Fray Servando Teresa De Mier	56225	15	15099	4
7308	Ampliacion Leyes De Reforma	56225	15	15099	4
7309	San Mateo Huexotla	56226	15	15099	14
7310	Sector Popular	56226	15	15099	4
7311	La Cabana	56226	15	15099	10
7312	El Capulin Sur	56227	15	15099	4
7313	Cooperativo	56227	15	15099	4
7314	Emiliano Zapata-Issste	56227	15	15099	17
7315	Universidad Autonoma De Chapingo	56227	15	15099	8
7316	Profesores	56227	15	15099	4
7317	San Nicolas Huexotla	56227	15	15099	4
7318	Tulipanes	56227	15	15099	4
7319	Las Bugambilias	56227	15	15099	10
7320	San Diego	56230	15	15099	14
7321	Suteyn	56233	15	15099	17
7322	El Molino De Flores	56235	15	15099	10
7323	Xocotlan	56236	15	15099	14
7324	El Batan	56237	15	15099	4
7325	La Purificacion Tepetitla	56240	15	15099	14
7326	Guadalupe Amanalco	56242	15	15099	4
7327	Ejido San Juan Tezontla	56243	15	15099	15
7328	San Joaquin Coapango	56243	15	15099	14
7329	San Juan Tezontla	56243	15	15099	14
7330	Santa Ines	56243	15	15099	14
7331	Santa Cruz Mexicapa	56243	15	15099	14
7332	San Bartolo	56243	15	15099	4
7333	Jardines De Santa Ines	56243	15	15099	4
7334	San Agustin	56244	15	15099	15
7335	San Jeronimo Amanalco	56244	15	15099	14
7336	Santa Maria Tecuanulco	56244	15	15099	14
7337	San Pablo Ixayoc	56245	15	15099	14
7338	Santa Catarina Del Monte	56245	15	15099	14
7339	Santa Maria Nativitas	56246	15	15099	14
7340	San Dieguito Xochimanca	56246	15	15099	14
7341	Tequexquinahuac	56246	15	15099	14
7342	San Nicolas Tlaminca	56247	15	15099	14
7343	San Miguel Tlaixpan	56247	15	15099	14
7344	San Miguel Coatlinchan	56250	15	15099	14
7345	Lomas De La Cruz	56250	15	15099	4
7346	Las Tijeras	56250	15	15099	4
7347	San Juan	56250	15	15099	4
7348	San Juan Potreros	56250	15	15099	4
7349	Paraiso 300	56250	15	15099	17
7350	Guadalupe	56250	15	15099	4
7351	Valle De Tlaloc	56253	15	15099	4
7352	Praderas De Tecuac	56253	15	15099	4
7353	Tepetitlan	56254	15	15099	14
7354	Quintas Del Valle	56255	15	15099	4
7355	Santiago Cuautlalpan	56255	15	15099	14
7356	El Trabajo	56255	15	15099	4
7357	El Arenal	56255	15	15099	4
7358	San Jose (El Paraiso)	56255	15	15099	4
7359	Villas De Santiago	56255	15	15099	17
7360	San Pedro Cuautlanpan	56255	15	15099	4
7361	Santa Lucia	56256	15	15099	4
7362	San Felipe De Jesus	56256	15	15099	4
7363	Lomas De San Esteban	56257	15	15099	17
7364	Los Pinos	56257	15	15099	4
7365	San Andres (La Alcanforera)	56260	15	15099	14
7366	San Bernardino	56260	15	15099	14
7367	Santa Irene	56263	15	15099	14
7368	La Concepcion	56263	15	15099	14
7369	Nezahualcoyotl (Boyeros)	56263	15	15099	4
7370	San Olegario	56263	15	15099	14
7371	Ejidos De Beltran Cuautlalpan	56264	15	15099	4
7372	Montecillo	56264	15	15099	4
7373	Wenceslao Victoria	56264	15	15099	4
7374	Colegio De Postgraduados	56264	15	15099	8
7375	El Tejocote	56265	15	15099	10
7376	Lazaro Cardenas	56265	15	15099	4
7377	Santa Martha	56266	15	15099	4
7378	Guadalupe Victoria	56267	15	15099	4
7379	Bordo Poniente	56268	15	15099	8
7380	San Miguel	56270	15	15030	2
7381	San Diego	56270	15	15030	2
7382	Emiliano Zapata	56270	15	15030	4
7383	San Pedro	56270	15	15030	2
7384	Santa Maria	56270	15	15030	4
7385	San Pablito Calmimilolco	56272	15	15030	14
7386	Las Joyas	56273	15	15030	4
7387	El Araujo	56273	15	15030	4
7388	El Mamut	56274	15	15030	4
7389	San Cristobal	56280	15	15030	7
7390	Ejidos De Cambray	56300	15	15011	4
7391	San Francisco Acuexcomac	56300	15	15011	14
7392	San Salvador Atenco	56300	15	15011	14
7393	Santa Gertrudis	56300	15	15011	14
7394	La Noria	56303	15	15011	14
7395	San Lazarito	56303	15	15011	14
7396	Ejidal San Salvador	56303	15	15011	14
7397	Hacienda La Grande Fraccion Uno	56303	15	15011	12
7398	Zapotlan	56304	15	15011	14
7399	La Pastoria	56304	15	15011	14
7400	Francisco I Madero	56305	15	15011	14
7401	Ejido San Salvador Acuexcomac (Ejido La Purisima)	56305	15	15011	14
7402	El Amanal	56305	15	15011	14
7403	Ejido La Magdalena Panoaya	56305	15	15011	14
7404	Ejido De Nexquipayac	56306	15	15011	4
7405	Nueva Santa Rosa	56310	15	15011	4
7406	Granjas El Arenal	56310	15	15011	4
7407	El Salado	56310	15	15011	4
7408	Santa Isabel Ixtapan	56314	15	15011	4
7409	Nezahualcoyotl - Ixtapan	56314	15	15011	4
7410	Los Hornos (El Presidio)	56314	15	15011	4
7411	San Cristobal Nexquipayac	56315	15	15011	14
7412	Granjas La Purisima	56315	15	15011	14
7413	Las Salinas	56315	15	15011	14
7414	Benito Quezada	56315	15	15011	14
7415	Chilileco	56315	15	15011	14
7416	La Purisima-La Purisima Norte	56315	15	15011	14
7417	Santa Maria Chimalhuacan	56330	15	15031	14
7418	El Molino	56334	15	15031	10
7419	San Pablo	56334	15	15031	2
7420	San Pedro	56334	15	15031	2
7421	Artesanos	56334	15	15031	2
7422	Canasteros	56334	15	15031	2
7423	Herreros	56334	15	15031	2
7424	Mineros	56334	15	15031	2
7425	Carpinteros	56334	15	15031	2
7426	Fundidores	56334	15	15031	2
7427	Pescadores	56334	15	15031	2
7428	Luis Cordoba Reyes	56334	15	15031	4
7429	San Pablo Parte Baja	56334	15	15031	2
7430	San Pedro Parte Baja	56334	15	15031	2
7431	Tepalcate	56334	15	15031	4
7432	Nueva Tepalcates	56334	15	15031	4
7433	Melchor Ocampo	56334	15	15031	4
7434	Marco Antonio Sosa	56334	15	15031	4
7435	Jose Maria Luis Mora	56335	15	15031	4
7436	Guadalupe	56335	15	15031	4
7437	San Miguel Acuitlapilco	56335	15	15031	4
7438	Santa Maria Nativitas	56335	15	15031	2
7439	Rancho De Las Nieves	56335	15	15031	4
7440	Acuitlapilco Primera Seccion	56335	15	15031	4
7441	Ciudad Alegre	56335	15	15031	4
7442	Acuitlapilco Segunda Seccion	56335	15	15031	4
7443	Acuitlapilco Tercera Seccion	56335	15	15031	4
7444	Jardines De Acuitlapilco	56335	15	15031	4
7445	Luis Donaldo Colosio	56335	15	15031	4
7446	Arboledas	56335	15	15031	4
7447	Corte Portezuelos	56335	15	15031	4
7448	El Llano De Santa Maria	56335	15	15031	4
7449	Apapasco	56335	15	15031	4
7450	Union Antorchista	56335	15	15031	4
7451	4 De Febrero	56335	15	15031	4
7452	Constructores	56335	15	15031	2
7453	Zapotla	56337	15	15031	4
7454	San Isidro	56337	15	15031	2
7455	Lomas De Totolco	56337	15	15031	4
7456	Copalera	56337	15	15031	4
7457	San Andres	56337	15	15031	2
7458	San Juan Zapotla	56337	15	15031	4
7459	El Capulin	56337	15	15031	4
7460	Tepenepantla	56337	15	15031	4
7461	Tlaixco	56337	15	15031	4
7462	Olmedo	56337	15	15031	4
7463	Cornejal	56337	15	15031	4
7464	Lomas De Chimalhuacan	56337	15	15031	4
7465	La Ladera	56337	15	15031	4
7466	Santo Domingo	56337	15	15031	4
7467	Apelsa	56337	15	15031	10
7468	El Pocito	56337	15	15031	4
7469	Arenitas	56337	15	15031	4
7470	La Mina	56337	15	15031	4
7471	Corte El Pocito	56338	15	15031	4
7472	Corte Escalerillas	56338	15	15031	4
7473	Corte La Joya	56338	15	15031	4
7474	Corte La Palma Segunda Seccion	56338	15	15031	4
7475	Corte Santa Cruz	56338	15	15031	4
7476	Corte Xolhuango	56338	15	15031	4
7477	Corte Lomas De Buenavista	56338	15	15031	4
7478	Corte La Palma Primera Seccion	56338	15	15031	7
7479	Lomas De Chocolin	56338	15	15031	4
7480	Corte San Isidro	56338	15	15031	4
7481	Ampliacion Lomas De San Pablo	56338	15	15031	4
7482	Lomas De San Pablo	56338	15	15031	4
7483	Corte San Pablo	56338	15	15031	4
7484	Corte Huatongo	56338	15	15031	4
7485	Cerro De Las Palomas	56340	15	15031	4
7486	San Lorenzo	56340	15	15031	10
7487	Ampliacion San Lorenzo (Parte Alta)	56340	15	15031	4
7488	San Lorenzo Chimalco	56340	15	15031	4
7489	San Lorenzo Parte Alta	56340	15	15031	2
7490	Sutaur Oriente	56343	15	15031	10
7491	San Jose Buenavista	56343	15	15031	10
7492	Villa San Agustin Atlapulco	56343	15	15031	4
7493	Jardines De San Agustin (La Isla, Sancho Ganadero)	56343	15	15031	4
7494	Miramar	56343	15	15031	4
7495	Tequesquinahuac	56343	15	15031	4
7496	Tierra Santa (Maravillas)	56343	15	15031	10
7497	Balcones De San Agustin	56343	15	15031	4
7498	Ampliacion San Agustin	56343	15	15031	4
7499	Ampliacion San Agustin Zona Poniente	56343	15	15031	4
7500	Zona Comunal San Agustin	56343	15	15031	4
7501	Diecisiete De Marzo	56343	15	15031	4
7502	Israel	56343	15	15031	4
7503	Los Olivos	56343	15	15031	10
7504	Buenos Aires	56343	15	15031	4
7505	Adolfo Lopez Mateos	56343	15	15031	4
7506	Ampliacion San Agustin Zona Oriente	56343	15	15031	4
7507	Ejido San Agustin Atlapulco	56344	15	15031	4
7508	Villa Los Colorines	56344	15	15031	10
7509	Filiberto Gomez	56346	15	15031	4
7510	Progreso De Oriente	56346	15	15031	4
7511	Xaltipac	56346	15	15031	4
7512	Xochiaca	56350	15	15031	2
7513	Xochitenco 3A Seccion	56350	15	15031	4
7514	Dieciseis De Septiembre	56350	15	15031	4
7515	Xochiaca 2A Seccion	56350	15	15031	2
7516	Ampliacion Xochiaca Parte Alta	56350	15	15031	4
7517	Santa Cecilia	56350	15	15031	4
7518	La Joyita	56350	15	15031	4
7519	Xochitenco Parte Alta	56350	15	15031	4
7520	Saraperos	56353	15	15031	2
7521	Tlatelco	56353	15	15031	4
7522	Orfebres	56353	15	15031	2
7523	Arturo Montiel	56353	15	15031	4
7524	Tejedores	56356	15	15031	2
7525	Jugueteros	56356	15	15031	2
7526	Canteros	56356	15	15031	2
7527	Talabarteros	56356	15	15031	2
7528	Plateros	56356	15	15031	2
7529	Vidrieros	56356	15	15031	2
7530	Nueva Santa Cruz	56356	15	15031	4
7531	Xochitenco 1A Seccion	56360	15	15031	4
7532	Xochitenco 2A Seccion	56360	15	15031	4
7533	San Juan Xochitenco	56360	15	15031	4
7534	Alfareros	56363	15	15031	2
7535	Ebanistas	56363	15	15031	2
7536	La Rosita	56363	15	15031	4
7537	Transportistas	56363	15	15031	2
7538	Ninos Heroes	56363	15	15031	4
7539	Curtidores	56366	15	15031	2
7540	Hojalateros	56366	15	15031	2
7541	Talladores	56366	15	15031	2
7542	Cesteros	56366	15	15031	2
7543	Labradores	56366	15	15031	2
7544	Tlatel Xochitenco	56366	15	15031	4
7545	San Vicente Chicoloapan De Juarez Centro	56370	15	15029	4
7546	Santa Cecilia	56370	15	15029	2
7547	El Encino	56373	15	15029	10
7548	El Arenal	56373	15	15029	2
7549	San Antonio	56373	15	15029	2
7550	San Juan	56373	15	15029	2
7551	Los Angeles	56373	15	15029	2
7552	Tejocote	56373	15	15029	2
7553	Bonito San Vicente	56373	15	15029	17
7554	Bonito El Manzano	56373	15	15029	17
7555	Hacienda Vista Real	56373	15	15029	6
7556	Presidentes	56375	15	15029	4
7557	El Vergel	56375	15	15029	2
7558	Hacienda Piedras Negras	56375	15	15029	17
7559	Santa Rosa	56376	15	15029	4
7560	Auris Ii	56376	15	15029	4
7561	Auris Iii	56376	15	15029	4
7562	Ampliacion Santa Rosa	56376	15	15029	4
7563	San Jose	56377	15	15029	4
7564	Venustiano Carranza	56377	15	15029	4
7565	2 De Marzo	56377	15	15029	4
7566	Ampliacion Presidentes	56377	15	15029	4
7567	Auris I	56377	15	15029	4
7568	Tlatel	56377	15	15029	2
7569	Mexico 86	56377	15	15029	2
7570	San Miguel	56377	15	15029	2
7571	Arboledas	56377	15	15029	17
7572	Navidad	56377	15	15029	2
7573	Real De San Vicente I	56380	15	15029	17
7574	Lomas Chicoloapan	56380	15	15029	17
7575	Lomas De Chicoloapan Iii	56383	15	15029	17
7576	Real De San Vicente Ii	56383	15	15029	17
7577	Ciudad Galaxia Los Reyes	56383	15	15029	17
7578	Hacienda Los Reyes	56383	15	15029	17
7579	Loma San Pedro	56384	15	15029	4
7580	La Venta Cuautlalpan	56384	15	15029	7
7581	Rancho San Miguel	56386	15	15029	17
7582	Hacienda De Costitlan	56386	15	15029	17
7583	Real De Costitlan I	56386	15	15029	17
7584	Real De Costitlan Ii	56386	15	15029	17
7585	Geovillas De Costitlan	56386	15	15029	17
7586	La Copalera	56386	15	15029	7
7587	La Noria	56386	15	15029	4
7588	San Patricio	56386	15	15029	4
7589	Loma De Guadalupe	56386	15	15029	4
7590	Emiliano Zapata	56390	15	15029	4
7591	Ejercito Del Trabajo	56390	15	15029	4
7592	Francisco Villa	56390	15	15029	4
7593	Revolucion	56390	15	15029	4
7594	Mirador Tezaluca	56395	15	15029	4
7595	Pozo Numero Uno (La Trinidad)	56396	15	15029	15
7596	Pozo Numero Cuatro (San Juan)	56396	15	15029	15
7597	Centro Turistico Ejidal	56396	15	15029	7
7598	Pozo Numero Dos (La Campana)	56396	15	15029	15
7599	Pozo Numero Seis (La Longaniza)	56396	15	15029	15
7600	Los Reyes Acaquilpan Centro	56400	15	15070	14
7601	Jardin De Los Reyes	56400	15	15070	4
7602	Ampliacion Los Reyes	56400	15	15070	4
7603	Rincon De Los Reyes	56410	15	15070	4
7604	Ancon De Los Reyes	56410	15	15070	4
7605	Floresta	56420	15	15070	10
7606	Valle De Los Pinos	56420	15	15070	4
7607	Tepozanes	56428	15	15070	17
7608	Unidad Floresta	56429	15	15070	17
7609	Valle De Los Reyes	56430	15	15070	4
7610	Coaxusco	56440	15	15070	4
7611	Magdalena De Los Reyes	56440	15	15070	4
7612	Las Torres Iii	56490	15	15070	17
7613	Emiliano Zapata	56490	15	15070	4
7614	Loma Encantada	56495	15	15070	4
7615	Villas Del Sol	56495	15	15070	17
7616	San Salvador Tecamachalco	56500	15	15070	14
7617	Ampliacion Tecamachalco	56500	15	15070	4
7618	2 De Marzo	56505	15	15070	10
7619	El Pino	56507	15	15070	4
7620	La Joyita	56508	15	15070	4
7621	Bosques De La Magdalena	56508	15	15070	4
7622	Conjunto La Paz	56509	15	15070	6
7623	Jalpa	56509	15	15070	4
7624	Las Cruces	56509	15	15070	17
7625	Villas De La Paz	56509	15	15070	6
7626	Ferrocarril	56509	15	15070	17
7627	Parcelas	56509	15	15070	4
7628	Unidad Acaquilpan	56510	15	15070	4
7629	Profesor Carlos Hank Gonzalez	56510	15	15070	4
7630	Los Pirules (El Potrero)	56512	15	15070	4
7631	San Jose Las Palmas	56512	15	15070	4
7632	Lomas De San Sebastian	56512	15	15070	4
7633	Tepapatlalco	56512	15	15070	4
7634	Ampliacion Dr. Jorge Jimenez Cantu	56513	15	15070	4
7635	Maximo De La Cruz	56514	15	15070	4
7636	Paxia	56514	15	15070	4
7637	Paso De Minas	56514	15	15070	4
7638	Techachaltitla	56514	15	15070	4
7639	Bosques De La Magdalena (U.P.R.E.Z.)	56514	15	15070	17
7640	Las Rosas	56514	15	15070	4
7641	Lomas De Altavista	56514	15	15070	4
7642	Tecontlapexco	56514	15	15070	4
7643	Ampliacion Magdalena	56514	15	15070	4
7644	Dr. Jorge Jimenez Cantu	56515	15	15070	4
7645	Rios De San Isidro	56516	15	15070	4
7646	Villas De San Isidro	56516	15	15070	4
7647	Ex Hacienda San Isidro	56516	15	15070	10
7648	Parque Industrial San Isidro	56516	15	15070	20
7649	Mariel	56516	15	15070	4
7650	San Isidro (Casas Verdes)	56516	15	15070	17
7651	Ampliacion Mariel	56516	15	15070	4
7652	20 De Mayo	56516	15	15070	4
7653	Lomas De San Isidro El Pino	56516	15	15070	4
7654	Lomas De San Isidro 1Ra. Seccion	56516	15	15070	4
7655	Lomas De San Isidro 2Da. Seccion	56516	15	15070	4
7656	Primavera	56516	15	15070	4
7657	Libertad	56516	15	15070	4
7658	Tecomatlan	56516	15	15070	4
7659	Lomas De San Isidro 3Ra. Seccion	56516	15	15070	4
7660	Salitreria	56520	15	15070	4
7661	Presidentes	56520	15	15070	4
7662	San Sebastian Chimalpa	56520	15	15070	14
7663	Ampliacion San Sebastian	56520	15	15070	4
7664	C.E.A.S.	56524	15	15070	4
7665	El Salado	56524	15	15070	4
7666	Ricardo Flores Magon	56524	15	15070	4
7667	Cuchilla De La Ancon	56524	15	15070	4
7668	Magisterial	56525	15	15070	17
7669	La Magdalena Atlicpac	56525	15	15070	14
7670	Alamedas	56526	15	15070	4
7671	Anahuac	56527	15	15070	17
7672	Arenal	56527	15	15070	4
7673	Ampliacion Arenal	56527	15	15070	4
7674	Ahuaxtla	56528	15	15070	4
7675	Unidad Anahuac Tepetates	56528	15	15070	17
7676	Adolfo Lopez Mateos	56528	15	15070	4
7677	La Cerca	56529	15	15070	4
7678	Tlazala	56529	15	15070	4
7679	Capilla I	56530	15	15039	17
7680	Capilla Iii	56530	15	15039	17
7681	Ixtapaluca Centro	56530	15	15039	4
7682	Jacarandas I Y Ii	56530	15	15039	10
7683	La Venta	56530	15	15039	4
7684	Zoquiapan	56530	15	15039	4
7685	La Era	56530	15	15039	4
7686	Geovillas San Jacinto	56530	15	15039	10
7687	Real Del Campo	56530	15	15039	10
7688	El Jaral (El Capulin)	56535	15	15039	4
7689	Jardin Industrial Ixtapaluca	56535	15	15039	20
7690	Geovillas De Santa Barbara	56535	15	15039	10
7691	El Capulin	56535	15	15039	7
7692	Hacienda Las Palmas I Y Ii	56535	15	15039	6
7693	Las Palmas Tercera Etapa	56535	15	15039	6
7694	San Jose De La Palma	56536	15	15039	17
7695	San Buenaventura	56536	15	15039	10
7696	Capilla Ii	56537	15	15039	17
7697	Capilla Iv	56537	15	15039	17
7698	Acozac	56537	15	15039	10
7699	Tezontle-Zoquiapan	56537	15	15039	4
7700	Santa Barbara	56538	15	15039	4
7701	La Magdalena	56539	15	15039	4
7702	La Huerta	56539	15	15039	4
7703	El Caracol	56539	15	15039	4
7704	Citlalmina	56540	15	15039	4
7705	Rancho El Carmen	56540	15	15039	17
7706	Emiliano Zapata	56550	15	15039	4
7707	Derramadero	56550	15	15039	4
7708	El Molino	56553	15	15039	4
7709	Residencial Ayotla	56555	15	15039	10
7710	Jose De La Mora	56556	15	15039	10
7711	Tlapacoya	56556	15	15039	14
7712	Ampliacion Emiliano Zapata	56558	15	15039	4
7713	Ayotla	56560	15	15039	14
7714	El Calvario	56560	15	15039	4
7715	Loma Bonita	56563	15	15039	4
7716	El Mirador	56564	15	15039	4
7717	Lindavista	56565	15	15039	4
7718	Santo Tomas	56565	15	15039	4
7719	Magisterial	56565	15	15039	17
7720	Lomas De Ayotla	56565	15	15039	4
7721	Lavaderos	56565	15	15039	4
7722	Ampliacion Acozac	56565	15	15039	4
7723	Ampliacion Santo Tomas	56565	15	15039	4
7724	Geovillas De Ayotla	56566	15	15039	10
7725	Izcalli	56566	15	15039	10
7726	Rancho Guadalupe	56566	15	15039	10
7727	Rigoberta Menchu	56566	15	15039	4
7728	Luis Donaldo Colosio	56566	15	15039	4
7729	La Retama	56566	15	15039	4
7730	Ilhuicamina	56566	15	15039	4
7731	Rancho San Jose	56566	15	15039	17
7732	Caserio	56566	15	15039	17
7733	Fermin Alvarez	56566	15	15039	4
7734	Vergel De Guadalupe	56566	15	15039	4
7735	Ampliacion 6 De Junio	56566	15	15039	4
7736	6 De Junio	56566	15	15039	4
7737	Luis Cordoba Reyes	56566	15	15039	4
7738	Melchor Ocampo	56567	15	15039	4
7739	Cerro Del Tejolote	56567	15	15039	4
7740	Escalerillas	56567	15	15039	4
7741	Ampliacion Escalerillas	56567	15	15039	4
7742	Morelos	56567	15	15039	4
7743	Wenceslao Victoria Soto	56567	15	15039	4
7744	Guadalupana	56567	15	15039	4
7745	Ricardo Calva Reyes	56567	15	15039	4
7746	Lomas De Ixtapaluca	56567	15	15039	10
7747	Buena Vista	56567	15	15039	4
7748	Contadero	56567	15	15039	4
7749	Ampliacion Morelos	56567	15	15039	4
7750	Humberto Gutierrez	56567	15	15039	4
7751	Union Antorchista	56568	15	15039	4
7752	El Capulin	56568	15	15039	4
7753	Nueva Antorchista	56568	15	15039	4
7754	Rincon Del Bosque	56569	15	15039	4
7755	San Miguel	56569	15	15039	4
7756	El Nopalito	56569	15	15039	4
7757	1¬∞ De Mayo	56569	15	15039	4
7758	El Mirto	56569	15	15039	4
7759	Arbolada	56570	15	15039	10
7760	Geovillas Ixtapaluca 2000	56570	15	15039	17
7761	El Pino	56576	15	15039	4
7762	Humberto Vidal Mendoza	56576	15	15039	4
7763	Estado De Mexico	56576	15	15039	4
7764	San Juan Tlalpizahuac	56576	15	15039	4
7765	Tlalpizahuac	56576	15	15039	14
7766	San Antonio Tlalpizacuac	56576	15	15039	4
7767	San Antonio	56576	15	15039	17
7768	Tlacaelel	56576	15	15039	4
7769	Aquiles Cordova Moran	56576	15	15039	4
7770	18 De Agosto	56576	15	15039	4
7771	Residencial Park	56576	15	15039	10
7772	Rey Izcoatl	56576	15	15039	4
7773	Hornos Santa Barbara	56577	15	15039	4
7774	Alfredo Del Mazo	56577	15	15039	4
7775	Santa Cruz Tlalpizahuac	56577	15	15039	4
7776	Valle Verde	56577	15	15039	4
7777	Ampliacion Santa Cruz Tlapacoya	56577	15	15039	4
7778	Santa Cruz Tlapacoya	56577	15	15039	4
7779	20 De Noviembre	56579	15	15039	4
7780	Paseos De Coatepec	56580	15	15039	4
7781	Coatepec	56580	15	15039	14
7782	Rosa De Castilla	56580	15	15039	4
7783	San Juan	56580	15	15039	4
7784	Rancho Verde	56580	15	15039	4
7785	Independencia	56580	15	15039	4
7786	Lomas De Coatepec	56580	15	15039	4
7787	Tetitla	56580	15	15039	4
7788	Pueblo Nuevo (San Isidro Labrador)	56584	15	15039	4
7789	La Mesa	56584	15	15039	4
7790	La Pastoria	56584	15	15039	16
7791	Los Heroes	56585	15	15039	17
7792	Jesus Maria	56585	15	15039	4
7793	Plutarco Elias Calles	56585	15	15039	4
7794	La Esperanza	56585	15	15039	4
7795	El Rayo	56585	15	15039	4
7796	Ampliacion Plutarco Elias Calles	56585	15	15039	4
7797	Rosa De San Francisco	56585	15	15039	17
7798	Elsa Cordova Moran	56585	15	15039	4
7799	Tlayehuale	56586	15	15039	4
7800	Geovillas De Jesus Maria	56586	15	15039	10
7801	Santa Ana	56587	15	15039	4
7802	San Francisco Acuautla	56587	15	15039	14
7803	Mirador De San Francisco	56587	15	15039	4
7804	Ampliacion San Francisco	56587	15	15039	4
7805	Julio Chavez Lopez (Uprez)	56587	15	15039	4
7806	San Francisco (Las Joyas)	56587	15	15039	7
7807	Hornos De San Francisco	56587	15	15039	4
7808	Francisco Santillan (Atzizintla Tres)	56587	15	15039	15
7809	Tejalpa	56588	15	15039	4
7810	El Carmen	56588	15	15039	4
7811	Juan Antonio Soberanes	56588	15	15039	4
7812	Ampliacion Tejalpa	56588	15	15039	4
7813	Xalpa (Camino De Los Alcanfores)	56588	15	15039	7
7814	El Patronato Del Maguey (Santa Rosa)	56588	15	15039	7
7815	El Pozo Del Venado	56588	15	15039	7
7816	Linderos De Ixtapaluca (El Tablon)	56588	15	15039	7
7817	Puente Del Tablon	56588	15	15039	7
7818	Puente El Mezquite	56588	15	15039	7
7819	Villas De Antorcha	56589	15	15039	4
7820	Tecomatlan	56589	15	15039	4
7821	Jorge Jimenez Cantu	56589	15	15039	4
7822	Ciudad Cuatro Vientos	56589	15	15039	10
7823	La Canada	56589	15	15039	4
7824	Hornos De Zoquiapan	56589	15	15039	4
7825	Margarita Moran	56589	15	15039	4
7826	San Jeronimo Cuatro Vientos	56589	15	15039	4
7827	Huertas De Canutillo	56589	15	15039	14
7828	Zoquiapan	56589	15	15039	4
7829	Camino A Mina Milagro (El Potrero)	56589	15	15039	4
7830	Camino Mina Rosita	56589	15	15039	4
7831	El Treinta Y Seis	56589	15	15039	15
7832	Teponaxtle	56589	15	15039	4
7833	Bezana Canutillo	56589	15	15039	4
7834	Rio Frio De Juarez	56590	15	15039	14
7835	Llano Grande	56590	15	15039	4
7836	El Guarda	56590	15	15039	16
7837	Manuel Avila Camacho	56599	15	15039	14
7838	El Campamento (Las Cocinas)	56599	15	15039	16
7839	El Corazon	56599	15	15039	4
7840	El Cuarenta	56599	15	15039	15
7841	El Treinta Y Nueve (Dos Jagueyes)	56599	15	15039	7
7842	Los Cedros	56599	15	15039	15
7843	Loma Ancha	56599	15	15039	16
7844	San Isidro (La Lobera)	56599	15	15039	15
7845	Bosques De Chalco I	56600	15	15025	10
7846	Tlatel	56600	15	15025	2
7847	Santa Cruz	56600	15	15025	17
7848	Casco De San Juan	56600	15	15025	4
7849	Chalco De Diaz Covarrubias Centro	56600	15	15025	4
7850	La Bomba	56600	15	15025	4
7851	La Conchita	56600	15	15025	2
7852	San Antonio	56600	15	15025	2
7853	San Sebastian	56600	15	15025	2
7854	Los Cipreses	56600	15	15025	4
7855	Granjas Chalco	56600	15	15025	10
7856	Industrial Chalco	56600	15	15025	4
7857	Marco Antonio Sosa	56600	15	15025	4
7858	Los Volcanes	56600	15	15025	10
7859	Villas De Chalco	56600	15	15025	17
7860	Portal De Chalco	56600	15	15025	10
7861	San Francisco	56600	15	15025	2
7862	Paseos De Chalco	56600	15	15025	10
7863	Bosques De Chalco Ii	56600	15	15025	10
7864	Los Volcanes 2Da. Seccion	56600	15	15025	10
7865	Las Huertas	56600	15	15025	10
7866	Punta Chalco	56600	15	15025	10
7867	El Naranjo	56600	15	15025	4
7868	Gonzalo Lopez Cid	56600	15	15025	4
7869	Rancho Amigo	56600	15	15025	17
7870	Ejidal	56604	15	15025	4
7871	Tres Marias	56604	15	15025	4
7872	San Miguel Jacalones I	56604	15	15025	4
7873	San Miguel Jacalones Ii	56604	15	15025	4
7874	Nueva San Miguel	56604	15	15025	4
7875	Nueva San Isidro	56605	15	15025	4
7876	Nueva San Antonio	56605	15	15025	4
7877	Agrarista	56605	15	15025	4
7878	Agrarista Sector Alcanfores	56605	15	15025	4
7879	El Paraiso	56605	15	15025	4
7880	Fraternidad Antorchista	56605	15	15025	4
7881	Clara Cordoba Moran	56605	15	15025	4
7882	Humberto Vidal Mendoza	56605	15	15025	4
7883	Union De Guadalupe	56606	15	15025	4
7884	Covadonga	56607	15	15025	4
7885	Culturas De Mexico	56607	15	15025	4
7886	Jardines De Chalco	56607	15	15025	4
7887	21 De Marzo	56607	15	15025	4
7888	Emiliano Zapata	56608	15	15025	4
7889	San Cristobal	56608	15	15025	4
7890	Santa Cruz Amalinalco	56609	15	15025	4
7891	Alfredo Baranda	56610	15	15122	4
7892	Americas	56610	15	15122	4
7893	Ninos Heroes	56610	15	15122	4
7894	San Miguel Las Tablas	56610	15	15122	4
7895	San Miguel Xico	56613	15	15122	4
7896	Poder Popular	56614	15	15122	4
7897	Cerro Del Marques	56614	15	15122	4
7898	San Martin Xico La Laguna	56614	15	15122	4
7899	Real De San Martin	56614	15	15122	17
7900	Ex-Hacienda Xico	56614	15	15122	17
7901	Central De Abasto	56614	15	15122	8
7902	Antorcha Valle De Chalco	56614	15	15122	4
7903	Concepcion	56615	15	15122	4
7904	Maria Isabel	56615	15	15122	4
7905	Santiago	56615	15	15122	4
7906	El Agostadero	56615	15	15122	4
7907	Guadalupana	56616	15	15122	4
7908	Providencia	56616	15	15122	4
7909	El Triunfo	56617	15	15122	4
7910	Independencia	56617	15	15122	4
7911	Jardin	56617	15	15122	4
7912	San Isidro	56617	15	15122	4
7913	Santa Cruz	56617	15	15122	4
7914	Geovillas La Asuncion	56618	15	15122	17
7915	Avandaro	56618	15	15122	4
7916	Dario Martinez Ii Seccion	56618	15	15122	4
7917	Emiliano Zapata	56618	15	15122	4
7918	San Juan Tlalpizahuac	56618	15	15122	4
7919	Carlos Salinas De Gortari	56618	15	15122	4
7920	San Gregorio	56618	15	15122	4
7921	La Punta	56619	15	15122	4
7922	Alfredo Del Mazo	56619	15	15122	4
7923	Dario Martinez I Seccion	56619	15	15122	4
7924	Del Carmen	56619	15	15122	4
7925	Ampliacion Santa Catarina	56619	15	15122	4
7926	Santa Catarina	56619	15	15122	4
7927	San Jose Axalco	56620	15	15025	4
7928	Los Arenales	56620	15	15025	4
7929	Margarita Moran	56620	15	15025	4
7930	Capultitla	56620	15	15025	2
7931	Jazmin De Las Flores	56620	15	15025	4
7932	Lomas De San Pablo	56620	15	15025	2
7933	San Pablo Atlazalpan	56620	15	15025	14
7934	Michoacana	56620	15	15025	4
7935	El Recodo De San Jose Axalco	56620	15	15025	4
7936	San Jose	56620	15	15025	4
7937	Independencia	56620	15	15025	4
7938	Rancho San Miguel	56623	15	15025	4
7939	Rancho Nuevo	56623	15	15025	4
7940	Rancho Nuevo San Miguel	56623	15	15025	4
7941	Camino Al Monte	56623	15	15025	15
7942	Santa Catarina Ayotzingo	56623	15	15025	14
7943	Pedregal Tezompa	56624	15	15025	4
7944	San Juan Tezompa	56624	15	15025	14
7945	Caserio De Cortes	56624	15	15025	4
7946	Las Nieves	56624	15	15025	4
7947	Residencial Iztac	56625	15	15025	10
7948	Iztac Ii	56625	15	15025	10
7949	Iztac Iii	56625	15	15025	10
7950	Independencia Chimalpa	56625	15	15025	4
7951	San Lorenzo Chimalpa	56625	15	15025	14
7952	San Martin Xico Nuevo	56625	15	15025	14
7953	San Mateo Huitzilzingo	56625	15	15025	14
7954	Guadalupe	56625	15	15025	2
7955	San Gregorio Cuautzingo	56640	15	15025	14
7956	Los Alamos	56640	15	15025	10
7957	Santa Ana (Predio San Juan)	56640	15	15025	4
7958	Benito Juarez	56641	15	15025	4
7959	La Candelaria Tlapala	56641	15	15025	14
7960	Hacienda Guadalupe	56641	15	15025	17
7961	Llano Del Moral	56641	15	15025	4
7962	San Lucas Amalinalco	56642	15	15025	14
7963	Los Hornos	56642	15	15025	4
7964	Ejido San Marcos	56643	15	15025	4
7965	Caja De Agua	56643	15	15025	4
7966	San Marcos Huixtoco	56643	15	15025	14
7967	San Buenaventura 7A Seccion	56643	15	15025	17
7968	La Chimenea	56643	15	15025	4
7969	Los Heroes Chalco Ii	56644	15	15025	10
7970	Los Heroes Chalco Iii	56644	15	15025	10
7971	San Martin Cuautlalpan	56644	15	15025	14
7972	Villas De San Martin	56644	15	15025	10
7973	Los Heroes Chalco	56644	15	15025	10
7974	Pueblo Nuevo	56644	15	15025	17
7975	Hacienda San Juan	56644	15	15025	17
7976	Guadalupe De Los Tepetates	56646	15	15025	4
7977	Huixtomatitla (Tepalcates)	56646	15	15025	4
7978	La Longaniza	56646	15	15025	15
7979	Santa Maria Huexoculco	56646	15	15025	14
7980	San Mateo Tezoquipan Miraflores	56647	15	15025	14
7981	Hacienda Del Moral	56647	15	15025	15
7982	Temamatla	56650	15	15083	14
7983	Xalpa	56650	15	15083	2
7984	Cuautitla	56650	15	15083	2
7985	Tepetitla	56650	15	15083	2
7986	Predio De Los Albertocos	56650	15	15083	4
7987	Guadalupana	56650	15	15083	4
7988	La Estacion (La Caseta)	56650	15	15083	4
7989	Santiago Zula	56653	15	15083	14
7990	El Tejocote (Colonia Jesus Estudillo L.)	56654	15	15083	4
7991	El Tejocote	56654	15	15083	7
7992	Ampliacion Potrero	56654	15	15083	4
7993	Los Reyes Acatlixhuayan	56655	15	15083	14
7994	Tepancal	56656	15	15083	4
7995	San Judas Tadeo	56656	15	15083	16
7996	Tenexcaltitla	56657	15	15083	4
7997	El Cabi	56657	15	15083	21
7998	Techichilco	56680	15	15022	2
7999	Oyotepec	56680	15	15022	4
8000	20 De Noviembre	56680	15	15022	4
8001	Tlapipinca	56680	15	15022	4
8002	La Y (Atoyac)	56680	15	15022	4
8003	La Via	56680	15	15022	4
8004	San Andres Metla	56683	15	15022	14
8005	Atoyac	56684	15	15022	7
8006	Tlalmanalco De Velazquez	56700	15	15103	14
8007	Vista Bella	56700	15	15103	4
8008	San Diego	56700	15	15103	4
8009	Rumorosa	56700	15	15103	4
8010	Granjas San Jose	56700	15	15103	4
8011	Fernando De La Macorra	56700	15	15103	16
8012	Alfa Y Omega	56700	15	15103	16
8013	Cerro De Cruz	56700	15	15103	4
8014	El Eden	56700	15	15103	4
8015	Magisterial	56700	15	15103	17
8016	El Centenario	56700	15	15103	4
8017	Jerusalen	56700	15	15103	4
8018	La Esperanza	56700	15	15103	4
8019	De Los Chincolos	56700	15	15103	4
8020	Infonavit Fidel Velazquez	56700	15	15103	4
8021	De Tula	56700	15	15103	4
8022	De La Comunidad	56700	15	15103	4
8023	San Pedro	56700	15	15103	4
8024	San Cristobal Tezopilo	56700	15	15103	4
8025	Cruz De Mayo	56700	15	15103	2
8026	Hermanos Pena	56700	15	15103	4
8027	La Esperanza	56703	15	15103	4
8028	Vista Hermosa	56703	15	15103	4
8029	Valle Plateado	56703	15	15103	10
8030	San Lorenzo Tlalmiminolpan	56704	15	15103	14
8031	Lomas Del Pedregal	56710	15	15103	4
8032	Santa Rita	56713	15	15103	16
8033	Villa Rincon De Las Montanas	56714	15	15103	10
8034	Gavillero (Rancho El Gavillero)	56714	15	15103	15
8035	La Mesa	56714	15	15103	15
8036	La Escondida	56714	15	15103	4
8037	Cuautenampa (La Quebradora)	56714	15	15103	15
8038	Infonavit Salvador Angulo	56715	15	15103	17
8039	El Escribiente	56715	15	15103	17
8040	Chantico I	56715	15	15103	17
8041	Santa Maria	56715	15	15103	10
8042	La Encumbre	56715	15	15103	16
8043	Chantico Ii	56715	15	15103	17
8044	El Trapiche (Xacalco)	56716	15	15103	4
8045	Santiago [Kilometro 58.5]	56716	15	15103	4
8046	El Magueyal Dos	56716	15	15103	4
8047	Vergel De La Sierra	56716	15	15103	10
8048	San Juan Atzacualoya	56720	15	15103	14
8049	21 De Marzo	56720	15	15103	4
8050	Las Conchitas	56720	15	15103	4
8051	Pueblo Nuevo	56723	15	15103	14
8052	Santa Cruz	56726	15	15103	15
8053	Santo Tomas Atzingo	56730	15	15103	14
8054	Las Palomas	56730	15	15103	10
8055	San Jose Zavaleta	56731	15	15103	14
8056	San Antonio Tlaltecahuacan	56735	15	15103	14
8057	San Rafael	56740	15	15103	14
8058	La Ladrillera	56740	15	15103	4
8059	Ladrilleras Las Margaritas	56740	15	15103	4
8060	Loma Linda	56743	15	15103	4
8061	Obrera	56743	15	15103	4
8062	Hidalgo	56743	15	15103	4
8063	Solidaridad	56744	15	15103	4
8064	El Faro	56744	15	15103	4
8065	De La Pena	56744	15	15103	4
8066	Los Cuartos	56744	15	15103	4
8067	El Encinal	56744	15	15103	4
8068	El Cedral	56745	15	15103	4
8069	La Canada	56745	15	15103	4
8070	La Cuesta	56746	15	15103	4
8071	Anselmo Granados	56746	15	15103	4
8072	La Joya	56747	15	15103	16
8073	Tepopotal	56747	15	15103	15
8074	La Huerta	56747	15	15103	16
8075	La Capilla	56760	15	15017	4
8076	La Soledad	56760	15	15017	2
8077	Predio El Calvario	56760	15	15017	4
8078	Tetepetla	56763	15	15017	4
8079	San Miguel	56763	15	15017	15
8080	San Diego Chalcatepehuacan	56765	15	15017	4
8081	San Diego	56765	15	15017	4
8082	El Arenal (Camino Al Arenal)	56765	15	15017	4
8083	Las Casitas (Tepexpan)	56765	15	15017	4
8084	La Colonia	56766	15	15017	4
8085	Poxtla	56766	15	15017	14
8086	Tlamapa	56767	15	15017	14
8087	San Jose	56770	15	15017	15
8088	Mihuacan	56776	15	15017	14
8089	Pahuacan	56776	15	15017	14
8090	Cemoloc Grande	56776	15	15017	4
8091	San Juan Coxtocan	56780	15	15089	14
8092	San Mateo Tepopula	56780	15	15089	14
8093	Santiago Tepopula	56780	15	15089	14
8094	La Palma Tenango	56780	15	15089	2
8095	San Miguel	56780	15	15089	2
8096	Amilco	56780	15	15089	2
8097	Tecuatitla (Colonia Nueva Tecuatitla)	56780	15	15089	4
8098	El Mirador	56780	15	15089	4
8099	Chavarria (Paraje Puerta)	56780	15	15089	16
8100	El Pedregal (Teotoxtipan)	56783	15	15089	4
8101	San Luis Aculco	56783	15	15089	4
8102	Aculco (El Paraiso)	56783	15	15089	15
8103	San Miguel (Las Espinas)	56783	15	15089	15
8104	Saturnino (Tepalcapa)	56783	15	15089	15
8105	San Isidro Labrador (El Piaje)	56783	15	15089	15
8106	Tres Platos	56784	15	15089	4
8107	De San Bartolo	56800	15	15068	2
8108	Ozumba De Alzate	56800	15	15068	14
8109	San Mateo Tecalco	56800	15	15068	14
8110	Santiago	56800	15	15068	2
8111	Industrial	56800	15	15068	4
8112	Jose Antonio Alzate	56800	15	15068	4
8113	Del Coyote	56800	15	15068	2
8114	San Francisco	56800	15	15068	2
8115	San Martin	56800	15	15068	2
8116	Del Cocol	56800	15	15068	2
8117	Santa Cruz	56800	15	15068	2
8118	San Juan	56800	15	15068	2
8119	San Pedro	56800	15	15068	2
8120	Huamantla De Tizapa	56800	15	15068	4
8121	San Vicente Chimalhuacan	56806	15	15068	14
8122	Loma Bonita	56806	15	15068	15
8123	San Jose Tlacotitlan	56810	15	15068	15
8124	Santiago Mamalhuazuca	56810	15	15068	15
8125	San Mateo Cuatepulco (Zona Cuatepulco)	56813	15	15068	15
8126	La Cantarilla	56813	15	15068	15
8127	Quinta Santa Cecilia	56813	15	15068	15
8128	San Jose (Rancho San Jose Tlacotitlan)	56814	15	15068	15
8129	San Sebastian	56815	15	15068	15
8130	Huejote (Rancho Huejote)	56815	15	15068	15
8131	Guadalupe Hidalgo	56816	15	15068	4
8132	San Lorenzo Tlaltecoyan (Tlaltecoyac)	56816	15	15068	15
8133	Actopan	56820	15	15068	2
8134	La Loma	56860	15	15050	4
8135	La Garita	56860	15	15050	2
8136	Juchi	56860	15	15050	2
8137	Calayuco	56860	15	15050	2
8138	Cuautzozongo	56860	15	15050	2
8139	El Madrono	56860	15	15050	15
8140	San Pedro	56860	15	15050	4
8141	El Tezontlal	56864	15	15050	4
8142	El Tititlal	56864	15	15050	4
8143	Camino A La Mina	56864	15	15050	4
8144	San Matias Cuijingo	56864	15	15050	14
8145	La Rosita	56864	15	15050	4
8146	Santa Rosa De Lima	56864	15	15050	2
8147	Techachal	56870	15	15050	4
8148	Tepetlixpa	56880	15	15094	14
8149	El Cerro	56880	15	15094	4
8150	Tlaximulco (Rancho De La Cruz)	56880	15	15094	16
8151	Corregidora (Texcalera)	56880	15	15094	15
8152	Buenavista	56880	15	15094	2
8153	Xocotla	56880	15	15094	2
8154	Del Guapo	56880	15	15094	2
8155	Emiliano Zapata	56880	15	15094	4
8156	La Venta	56880	15	15094	2
8157	Del Rincon Brujo	56880	15	15094	2
8158	San Isidro	56880	15	15094	2
8159	Granera	56880	15	15094	2
8160	Texcalera	56880	15	15094	2
8161	Los Limones	56884	15	15094	15
8162	2O. Agrupamiento De Seg. Pub. Est. Tepetlixpa	56884	15	15094	8
8163	Alborada	56884	15	15094	11
8164	Chimalaca	56884	15	15094	4
8165	Sofia	56884	15	15094	15
8166	Santa Cruz	56884	15	15094	15
8167	San Esteban Cuecuecuautitla	56885	15	15094	14
8168	Nepantla De Sor Juana Ines De La Cruz	56890	15	15094	14
8169	Cuauhnextle	56890	15	15094	4
8170	Pinuelas (Guayabitos)	56890	15	15094	4
8171	Texcalama (El Montoncito Texcalama)	56890	15	15094	4
8172	Las Cruces	56893	15	15094	15
8173	Casa Blanca (Kilometro 76)	56893	15	15094	16
8174	Santa Rosa	56893	15	15094	15
8175	Granja Nepantla	56893	15	15094	15
8176	Alotepec	56894	15	15094	15
8177	Sector Sacromonte	56900	15	15009	2
8178	Izta-Popo	56903	15	15009	17
8179	Sor Juana Ines De La Cruz	56903	15	15009	10
8180	Los Volcanes	56903	15	15009	10
8181	Sector Iztaccihuatl	56903	15	15009	2
8182	Sector Caltenco	56903	15	15009	2
8183	San Miguel	56903	15	15009	2
8190	Magisterial Sacromonte	56905	15	15009	17
8191	Sector Popocatepetl	56905	15	15009	2
8192	El Torito	56905	15	15009	2
8193	El Castillo	56913	15	15009	10
8194	Xaltepic	56914	15	15009	10
8195	Camino Al Salto (Coapexco)	56920	15	15009	4
8196	Atlancatzi	56920	15	15009	15
8197	Cuiloxotitla (San Nicolas)	56920	15	15009	15
8198	Tetecla	56923	15	15009	15
8199	Tepeyehual	56923	15	15009	15
8200	Santa Maria Tomacoco	56924	15	15009	16
8201	San Francisco Zentlalpan	56930	15	15009	14
8202	Las Cartoneras	56930	15	15009	4
8203	Aldea De Los Reyes	56933	15	15009	14
8204	Chupicuaro (Texquimeca)	56933	15	15009	15
8205	Los Tepalcates	56933	15	15009	15
8206	El Risco	56933	15	15009	15
8207	Don Martin	56933	15	15009	15
8208	Santa Isabel Chalma	56935	15	15009	14
8209	Santiago Cuauhtenco	56940	15	15009	14
8210	Agua Viva	56940	15	15009	15
8211	Coapexco	56945	15	15009	10
8212	San Antonio Zoyatzingo	56950	15	15009	14
8213	San Diego Tlaxcatitla	56953	15	15009	4
8214	Camino A Pahuacan (Colonia Nestor Soriano)	56954	15	15009	4
8215	Las Palomas	56954	15	15009	16
8216	San Rafael	56954	15	15009	15
8217	Vetania	56954	15	15009	16
8218	El Arenal	56954	15	15009	4
8219	San Diego Huehuecalco	56955	15	15009	14
8220	Ximoco	56956	15	15009	15
8221	Tenexcaltitla	56956	15	15009	15
8222	San Pedro Nexapa	56960	15	15009	14
8223	El Ocotal	56963	15	15009	4
8224	San Juan Grande	56965	15	15009	4
8225	Nexatenco	56965	15	15009	15
8226	El Tecorral	56965	15	15009	15
8227	San Jacinto	56970	15	15015	2
8228	Santo Domingo	56970	15	15015	2
8229	Santiago	56970	15	15015	2
8230	San Bartolo	56970	15	15015	2
8231	San Martin	56970	15	15015	2
8232	San Francisco	56970	15	15015	2
8233	San Lorenzo	56970	15	15015	2
8234	San Pedro	56970	15	15015	2
8235	Natividad	56970	15	15015	2
8236	Quinta Loma Verde (Paraje Tepichilco)	56975	15	15015	15
8237	San Juan	56975	15	15015	2
8238	Ixtotempatl	56975	15	15015	15
8239	San Felipe	56975	15	15015	2
8240	San Martin	56975	15	15015	2
8241	Asuncion	56975	15	15015	2
8242	San Andres Tlalamac	56976	15	15015	14
8243	San Juan Tehuixtitlan Centro	56980	15	15015	4
8244	Las Delicias	56982	15	15015	10
8245	Nexapa	56983	15	15015	4
8246	Popo Park	56983	15	15015	14
8247	Del Cornejal	56983	15	15015	2
8248	Guadalupe	56984	15	15015	2
8249	El Arenal	56984	15	15015	2
8250	El Mirador	56984	15	15015	2
8251	Nexapa	56990	15	15034	13
8252	San Jose	56990	15	15034	2
8253	San Martin	56990	15	15034	2
8254	Xolaltenco	56990	15	15034	2
8255	Santa Catarina	56990	15	15034	2
8256	Santa Gertrudis	56990	15	15034	2
8257	San Marcos Tecomaxusco	56993	15	15034	14
8258	Tepicila	56993	15	15034	4
8259	Oxpanco	56993	15	15034	15
8260	San Juan Tlacotompa (Tlacotompa)	56996	15	15034	14
8261	Huexotitla	56996	15	15034	15
8262	Ixtactepectipac (Rancho Ixtactepectipac)	56996	15	15034	15
8263	Benito Juarez (La Aurora)	57000	15	15058	4
8264	Valle De Aragon	57100	15	15058	4
8265	Poligono Del Bordo De Xochiaca	57103	15	15058	4
8266	Campestre Guadalupana	57120	15	15058	4
8267	Ampliacion Campestre Guadalupana	57129	15	15058	4
8268	Las Antenas O Claustro De Sor Juana Ines De La C.	57130	15	15058	4
8269	Impulsora Popular Avicola	57130	15	15058	4
8270	Emiliano Zapata	57138	15	15058	17
8271	Canal De Sales	57138	15	15058	4
8272	Bosques De Viena	57138	15	15058	4
8273	Plazas De Aragon	57139	15	15058	4
8274	Jardines De Guadalupe	57140	15	15058	4
8275	Vergel De Guadalupe	57150	15	15058	4
8276	Joyas De Aragon	57158	15	15058	4
8277	Bosques De Aragon	57170	15	15058	4
8278	Escuela Nacional De Estudios Profesionales Aragon	57171	15	15058	8
8279	Las Armas	57178	15	15058	4
8280	Prados De Aragon	57179	15	15058	4
8281	Ciudad Lago	57180	15	15058	4
8282	Ampliacion Ciudad Lago	57185	15	15058	4
8283	Ampliacion Ciudad Lago El Triangulo	57185	15	15058	4
8284	Cuchilla Del Tesoro	57185	15	15058	4
8285	Ampliacion Ciudad Lago Asa (Antonio Alzate)	57188	15	15058	17
8286	Ampliacion Ciudad Lago Comunicaciones	57189	15	15058	4
8287	El Sol	57200	15	15058	4
8288	Ciudad Jardin	57205	15	15058	4
8289	Estado De Mexico	57210	15	15058	4
8290	Tamaulipas	57300	15	15058	4
8291	Tamaulipas Seccion Virgencitas	57300	15	15058	4
8292	Tamaulipas Seccion Las Flores	57310	15	15058	4
8293	Tamaulipas Seccion Palmar	57310	15	15058	4
8294	El Barco Primera Seccion	57400	15	15058	4
8295	El Barco Segunda Seccion	57400	15	15058	4
8296	El Barco Tercera Seccion	57400	15	15058	4
8297	Maravillas	57410	15	15058	4
8298	Nezahualcoyotl Primera Seccion	57420	15	15058	4
8299	Nezahualcoyotl Segunda Seccion	57420	15	15058	4
8300	Nezahualcoyotl Tercera Seccion	57420	15	15058	4
8301	Porvenir	57430	15	15058	4
8302	Las Palmas	57440	15	15058	4
8303	Martinez Del Llano	57440	15	15058	4
8304	Xochitenco	57440	15	15058	4
8305	Volcanes	57450	15	15058	4
8306	Juarez Pantitlan	57460	15	15058	4
8307	Agua Azul Grupo C Super 4 Y Super 23	57500	15	15058	4
8308	Agua Azul Grupo A Super 4	57500	15	15058	4
8309	Central	57500	15	15058	4
8310	Agua Azul Grupo B Super 4	57500	15	15058	4
8311	Agua Azul Grupo B Super 23	57500	15	15058	4
8312	Agua Azul Seccion Pirules	57510	15	15058	4
8313	Porfirio Diaz	57520	15	15058	4
8314	Modelo	57530	15	15058	4
8315	Ampliacion Romero Seccion Las Fuentes	57600	15	15058	4
8316	Pavon Seccion Silvia	57610	15	15058	4
8317	Mexico Primera Seccion	57620	15	15058	4
8318	Mexico Segunda Seccion	57620	15	15058	4
8319	Romero	57630	15	15058	4
8320	Evolucion Super 24	57700	15	15058	4
8321	Evolucion Super 22	57700	15	15058	4
8322	Evolucion Super 43	57700	15	15058	4
8323	Evolucion	57700	15	15058	4
8324	Evolucion Poniente	57708	15	15058	4
8325	Ampliacion Evolucion	57709	15	15058	4
8326	General Jose Vicente Villada	57710	15	15058	4
8327	Ampliacion General Jose Vicente Villada Oriente	57718	15	15058	4
8328	Ampliacion General Jose Vicente Villada Super 44	57718	15	15058	4
8329	Ampliacion General Jose Vicente Villada Poniente	57719	15	15058	4
8330	Atlacomulco	57720	15	15058	4
8331	Metropolitana Primera Seccion	57730	15	15058	4
8332	San Lorenzo	57739	15	15058	4
8333	Metropolitana Segunda Seccion	57740	15	15058	4
8334	Metropolitana Tercera Seccion	57750	15	15058	4
8335	Ampliacion General Jose Vicente Villada Super 43	57760	15	15058	4
8336	Esperanza	57800	15	15058	4
8337	Rey Nezahualcoyotl	57809	15	15058	10
8338	Izcalli Nezahualcoyotl	57810	15	15058	4
8339	Parque Industrial Nezahualcoyotl	57819	15	15058	10
8340	La Perla	57820	15	15058	4
8341	Ampliacion La Perla Reforma	57830	15	15058	4
8342	Reforma	57840	15	15058	4
8343	Reforma A Seccion 1	57849	15	15058	4
8344	Las Aguilas	57900	15	15058	4
8345	Constitucion De 1857	57910	15	15058	4
8346	Santa Martha	57920	15	15058	4
8347	Manantiales	57930	15	15058	4
8348	Loma Bonita	57940	15	15058	4
8349	Ampliacion Las Aguilas	57950	15	15058	4
8350	San Angel	01000	9	9010	4
8351	Los Alpes	01010	9	9010	4
8352	Guadalupe Inn	01020	9	9010	4
8353	Axotla	01030	9	9010	14
8354	Florida	01030	9	9010	4
8355	Campestre	01040	9	9010	4
8356	Tlacopac	01049	9	9010	14
8357	Ex-Hacienda De Guadalupe Chimalistac	01050	9	9010	4
8358	Altavista	01060	9	9010	4
8359	San Angel Inn	01060	9	9010	4
8360	Chimalistac	01070	9	9010	4
8361	Progreso Tizapan	01080	9	9010	4
8362	Ermita Tizapan	01089	9	9010	4
8363	La Otra Banda	01090	9	9010	2
8364	Loreto	01090	9	9010	2
8365	Tizapan	01090	9	9010	14
8366	Polvora	01100	9	9010	4
8367	La Conchita	01109	9	9010	4
8368	Belem De Las Flores	01110	9	9010	4
8369	El Capulin	01110	9	9010	4
8370	Ampliacion El Capulin	01110	9	9010	4
8371	Liberales De 1857	01110	9	9010	4
8372	Acueducto	01120	9	9010	4
8373	Cove	01120	9	9010	4
8374	Hidalgo	01120	9	9010	4
8375	Las Americas	01120	9	9010	4
8376	Ampliacion Acueducto	01125	9	9010	4
8377	Paraiso	01130	9	9010	4
8378	Molino De Santo Domingo	01130	9	9010	4
8379	Real Del Monte	01130	9	9010	4
8380	Reacomodo Pino Suarez	01139	9	9010	4
8381	Bellavista	01140	9	9010	4
8382	Jose Maria Pino Suarez	01140	9	9010	4
8383	Cristo Rey	01150	9	9010	4
8384	Tolteca	01150	9	9010	4
8385	Bosque	01160	9	9010	4
8386	Isidro Fabela	01160	9	9010	4
8387	Maria G. De Garcia Ruiz	01160	9	9010	4
8388	1A Victoria	01160	9	9010	4
8389	Abraham M. Gonzalez	01170	9	9010	4
8390	Carola	01180	9	9010	4
8391	8 De Agosto	01180	9	9010	4
8392	San Pedro De Los Pinos	01180	9	9010	4
8393	Arturo Martinez	01200	9	9010	4
8394	Santa Fe	01210	9	9010	14
8395	Lomas De Santa Fe	01219	9	9010	4
8396	La Estrella	01220	9	9010	4
8397	Bonanza	01220	9	9010	4
8398	Cuevitas	01220	9	9010	4
8399	El Cuernito	01220	9	9010	4
8400	Martires De Tacubaya	01220	9	9010	4
8401	Zenon Delgado	01220	9	9010	4
8402	Campo De Tiro Los Gamitos	01230	9	9010	4
8403	Los Gamitos	01230	9	9010	4
8404	Tlapechico	01230	9	9010	4
8405	El Piru Santa Fe	01230	9	9010	4
8406	El Piru 2A Ampliacion	01230	9	9010	4
8407	La Huerta	01239	9	9010	4
8408	Pueblo Nuevo	01240	9	9010	4
8409	El Arbol	01250	9	9010	4
8410	Ladera	01250	9	9010	4
8411	Lomas De Nuevo Mexico	01250	9	9010	4
8412	Margarita Maza De Juarez	01250	9	9010	4
8413	Tecolalco	01250	9	9010	4
8414	Ampliacion La Cebada	01259	9	9010	4
8415	La Mexicana 2A Ampliacion	01259	9	9010	4
8416	Calzada Jalalpa	01260	9	9010	4
8417	La Mexicana	01260	9	9010	4
8418	Ampliacion La Mexicana	01260	9	9010	4
8419	La Palmita	01260	9	9010	4
8420	Liberacion Proletaria	01260	9	9010	4
8421	1A Seccion Canada	01269	9	9010	4
8422	2A Seccion Canada	01269	9	9010	4
8423	El Tejocote	01270	9	9010	4
8424	La Presa	01270	9	9010	4
8425	Golondrinas	01270	9	9010	4
8426	Golondrinas 1A Seccion	01270	9	9010	4
8427	Golondrinas 2A Seccion	01270	9	9010	4
8428	Lomas De Capula	01270	9	9010	4
8429	Villa Solidaridad	01275	9	9010	4
8430	El Pirul	01276	9	9010	4
8431	Desarrollo Urbano	01278	9	9010	4
8432	Lomas De Becerra	01279	9	9010	4
8433	Arvide	01280	9	9010	4
8434	El Pocito	01280	9	9010	4
8435	Francisco Villa	01280	9	9010	4
8436	La Joya	01280	9	9010	4
8437	El Rodeo	01285	9	9010	4
8438	Reacomodo El Cuernito	01289	9	9010	4
8439	Piloto Adolfo Lopez Mateos	01290	9	9010	4
8440	Presidentes	01290	9	9010	4
8441	Jalalpa Tepito 2A Ampliacion	01296	9	9010	4
8442	Ampliacion Jalalpa	01296	9	9010	4
8443	Jalalpa Tepito	01296	9	9010	4
8444	Ampliacion Piloto Adolfo Lopez Mateos	01298	9	9010	4
8445	1A Ampliacion Presidentes	01299	9	9010	4
8446	2A Ampliacion Presidentes	01299	9	9010	4
8447	San Gabriel	01310	9	9010	4
8448	Carlos A. Madrazo	01320	9	9010	4
8449	Paseo De Las Lomas	01330	9	9010	4
8450	Bejero Del Pueblo Santa Fe	01340	9	9010	4
8451	Santa Fe	01376	9	9010	4
8452	Santa Fe Pena Blanca	01376	9	9010	4
8453	Santa Fe La Loma	01376	9	9010	4
8454	Santa Fe Centro Ciudad	01376	9	9010	4
8455	Jalalpa El Grande	01377	9	9010	4
8456	Santa Fe Tlayapaca	01389	9	9010	4
8457	Olivar Del Conde 1A Seccion	01400	9	9010	4
8458	Preconcreto	01400	9	9010	4
8459	Galeana	01407	9	9010	4
8460	Olivar Del Conde 2A Seccion	01408	9	9010	4
8461	Barrio Norte	01410	9	9010	4
8462	Palmas	01410	9	9010	4
8463	Minas Cristo Rey	01419	9	9010	4
8464	Sacramento	01420	9	9010	4
8465	Santa Maria Nonoalco	01420	9	9010	2
8466	Colina Del Sur	01430	9	9010	4
8467	Hogar Y Redencion	01450	9	9010	4
8468	Alfonso Xiii	01460	9	9010	4
8469	Alfalfar	01470	9	9010	2
8470	Molino De Rosas	01470	9	9010	4
8471	Lomas De Plateros	01480	9	9010	4
8472	La Cascada	01490	9	9010	4
8473	Santa Lucia	01500	9	9010	14
8474	Miguel Gaona Armenta	01500	9	9010	4
8475	Santa Lucia Chantepec	01509	9	9010	14
8476	Garcimarrero	01510	9	9010	4
8477	La Arana	01510	9	9010	4
8478	Los Cedros	01510	9	9010	4
8479	Ampliacion Los Pirules	01520	9	9010	4
8480	Estado De Hidalgo	01520	9	9010	4
8481	Ampliacion Estado De Hidalgo	01520	9	9010	4
8482	Piru Santa Lucia	01520	9	9010	4
8483	El Politoco	01520	9	9010	4
8484	Corpus Christy	01530	9	9010	4
8485	Tepopotla	01538	9	9010	4
8486	Acuilotla	01539	9	9010	4
8487	Cooperativa Union Olivos	01539	9	9010	4
8488	Balcones De Cehuayo	01540	9	9010	4
8489	Cehuaya	01540	9	9010	4
8490	Llano Redondo	01540	9	9010	4
8491	Punta De Cehuaya	01540	9	9010	4
8492	Villa Progresista	01548	9	9010	4
8493	Dos Rios Del Pueblo Santa Lucia	01549	9	9010	4
8494	Tepeaca	01550	9	9010	4
8495	Ampliacion Tepeaca	01550	9	9010	4
8496	Rinconada Las Cuevitas	01550	9	9010	4
8497	Ave Real	01560	9	9010	4
8498	Canutillo	01560	9	9010	4
8499	Canutillo 3A Seccion	01560	9	9010	4
8500	Canutillo 2A Seccion	01560	9	9010	4
8501	Hueytlale	01566	9	9010	4
8502	Reacomodo Valentin Gomez Farias	01569	9	9010	4
8503	Tarango	01588	9	9010	4
8504	El Rincon	01590	9	9010	4
8505	Merced Gomez	01600	9	9010	4
8506	Colinas De Tarango	01610	9	9010	4
8507	Profesor J. Arturo Lopez Martinez	01610	9	9010	4
8508	Arcos Centenario	01618	9	9010	4
8509	Ex-Hacienda De Tarango	01618	9	9010	4
8510	Rinconada De Tarango	01619	9	9010	4
8511	La Martinica	01619	9	9010	4
8512	Lomas De Tarango	01620	9	9010	4
8513	Lomas De Puerta Grande	01630	9	9010	4
8514	Puerta Grande	01630	9	9010	4
8515	Los Juristas	01630	9	9010	4
8516	Heron Proal	01640	9	9010	4
8517	Ponciano Arriaga	01645	9	9010	4
8518	La Milagrosa	01650	9	9010	4
8519	Palmas Axotitla	01650	9	9010	4
8520	Tlacuitlapa	01650	9	9010	4
8521	Ampliacion Tlacuitlapa	01650	9	9010	4
8522	2O Reacomodo Tlacuitlapa	01650	9	9010	4
8523	El Ruedo	01650	9	9010	4
8524	Santa Lucia Chantepec	01650	9	9010	4
8525	La Joyita Del Pueblo Tetelpan	01700	9	9010	4
8526	Ocotillos Del Pueblo Tetelpan	01700	9	9010	4
8527	San Agustin Del Pueblo Tetelpan	01700	9	9010	4
8528	2A Del Moral Del Pueblo Tetelpan	01700	9	9010	4
8529	Tecalcapa Del Pueblo Tetelpan	01700	9	9010	4
8530	Tetelpan	01700	9	9010	14
8531	El Encino Del Pueblo Tetelpan	01708	9	9010	4
8532	El Mirador Del Pueblo Tetelpan	01708	9	9010	4
8533	Las Aguilas	01710	9	9010	4
8534	Ampliacion Alpes	01710	9	9010	4
8535	Lomas De Guadalupe	01720	9	9010	4
8536	Alcantarilla	01729	9	9010	4
8537	Lomas De Las Aguilas	01730	9	9010	4
8538	Puente Colorado	01730	9	9010	4
8539	La Penita Del Pueblo Tetelpan	01740	9	9010	4
8540	San Clemente Norte	01740	9	9010	4
8541	San Clemente Sur	01740	9	9010	4
8542	Las Aguilas 1A Seccion	01750	9	9010	4
8543	Las Aguilas 2O Parque	01750	9	9010	4
8544	Las Aguilas 3Er. Parque	01750	9	9010	4
8545	Ampliacion Las Aguilas	01759	9	9010	4
8546	Atlamaya	01760	9	9010	4
8547	Flor De Maria	01760	9	9010	4
8548	La Herradura Del Pueblo Tetelpan	01760	9	9010	4
8549	La Angostura	01770	9	9010	4
8550	San Jose Del Olivar	01770	9	9010	4
8551	Olivar De Los Padres	01780	9	9010	4
8552	Tizampampano Del Pueblo Tetelpan	01780	9	9010	4
8553	Miguel Hidalgo	01789	9	9010	4
8554	Lomas De Los Angeles Del Pueblo Tetelpan	01790	9	9010	4
8555	Lomas De San Angel Inn	01790	9	9010	4
8556	San Bartolo Ameyalco	01800	9	9010	14
8557	Rancho San Francisco Pueblo San Bartolo Ameyalco	01807	9	9010	4
8558	Villa Verdun	01810	9	9010	4
8559	Lomas Axomiatla	01820	9	9010	4
8560	Ejido San Mateo	01820	9	9010	4
8561	Santa Rosa Xochiac	01830	9	9010	14
8562	Torres De Potrero	01840	9	9010	4
8563	Rincon De La Bolsa	01849	9	9010	4
8564	Rancho Del Carmen Del Pueblo San Bartolo Ameyalco	01849	9	9010	4
8565	Lomas De Chamontoya	01857	9	9010	4
8566	Tlacoyaque	01859	9	9010	4
8567	Lomas De La Era	01860	9	9010	4
8568	Lomas Del Capulin	01863	9	9010	4
8569	Lomas De Los Cedros	01870	9	9010	4
8570	Jardines Del Pedregal	01900	9	9010	4
8571	San Jeronimo Aculco	01904	9	9010	4
8572	Centro De Azcapotzalco	02000	9	9002	4
8573	Los Reyes	02010	9	9002	2
8574	San Rafael	02010	9	9002	4
8575	Nuevo Barrio San Rafael	02010	9	9002	2
8576	San Marcos	02020	9	9002	2
8577	Santo Tomas	02020	9	9002	4
8578	Del Maestro	02040	9	9002	4
8579	San Sebastian	02040	9	9002	4
8580	Libertad	02050	9	9002	4
8581	Santa Maria Malinalco	02050	9	9002	14
8582	Sindicato Mexicano De Electricistas	02060	9	9002	4
8583	Un Hogar Para Cada Trabajador	02060	9	9002	4
8584	Del Recreo	02070	9	9002	4
8585	Nextengo	02070	9	9002	2
8586	Claveria	02080	9	9002	4
8587	Sector Naval	02080	9	9002	4
8588	San Alvaro	02090	9	9002	4
8589	Angel Zimbron	02099	9	9002	4
8590	El Rosario	02100	9	9002	4
8591	San Martin Xochinahuac	02120	9	9002	14
8592	Nueva El Rosario	02128	9	9002	4
8593	Nueva Espana	02129	9	9002	4
8594	Tierra Nueva	02130	9	9002	4
8595	Santa Ines	02140	9	9002	4
8596	Pasteros	02150	9	9002	4
8597	Santo Domingo	02160	9	9002	14
8598	Reynosa Tamaulipas	02200	9	9002	4
8599	Santa Barbara	02230	9	9002	14
8600	San Andres	02240	9	9002	2
8601	San Andres	02240	9	9002	14
8602	Santa Catarina	02250	9	9002	14
8603	Industrial Vallejo	02300	9	9002	4
8604	Ferreria	02310	9	9002	4
8605	San Andres De Las Salinas	02320	9	9002	14
8606	Huautla De Las Salinas	02330	9	9002	2
8607	Santa Cruz De Las Salinas	02340	9	9002	4
8608	Las Salinas	02360	9	9002	4
8609	San Juan Tlihuaca	02400	9	9002	14
8610	Prados Del Rosario	02410	9	9002	4
8611	Ex-Hacienda El Rosario	02420	9	9002	4
8612	Providencia	02440	9	9002	4
8613	Tezozomoc	02459	9	9002	4
8614	La Preciosa	02460	9	9002	4
8615	Ampliacion Petrolera	02470	9	9002	4
8616	Petrolera	02480	9	9002	4
8617	San Mateo	02490	9	9002	2
8618	Unidad Cuitlahuac	02500	9	9002	4
8619	El Jaguey	02519	9	9002	4
8620	Estacion Pantaco	02520	9	9002	8
8621	Jardin Azpeitia	02530	9	9002	4
8622	Pro-Hogar	02600	9	9002	4
8623	Coltongo	02630	9	9002	2
8624	Coltongo	02630	9	9002	4
8625	Monte Alto	02640	9	9002	4
8626	Trabajadores De Hierro	02650	9	9002	4
8627	Euzkadi	02660	9	9002	4
8628	Cosmopolita	02670	9	9002	4
8629	Potrero Del Llano	02680	9	9002	4
8630	San Miguel Amantla	02700	9	9002	14
8631	San Pedro Xalpa	02710	9	9002	14
8632	Ampliacion San Pedro Xalpa	02719	9	9002	4
8633	San Antonio	02720	9	9002	4
8634	San Bartolo Cahualtongo	02720	9	9002	14
8635	San Francisco Tetecala	02730	9	9002	14
8636	Santiago Ahuizotla	02750	9	9002	14
8637	Industrial San Antonio	02760	9	9002	4
8638	Santa Lucia	02760	9	9002	2
8639	Santa Cruz Acayucan	02770	9	9002	14
8640	Plenitud	02780	9	9002	4
8641	Santa Apolonia	02790	9	9002	2
8642	Nueva Santa Maria	02800	9	9002	4
8643	Ignacio Allende	02810	9	9002	4
8644	Victoria De Las Democracias	02810	9	9002	4
8645	San Bernabe	02830	9	9002	2
8646	Obrero Popular	02840	9	9002	4
8647	Tlatilco	02860	9	9002	4
8648	San Salvador Xochimanca	02870	9	9002	4
8649	Aguilera	02900	9	9002	4
8650	Aldana	02910	9	9002	4
8651	Ampliacion Cosmopolita	02920	9	9002	4
8652	Liberacion	02930	9	9002	4
8653	Porvenir	02940	9	9002	4
8654	Del Gas	02950	9	9002	4
8655	San Francisco Xocotitla	02960	9	9002	14
8656	Ampliacion Del Gas	02970	9	9002	4
8657	Arenal	02980	9	9002	4
8658	Patrimonio Familiar	02980	9	9002	4
8659	La Raza	02990	9	9002	4
8660	Piedad Narvarte	03000	9	9014	4
8661	Atenor Salas	03010	9	9014	4
8662	Narvarte Poniente	03020	9	9014	4
8663	Narvarte Oriente	03023	9	9014	4
8664	Del Valle Centro	03100	9	9014	4
8665	Insurgentes San Borja	03100	9	9014	4
8666	Del Valle Norte	03103	9	9014	4
8667	Del Valle Sur	03104	9	9014	4
8668	Tlacoquemecatl	03200	9	9014	4
8669	Actipan	03230	9	9014	4
8670	Acacias	03240	9	9014	4
8671	Portales Sur	03300	9	9014	4
8672	Portales Norte	03303	9	9014	4
8673	Santa Cruz Atoyac	03310	9	9014	4
8674	Residencial Emperadores	03320	9	9014	4
8675	Xoco	03330	9	9014	4
8676	General Pedro Maria Anaya	03340	9	9014	4
8677	Alamos	03400	9	9014	4
8678	Postal	03410	9	9014	4
8679	Miguel Aleman	03420	9	9014	4
8680	Josefa Ortiz De Dominguez	03430	9	9014	4
8681	Ninos Heroes	03440	9	9014	4
8682	Nativitas	03500	9	9014	4
8683	Moderna	03510	9	9014	4
8684	Iztaccihuatl	03520	9	9014	4
8685	Villa De Cortes	03530	9	9014	4
8686	Del Carmen	03540	9	9014	4
8687	Zacahuitzco	03550	9	9014	4
8688	Albert	03560	9	9014	4
8689	Portales Oriente	03570	9	9014	4
8690	Miravalle	03580	9	9014	4
8691	Ermita	03590	9	9014	4
8692	Vertiz Narvarte	03600	9	9014	4
8693	Americas Unidas	03610	9	9014	4
8694	Periodista	03620	9	9014	4
8695	Independencia	03630	9	9014	4
8696	Del Lago	03640	9	9014	4
8697	Letran Valle	03650	9	9014	4
8698	San Simon Ticumac	03660	9	9014	4
8699	Santa Maria Nonoalco	03700	9	9014	4
8700	Ciudad De Los Deportes	03710	9	9014	4
8701	Nochebuena	03720	9	9014	4
8702	San Juan	03730	9	9014	4
8703	Extremadura Insurgentes	03740	9	9014	4
8704	San Pedro De Los Pinos	03800	9	9014	4
8705	Napoles	03810	9	9014	4
8706	8 De Agosto	03820	9	9014	4
8707	Ampliacion Napoles	03840	9	9014	4
8708	San Jose Insurgentes	03900	9	9014	4
8709	Mixcoac	03910	9	9014	4
8710	Insurgentes Mixcoac	03920	9	9014	4
8711	Merced Gomez	03930	9	9014	4
8712	Credito Constructor	03940	9	9014	4
8713	Villa Coyoacan	04000	9	9003	4
8714	Santa Catarina	04010	9	9003	2
8715	La Concepcion	04020	9	9003	2
8716	San Lucas	04030	9	9003	2
8717	Parque San Andres	04040	9	9003	4
8718	Del Carmen	04100	9	9003	4
8719	San Diego Churubusco	04120	9	9003	4
8720	San Mateo	04120	9	9003	4
8721	Campestre Churubusco	04200	9	9003	4
8722	Churubusco Country Club	04210	9	9003	4
8723	Prado Churubusco	04230	9	9003	4
8724	Hermosillo	04240	9	9003	4
8725	Paseos De Taxquena	04250	9	9003	4
8726	San Francisco Culhuacan Barrio De San Francisco	04260	9	9003	2
8727	San Francisco Culhuacan Barrio De La Magdalena	04260	9	9003	2
8728	San Francisco Culhuacan Barrio De Santa Ana	04260	9	9003	2
8729	San Francisco Culhuacan Barrio De San Juan	04260	9	9003	2
8730	Ajusco	04300	9	9003	4
8731	Romero De Terreros	04310	9	9003	4
8732	Oxtopulco Universidad	04318	9	9003	2
8733	Cuadrante De San Francisco	04320	9	9003	4
8734	Pedregal De San Francisco	04320	9	9003	4
8735	El Rosedal	04330	9	9003	4
8736	Los Reyes	04330	9	9003	14
8737	Del Nino Jesus	04330	9	9003	2
8738	Copilco El Bajo	04340	9	9003	4
8739	Copilco El Alto	04360	9	9003	4
8740	Copilco Universidad	04360	9	9003	4
8741	Pedregal De Santo Domingo	04369	9	9003	4
8742	Atlantida	04370	9	9003	4
8743	Ciudad Jardin	04370	9	9003	4
8744	El Rosario	04380	9	9003	4
8745	La Candelaria	04380	9	9003	14
8746	Huayamilpas	04390	9	9003	4
8747	Nueva Diaz Ordaz	04390	9	9003	4
8748	Educacion	04400	9	9003	4
8749	Petrolera Taxquena	04410	9	9003	4
8750	Ex-Ejido De San Francisco Culhuacan	04420	9	9003	4
8751	Culhuacan Ctm Seccion V	04440	9	9003	4
8752	Culhuacan Ctm Seccion Ii	04440	9	9003	4
8753	Culhuacan Ctm Seccion I	04440	9	9003	4
8754	El Centinela	04450	9	9003	4
8755	Avante	04460	9	9003	4
8756	Presidentes Ejidales 1A Seccion	04470	9	9003	4
8757	Presidentes Ejidales 2A Seccion	04470	9	9003	4
8758	Culhuacan Ctm Seccion Vi	04480	9	9003	4
8759	Culhuacan Ctm Seccion Iii	04480	9	9003	4
8760	Culhuacan Ctm Croc	04480	9	9003	4
8761	Culhuacan Ctm Seccion X-A	04480	9	9003	4
8762	Culhuacan Ctm Seccion Vii	04489	9	9003	4
8763	Culhuacan Ctm Seccion Piloto	04490	9	9003	4
8764	Culhuacan Ctm Canal Nacional	04490	9	9003	4
8765	Jardines Del Pedregal De San Angel	04500	9	9003	4
8766	Universidad Nacional Autonoma De Mexico	04510	9	9003	8
8767	La Otra Banda	04519	9	9003	4
8768	Insurgentes Cuicuilco	04530	9	9003	4
8769	Pedregal De Santa Ursula	04600	9	9003	4
8770	Xotepingo	04610	9	9003	4
8771	San Pablo Tepetlapa	04620	9	9003	14
8772	Adolfo Ruiz Cortines	04630	9	9003	4
8773	El Reloj	04640	9	9003	4
8774	Santa Ursula Coapa	04650	9	9003	14
8775	Joyas Del Pedregal	04660	9	9003	4
8776	Pedregal De Carrasco	04700	9	9003	4
8777	Olimpica	04710	9	9003	4
8778	Cantil Del Pedregal	04730	9	9003	4
8779	Bosques De Tetlameya	04730	9	9003	4
8780	El Caracol	04739	9	9003	4
8781	Alianza Popular Revolucionaria	04800	9	9003	4
8782	Los Cedros	04800	9	9003	4
8783	Prados De Coyoacan	04810	9	9003	4
8784	Emiliano Zapata	04815	9	9003	4
8785	Los Cipreses	04830	9	9003	4
8786	Ex-Ejido De San Pablo Tepetlapa	04840	9	9003	4
8787	Espartaco	04870	9	9003	4
8788	Jardines De Coyoacan	04890	9	9003	4
8789	Los Olivos	04890	9	9003	4
8790	El Parque De Coyoacan	04899	9	9003	4
8791	Culhuacan Ctm Seccion Viii	04909	9	9003	4
8792	Culhuacan Ctm Seccion Ix-A	04909	9	9003	4
8793	Culhuacan Ctm Seccion Ix-B	04909	9	9003	4
8794	Carmen Serdan	04910	9	9003	4
8795	Cafetales	04918	9	9003	4
8796	Emiliano Zapata Fraccionamiento Popular	04919	9	9003	4
8797	Los Girasoles	04920	9	9003	4
8798	Las Campanas	04929	9	9003	4
8799	Santa Cecilia	04930	9	9003	4
8800	Campestre Coyoacan	04938	9	9003	4
8801	Culhuacan Ctm Seccion X	04939	9	9003	4
8802	Los Sauces	04940	9	9003	4
8803	El Mirador	04950	9	9003	4
8804	Villa Quietud	04960	9	9003	4
8805	Haciendas De Coyoacan	04970	9	9003	4
8806	Ex-Ejido De Santa Ursula Coapa	04980	9	9003	4
8807	Ex-Hacienda Coapa	04980	9	9003	4
8808	Viejo Ejido De Santa Ursula Coapa	04980	9	9003	4
8809	Cuajimalpa	05000	9	9004	4
8810	Zentlapatl	05010	9	9004	4
8811	Loma Del Padre	05020	9	9004	4
8812	San Pedro	05030	9	9004	4
8813	La Manzanita	05030	9	9004	4
8814	San Pablo Chimalpa	05050	9	9004	14
8815	Lomas De Vista Hermosa	05100	9	9004	4
8816	Cooperativa Palo Alto	05110	9	9004	4
8817	Granjas Palo Alto	05118	9	9004	4
8818	Campestre Palo Alto	05119	9	9004	4
8819	Bosques De Las Lomas	05120	9	9004	4
8820	Lomas Del Chamizal	05129	9	9004	4
8821	San Jose De Los Cedros	05200	9	9004	4
8822	Granjas Navidad	05219	9	9004	4
8823	Tepetongo	05220	9	9004	4
8824	El Ebano	05230	9	9004	4
8825	El Molino	05240	9	9004	4
8826	Jesus Del Monte	05260	9	9004	4
8827	Amado Nervo	05269	9	9004	4
8828	Manzanastitla	05270	9	9004	4
8829	Adolfo Lopez Mateos	05280	9	9004	4
8830	El Molinito	05310	9	9004	4
8831	El Yaqui	05320	9	9004	4
8832	Lomas De Memetla	05330	9	9004	4
8833	Memetla	05330	9	9004	4
8834	Ampliacion Memetla	05330	9	9004	4
8835	Ampliacion El Yaqui	05330	9	9004	4
8836	Santa Fe Cuajimalpa	05348	9	9004	4
8837	Locaxco	05360	9	9004	4
8838	Las Tinajas	05370	9	9004	4
8839	Lomas De San Pedro	05379	9	9004	4
8840	El Tianguillo	05400	9	9004	4
8841	San Lorenzo Acopilco	05410	9	9004	14
8842	1¬∞ De Mayo	05410	9	9004	4
8843	Contadero	05500	9	9004	4
8844	La Venta	05520	9	9004	4
8845	Abdias Garcia Soto	05530	9	9004	4
8846	San Mateo Tlaltenango	05600	9	9004	14
8847	Santa Rosa Xochiac	05610	9	9004	14
8848	Cruz Blanca	05700	9	9004	4
8849	Las Maromas	05710	9	9004	4
8850	Xalpa	05730	9	9004	4
8851	La Pila	05750	9	9004	4
8852	Las Lajas	05760	9	9004	4
8853	Agua Bendita	05780	9	9004	4
8854	Puerto Las Cruces	05790	9	9004	4
8855	Centro (Area 1)	06000	9	9015	4
8856	Centro (Area 2)	06010	9	9015	4
8857	Centro (Area 3)	06020	9	9015	4
8858	Tabacalera	06030	9	9015	4
8859	Centro (Area 4)	06040	9	9015	4
8860	Centro (Area 5)	06050	9	9015	4
8861	Centro (Area 6)	06060	9	9015	4
8862	Centro (Area 7)	06070	9	9015	4
8863	Centro (Area 8)	06080	9	9015	4
8864	Centro (Area 9)	06090	9	9015	4
8865	Hipodromo	06100	9	9015	4
8866	Condesa	06140	9	9015	4
8867	Hipodromo Condesa	06170	9	9015	4
8868	Morelos	06200	9	9015	4
8869	Peralvillo	06220	9	9015	4
8870	Valle Gomez	06240	9	9015	4
8871	Ex-Hipodromo De Peralvillo	06250	9	9015	4
8872	Maza	06270	9	9015	4
8873	Felipe Pescador	06280	9	9015	4
8874	Guerrero	06300	9	9015	4
8875	Buenavista	06350	9	9015	4
8876	Santa Maria La Ribera	06400	9	9015	4
8877	Santa Maria Insurgentes	06430	9	9015	4
8878	Atlampa	06450	9	9015	4
8879	San Rafael	06470	9	9015	4
8880	Cuauhtemoc	06500	9	9015	4
8881	Juarez	06600	9	9015	4
8882	Roma Norte	06700	9	9015	4
8883	Doctores	06720	9	9015	4
8884	Roma Sur	06760	9	9015	4
8885	Buenos Aires	06780	9	9015	4
8886	Obrera	06800	9	9015	4
8887	Transito	06820	9	9015	4
8888	Esperanza	06840	9	9015	4
8889	Asturias	06850	9	9015	4
8890	Vista Alegre	06860	9	9015	4
8891	Paulino Navarro	06870	9	9015	4
8892	Algarin	06880	9	9015	4
8893	Ampliacion Asturias	06890	9	9015	4
8894	Nonoalco Tlatelolco	06900	9	9015	4
8895	San Simon Tolnahuac	06920	9	9015	4
8896	Aragon La Villa	07000	9	9005	4
8897	Rosas Del Tepeyac	07010	9	9005	4
8898	Santa Isabel Tola	07010	9	9005	4
8899	Tepetates	07010	9	9005	4
8900	Tepeyac Insurgentes	07020	9	9005	4
8901	Santiago Atzacoalco	07040	9	9005	14
8902	Villa Gustavo A. Madero	07050	9	9005	4
8903	15 De Agosto	07058	9	9005	4
8904	Estanzuela	07060	9	9005	4
8905	Triunfo De La Republica	07069	9	9005	4
8906	La Cruz	07070	9	9005	4
8907	Dinamita	07070	9	9005	4
8908	Martin Carrera	07070	9	9005	4
8909	Gabriel Hernandez	07080	9	9005	4
8910	Ampliacion Gabriel Hernandez	07089	9	9005	4
8911	C.T.M. Atzacoalco	07090	9	9005	4
8912	C.T.M. El Risco	07090	9	9005	4
8913	Cuautepec Barrio Alto	07100	9	9005	4
8914	San Miguel	07100	9	9005	4
8915	San Antonio	07109	9	9005	4
8916	Lomas De Cuautepec	07110	9	9005	4
8917	Malacates	07119	9	9005	4
8918	Ampliacion Malacates	07119	9	9005	4
8919	Compositores Mexicanos	07130	9	9005	4
8920	El Tepetatal	07130	9	9005	4
8921	Arboledas	07140	9	9005	4
8922	Ampliacion Arboledas	07140	9	9005	4
8923	Forestal	07140	9	9005	4
8924	Forestal I	07140	9	9005	4
8925	Forestal Ii	07144	9	9005	4
8926	La Lengueta	07144	9	9005	4
8927	Parque Metropolitano	07149	9	9005	4
8928	Juventino Rosas	07150	9	9005	4
8929	La Casilda	07150	9	9005	4
8930	Loma La Palma	07160	9	9005	4
8931	Luis Donaldo Colosio	07164	9	9005	4
8932	Tlacaelel	07164	9	9005	4
8933	Graciano Sanchez	07164	9	9005	4
8934	Prados De Cuautepec	07164	9	9005	4
8935	Palmatitla	07170	9	9005	4
8936	Cocoyotes	07180	9	9005	4
8937	General Felipe Berriozabal	07180	9	9005	4
8938	Ampliacion Cocoyotes	07180	9	9005	4
8939	6 De Junio	07183	9	9005	4
8940	Vista Hermosa	07187	9	9005	4
8941	Tlalpexco	07188	9	9005	4
8942	Ahuehuetes	07189	9	9005	4
8943	Valle De Madero	07190	9	9005	4
8944	Del Carmen	07199	9	9005	4
8945	Cuautepec De Madero	07200	9	9005	4
8946	Del Bosque	07207	9	9005	4
8947	Guadalupe Victoria Cuautepec	07209	9	9005	4
8948	Chalma De Guadalupe	07210	9	9005	4
8949	Ampliacion Chalma De Guadalupe	07214	9	9005	4
8950	Castillo Chico	07220	9	9005	4
8951	Castillo Grande	07220	9	9005	4
8952	Ampliacion Castillo Grande	07224	9	9005	4
8953	Zona Escolar	07230	9	9005	4
8954	Zona Escolar Oriente	07239	9	9005	4
8955	El Arbolillo	07240	9	9005	4
8956	Benito Juarez	07250	9	9005	4
8957	Ampliacion Benito Juarez	07259	9	9005	4
8958	Solidaridad Nacional	07268	9	9005	4
8959	Residencial Acueducto De Guadalupe	07270	9	9005	4
8960	Acueducto De Guadalupe	07279	9	9005	4
8961	Jorge Negrete	07280	9	9005	4
8962	La Pastora	07290	9	9005	4
8963	Lindavista Norte	07300	9	9005	4
8964	Lindavista Sur	07300	9	9005	4
8965	Candelaria Ticoman	07310	9	9005	2
8966	La Purisima Ticoman	07320	9	9005	2
8967	Residencial La Escalera	07320	9	9005	4
8968	Santa Maria Ticoman	07330	9	9005	4
8969	La Laguna Ticoman	07340	9	9005	2
8970	San Jose Ticoman	07340	9	9005	4
8971	Guadalupe Ticoman	07350	9	9005	2
8972	San Juan Y Guadalupe Ticoman	07350	9	9005	2
8973	San Rafael Ticoman	07359	9	9005	2
8974	San Pedro Zacatenco	07360	9	9005	4
8975	Residencial Zacatenco	07369	9	9005	4
8976	Capultitlan	07370	9	9005	4
8977	Maximino Avila Camacho	07380	9	9005	4
8978	Tlacamaca	07380	9	9005	4
8979	Salvador Diaz Miron	07400	9	9005	4
8980	Juan Gonzalez Romero	07410	9	9005	4
8981	Villa Hermosa	07410	9	9005	4
8982	El Coyol	07420	9	9005	4
8983	Nueva Atzacoalco	07420	9	9005	4
8984	Del Obrero	07430	9	9005	4
8985	Vasco De Quiroga	07440	9	9005	4
8986	Dm Nacional	07450	9	9005	4
8987	Ferrocarrilera	07455	9	9005	4
8988	Li Legislatura	07456	9	9005	4
8989	Granjas Modernas	07460	9	9005	4
8990	Constitucion De La Republica	07469	9	9005	4
8991	Ampliacion San Juan De Aragon	07470	9	9005	4
8992	San Pedro El Chico	07480	9	9005	4
8993	La Pradera	07500	9	9005	4
8994	Pradera Ii Seccion	07509	9	9005	4
8995	San Felipe De Jesus	07510	9	9005	4
8996	25 De Julio	07520	9	9005	4
8997	Campestre Aragon	07530	9	9005	4
8998	La Esmeralda	07540	9	9005	4
8999	Providencia	07550	9	9005	4
9000	Ampliacion Providencia	07560	9	9005	4
9001	Villa De Aragon	07570	9	9005	4
9002	Ampliacion Casas Aleman	07580	9	9005	4
9003	Progreso Nacional	07600	9	9005	4
9004	Santa Rosa	07620	9	9005	4
9005	San Jose De La Escalera	07630	9	9005	4
9006	Santiago Atepetlac	07640	9	9005	4
9007	Ampliacion Progreso Nacional	07650	9	9005	4
9008	Guadalupe Proletaria	07670	9	9005	4
9009	Ampliacion Guadalupe Proletaria	07680	9	9005	4
9010	Nueva Industrial Vallejo	07700	9	9005	4
9011	Siete Maravillas	07707	9	9005	4
9012	Torres Lindavista	07708	9	9005	4
9013	Lindavista Vallejo I Seccion	07720	9	9005	4
9014	Churubusco Tepeyac	07730	9	9005	4
9015	Montevideo	07730	9	9005	4
9016	San Bartolo Atepehuacan	07730	9	9005	4
9017	Planetario Lindavista	07739	9	9005	4
9018	Valle Del Tepeyac	07740	9	9005	4
9019	Nueva Vallejo	07750	9	9005	4
9020	Lindavista Vallejo Iii Seccion	07754	9	9005	4
9021	Lindavista Vallejo Ii Seccion	07755	9	9005	4
9022	Magdalena De Las Salinas	07760	9	9005	4
9023	Panamericana	07770	9	9005	4
9024	Ampliacion Panamericana	07770	9	9005	4
9025	Defensores De La Republica	07780	9	9005	4
9026	Heroe De Nacozari	07780	9	9005	4
9027	Guadalupe Victoria	07790	9	9005	4
9028	Vallejo Poniente	07790	9	9005	4
9029	Industrial	07800	9	9005	4
9030	Estrella	07810	9	9005	4
9031	Aragon Inguaran	07820	9	9005	4
9032	Tres Estrellas	07820	9	9005	4
9033	Gertrudis Sanchez 1A Seccion	07830	9	9005	4
9034	Gertrudis Sanchez 3A Seccion	07838	9	9005	4
9035	Gertrudis Sanchez 2A Seccion	07839	9	9005	4
9036	Guadalupe Tepeyac	07840	9	9005	4
9037	7 De Noviembre	07840	9	9005	4
9038	Bondojito	07850	9	9005	4
9039	Faja De Oro	07850	9	9005	4
9040	Ampliacion Emiliano Zapata	07858	9	9005	4
9041	Ampliacion Martires De Rio Blanco	07859	9	9005	4
9042	La Joyita	07860	9	9005	4
9043	Tablas De San Agustin	07860	9	9005	4
9044	Belisario Dominguez	07869	9	9005	4
9045	Guadalupe Insurgentes	07870	9	9005	4
9046	Vallejo	07870	9	9005	4
9047	Martires De Rio Blanco	07880	9	9005	4
9048	Emiliano Zapata	07889	9	9005	4
9049	Cuchilla La Joya	07890	9	9005	4
9050	La Joya	07890	9	9005	4
9051	Nueva Tenochtitlan	07890	9	9005	4
9052	La Malinche	07899	9	9005	4
9053	Cuchilla Del Tesoro	07900	9	9005	4
9054	San Juan De Aragon Vii Seccion	07910	9	9005	4
9055	San Juan De Aragon Vi Seccion	07918	9	9005	4
9056	Ex Ejido San Juan De Aragon Sector 32	07919	9	9005	4
9057	El Olivo	07920	9	9005	4
9058	San Juan De Aragon	07920	9	9005	4
9059	Indeco	07930	9	9005	4
9060	Heroes De Chapultepec	07939	9	9005	4
9061	Ex Ejido San Juan De Aragon Sector 33	07940	9	9005	4
9062	San Juan De Aragon	07950	9	9005	14
9063	Heroes De Cerro Prieto	07960	9	9005	4
9064	Ex Escuela De Tiro	07960	9	9005	4
9065	Fernando Casas Aleman	07960	9	9005	4
9066	San Juan De Aragon I Seccion	07969	9	9005	4
9067	San Juan De Aragon Ii Seccion	07969	9	9005	4
9068	San Juan De Aragon Iii Seccion	07970	9	9005	4
9069	San Juan De Aragon Iv Seccion	07979	9	9005	4
9070	San Juan De Aragon V Seccion	07979	9	9005	4
9071	Narciso Bassols	07980	9	9005	4
9072	C.T.M. Aragon	07990	9	9005	4
9073	Gabriel Ramos Millan Seccion Bramadero	08000	9	9006	4
9074	Ex-Ejido De La Magdalena Mixiuhca	08010	9	9006	4
9075	Ampliacion Gabriel Ramos Millan	08020	9	9006	4
9076	Gabriel Ramos Millan Seccion Cuchilla	08030	9	9006	4
9077	Carlos Zapata Vela	08040	9	9006	4
9078	Agricola Pantitlan	08100	9	9006	4
9079	Viaducto Piedad	08200	9	9006	4
9080	Nueva Santa Anita	08210	9	9006	4
9081	San Pedro	08220	9	9006	2
9082	San Francisco Xicaltongo	08230	9	9006	2
9083	Santiago Norte	08240	9	9006	2
9084	Santa Anita	08300	9	9006	4
9085	La Cruz	08310	9	9006	4
9086	Fraccionamiento Coyuya	08320	9	9006	4
9087	Granjas Mexico	08400	9	9006	4
9088	Cuchilla Agricola Oriental	08420	9	9006	4
9089	Agricola Oriental	08500	9	9006	4
9090	El Rodeo	08510	9	9006	4
9091	La Asuncion	08600	9	9006	2
9092	Zapotla	08610	9	9006	2
9093	Los Reyes	08620	9	9006	2
9094	San Miguel	08650	9	9006	2
9095	Juventino Rosas	08700	9	9006	4
9096	Tlazintla	08710	9	9006	4
9097	Gabriel Ramos Millan Seccion Tlacotal	08720	9	9006	4
9098	Gabriel Ramos Millan	08730	9	9006	4
9099	Inpi Picos	08760	9	9006	4
9100	Los Picos De Iztacalco Seccion 2A	08760	9	9006	4
9101	Los Picos De Iztacalco Seccion 1B	08760	9	9006	4
9102	Los Picos De Iztacalco Seccion 1A	08770	9	9006	4
9103	Santiago Sur	08800	9	9006	2
9104	Reforma Iztaccihuatl Norte	08810	9	9006	4
9105	Militar Marte	08830	9	9006	4
9106	Reforma Iztaccihuatl Sur	08840	9	9006	4
9107	Infonavit Iztacalco	08900	9	9006	4
9108	Santa Cruz	08910	9	9006	2
9109	Jardines Tecma	08920	9	9006	4
9110	Campamento 2 De Octubre	08930	9	9006	4
9111	La Asuncion	09000	9	9007	2
9112	San Ignacio	09000	9	9007	2
9113	San Jose	09000	9	9007	2
9114	San Lucas	09000	9	9007	2
9115	San Pablo	09000	9	9007	2
9116	San Pedro	09000	9	9007	2
9117	Santa Barbara	09000	9	9007	2
9118	Real Del Moral	09010	9	9007	4
9119	Doctor Alfonso Ortiz Tirado	09020	9	9007	4
9120	Paseos De Churubusco	09030	9	9007	4
9121	Central De Abasto	09040	9	9007	4
9122	Escuadron 201	09060	9	9007	4
9123	Sector Popular	09060	9	9007	4
9124	Granjas De San Antonio	09070	9	9007	4
9125	Cacama	09080	9	9007	4
9126	Unidad Modelo	09089	9	9007	4
9127	Heroes De Churubusco	09090	9	9007	4
9128	Mexicaltzingo	09099	9	9007	14
9129	Juan Escutia	09100	9	9007	4
9130	San Lorenzo Xicotencatl	09130	9	9007	14
9131	Santa Martha Acatitla Norte	09140	9	9007	4
9132	Ermita Zaragoza	09180	9	9007	4
9133	Unidad Vicente Guerrero	09200	9	9007	4
9134	Chinampac De Juarez	09208	9	9007	4
9135	Renovacion	09209	9	9007	4
9136	Tepalcates	09210	9	9007	4
9137	Unidad Ejercito Constitucionalista	09220	9	9007	4
9138	Alvaro Obregon	09230	9	9007	4
9139	Ejercito De Oriente	09230	9	9007	4
9140	El Paraiso	09230	9	9007	4
9141	Jose Maria Morelos Y Pavon	09230	9	9007	4
9142	Ejercito De Oriente Zona Penon	09239	9	9007	4
9143	Progresista	09240	9	9007	4
9144	La Regadera	09250	9	9007	4
9145	Constitucion De 1917	09260	9	9007	4
9146	Colonial Iztapalapa	09270	9	9007	4
9147	Jacarandas	09280	9	9007	4
9148	Santa Cruz Meyehualco	09290	9	9007	4
9149	Guadalupe Del Moral	09300	9	9007	4
9150	Leyes De Reforma 1A Seccion	09310	9	9007	4
9151	Leyes De Reforma 2A Seccion	09310	9	9007	4
9152	Leyes De Reforma 3A Seccion	09310	9	9007	4
9153	Cuchilla Del Moral	09319	9	9007	4
9154	Sideral	09320	9	9007	4
9155	Albarrada	09350	9	9007	4
9156	Eva Samano De Lopez Mateos	09359	9	9007	4
9157	San Miguel	09360	9	9007	2
9158	Ampliacion San Miguel	09360	9	9007	4
9159	San Juanico Nextipac	09400	9	9007	14
9160	El Sifon	09400	9	9007	4
9161	Aculco	09410	9	9007	14
9162	Jardines De Churubusco	09410	9	9007	4
9163	Magdalena Atlazolpa	09410	9	9007	14
9164	San Jose Aculco	09410	9	9007	4
9165	Los Picos Vi-B	09420	9	9007	4
9166	Nueva Rosita	09420	9	9007	4
9167	Purisima Atlazolpa	09429	9	9007	4
9168	Apatlaco	09430	9	9007	4
9169	El Triunfo	09430	9	9007	4
9170	Ampliacion El Triunfo	09438	9	9007	4
9171	El Retono	09440	9	9007	4
9172	San Andres Tetepilco	09440	9	9007	4
9173	Zacahuitzco	09440	9	9007	4
9174	Banjidal	09450	9	9007	4
9175	Justo Sierra	09460	9	9007	4
9176	Sinatel	09470	9	9007	4
9177	Ampliacion Sinatel	09479	9	9007	4
9178	El Prado	09480	9	9007	4
9179	Santa Maria Aztahuacan	09500	9	9007	14
9180	Santa Maria Aztahuacan Ampliacion	09500	9	9007	4
9181	Santa Martha Acatitla	09510	9	9007	14
9182	El Eden	09520	9	9007	4
9183	San Sebastian Tecoloxtitla	09520	9	9007	14
9184	Santa Martha Acatitla Sur	09530	9	9007	4
9185	Monte Alban	09550	9	9007	4
9186	Paraje Zacatepec	09560	9	9007	4
9187	Santa Maria Aztahuacan	09570	9	9007	4
9188	Ejercito De Agua Prieta	09578	9	9007	4
9189	Santiago Acahualtepec	09600	9	9007	14
9190	Santiago Acahualtepec 1Ra. Ampliacion	09608	9	9007	4
9191	Santiago Acahualtepec 2A. Ampliacion	09609	9	9007	4
9192	Lomas De Zaragoza	09620	9	9007	4
9193	San Miguel Teotongo Seccion Corrales	09630	9	9007	4
9194	San Miguel Teotongo Seccion Acorralado	09630	9	9007	4
9195	San Miguel Teotongo Seccion Avisadero	09630	9	9007	4
9196	San Miguel Teotongo Seccion Capilla	09630	9	9007	4
9197	San Miguel Teotongo Seccion Guadalupe	09630	9	9007	4
9198	San Miguel Teotongo Seccion Iztlahuaca	09630	9	9007	4
9199	San Miguel Teotongo Seccion Jardines	09630	9	9007	4
9200	San Miguel Teotongo Seccion La Cruz	09630	9	9007	4
9201	San Miguel Teotongo Seccion Loma Alta	09630	9	9007	4
9202	San Miguel Teotongo Seccion Mercedes	09630	9	9007	4
9203	San Miguel Teotongo Seccion Palmitas	09630	9	9007	4
9204	San Miguel Teotongo Seccion Puente	09630	9	9007	4
9205	San Miguel Teotongo Seccion Ranchito	09630	9	9007	4
9206	San Miguel Teotongo Seccion Rancho Bajo	09630	9	9007	4
9207	San Miguel Teotongo Seccion Torres	09630	9	9007	4
9208	Campestre Potrero	09637	9	9007	4
9209	Ampliacion Emiliano Zapata	09638	9	9007	4
9210	Lomas De La Estancia	09640	9	9007	4
9211	Xalpa	09640	9	9007	4
9212	San Pablo	09648	9	9007	4
9213	Citlalli	09660	9	9007	4
9214	Palmitas	09670	9	9007	4
9215	Tenorios	09680	9	9007	4
9216	Barranca De Guadalupe	09689	9	9007	4
9217	Iztlahuacan	09690	9	9007	4
9218	Miravalles	09696	9	9007	4
9219	Miguel De La Madrid Hurtado	09698	9	9007	4
9220	Buenavista	09700	9	9007	4
9221	Carlos Hank Gonzalez	09700	9	9007	4
9222	Desarrollo Urbano Quetzalcoatl	09700	9	9007	4
9223	Santa Cruz Meyehualco	09700	9	9007	14
9224	Degollado	09704	9	9007	4
9225	Degollado - Mexicatlalli	09705	9	9007	4
9226	San Jose Buenavista	09706	9	9007	4
9227	Mixcoatl	09708	9	9007	4
9228	Lomas De Santa Cruz	09709	9	9007	4
9229	Los Angeles Apanoaya	09710	9	9007	4
9230	Francisco Villa	09720	9	9007	4
9231	La Era	09720	9	9007	4
9232	Reforma Politica	09730	9	9007	4
9233	Presidentes De Mexico	09740	9	9007	4
9234	Insurgentes	09750	9	9007	4
9235	La Polvorilla	09750	9	9007	4
9236	Las Penas	09750	9	9007	4
9237	Consejo Agrarista Mexicano	09760	9	9007	4
9238	El Triangulo	09769	9	9007	4
9239	Puente Blanco	09770	9	9007	4
9240	Ano De Juarez	09780	9	9007	4
9241	Lomas De San Lorenzo	09780	9	9007	4
9242	San Lorenzo Tezonco	09790	9	9007	14
9243	Culhuacan	09800	9	9007	14
9244	El Mirador	09800	9	9007	4
9245	Estrella Culhuacan	09800	9	9007	4
9246	Fuego Nuevo	09800	9	9007	4
9247	San Antonio Culhuacan	09800	9	9007	4
9248	San Antonio Culhuacan	09800	9	9007	2
9249	San Simon Culhuacan	09800	9	9007	2
9250	Tula	09800	9	9007	2
9251	Valle De Luces	09800	9	9007	4
9252	Granjas Esmeralda	09810	9	9007	4
9253	Los Cipreses	09810	9	9007	4
9254	Minerva	09810	9	9007	4
9255	Progreso Del Sur	09810	9	9007	4
9256	Valle Del Sur	09819	9	9007	4
9257	El Santuario	09820	9	9007	4
9258	Estrella Del Sur	09820	9	9007	4
9259	Ricardo Flores Magon	09820	9	9007	4
9260	Santa Isabel Industrial	09820	9	9007	4
9261	Ampliacion Ricardo Flores Magon	09828	9	9007	4
9262	Ampliacion El Santuario	09829	9	9007	4
9263	El Manto	09830	9	9007	4
9264	El Molino	09830	9	9007	4
9265	Lomas El Manto	09830	9	9007	4
9266	Los Angeles	09830	9	9007	4
9267	Paraje San Juan	09830	9	9007	4
9268	San Miguel 8Va. Ampliacion	09837	9	9007	4
9269	Plan De Iguala	09838	9	9007	4
9270	Ampliacion Paraje San Juan	09839	9	9007	4
9271	San Juan Joya	09839	9	9007	4
9272	Los Reyes Culhuacan	09840	9	9007	14
9273	Ampliacion Los Reyes	09849	9	9007	4
9274	San Juan Xalpa	09850	9	9007	4
9275	San Nicolas Tolentino	09850	9	9007	4
9276	Santa Maria Del Monte	09850	9	9007	4
9277	Estado De Veracruz	09856	9	9007	4
9278	Ampliacion Veracruzana	09856	9	9007	4
9279	Paraje San Juan Cerro	09858	9	9007	4
9280	Benito Juarez	09859	9	9007	4
9281	Bellavista	09860	9	9007	4
9282	Ampliacion Bellavista	09860	9	9007	4
9283	Casa Blanca	09860	9	9007	4
9284	Cerro De La Estrella	09860	9	9007	4
9285	Parque Nacional Cerro De La Estrella	09860	9	9007	4
9286	El Rodeo	09860	9	9007	4
9287	San Juan Estrella	09868	9	9007	4
9288	12 De Diciembre	09870	9	9007	4
9289	San Andres Tomatlan	09870	9	9007	4
9290	San Andres Tomatlan	09870	9	9007	14
9291	Santa Maria Tomatlan	09870	9	9007	14
9292	El Vergel	09880	9	9007	4
9293	Granjas Estrella	09880	9	9007	4
9294	Lomas Estrella	09890	9	9007	4
9295	Carlos Jonguitud Barrios	09897	9	9007	4
9296	Guadalupe	09900	9	9007	2
9297	San Antonio	09900	9	9007	2
9298	San Lorenzo	09900	9	9007	2
9299	La Esperanza	09910	9	9007	4
9300	Jose Lopez Portillo	09920	9	9007	4
9301	El Rosario	09930	9	9007	4
9302	Jardines De San Lorenzo Tezonco	09940	9	9007	4
9303	Celoalliotli	09960	9	9007	4
9304	Uscovi	09960	9	9007	4
9305	El Molino Tezonco	09960	9	9007	4
9306	Allapetlalli	09960	9	9007	4
9307	La Planta	09960	9	9007	4
9308	Cananea	09969	9	9007	4
9309	Valle De San Lorenzo	09970	9	9007	4
9310	Lomas Quebradas	10000	9	9008	4
9311	La Malinche	10010	9	9008	4
9312	San Bartolo Ameyalco	10010	9	9008	4
9313	Cuauhtemoc	10020	9	9008	4
9314	El Maestro	10130	9	9008	4
9315	San Jeronimo Lidice	10200	9	9008	4
9316	San Bernabe Ocotepec	10300	9	9008	14
9317	El Tanque	10320	9	9008	4
9318	Las Cruces	10330	9	9008	4
9319	Los Padres	10340	9	9008	4
9320	Lomas De San Bernabe	10350	9	9008	4
9321	Huayatla	10360	9	9008	4
9322	Ampliacion Potrerillo	10368	9	9008	4
9323	Ampliacion Lomas De San Bernabe	10369	9	9008	4
9324	Tierra Unida	10369	9	9008	4
9325	Palmas	10370	9	9008	4
9326	Atacaxco	10378	9	9008	4
9327	Vista Hermosa	10379	9	9008	4
9328	Barros Sierra	10380	9	9008	4
9329	San Jeronimo Aculco	10400	9	9008	4
9330	Barrio San Francisco	10500	9	9008	4
9331	Barranca Seca	10580	9	9008	4
9332	El Rosal	10600	9	9008	4
9333	El Toro	10610	9	9008	4
9334	Potrerillo	10620	9	9008	4
9335	El Ocotal	10630	9	9008	3
9336	La Carbonera	10640	9	9008	4
9337	Pueblo Nuevo Alto	10640	9	9008	4
9338	Pueblo Nuevo Bajo	10640	9	9008	4
9339	El Ermitano	10660	9	9008	4
9340	Heroes De Padierna	10700	9	9008	4
9341	Santa Teresa	10710	9	9008	4
9342	La Cruz	10800	9	9008	4
9343	San Francisco	10810	9	9008	4
9344	La Guadalupe	10820	9	9008	4
9345	La Concepcion	10830	9	9008	4
9346	Las Calles	10840	9	9008	2
9347	Plazuela Del Pedregal	10840	9	9008	2
9348	San Nicolas Totolapan	10900	9	9008	14
9349	La Magdalena	10910	9	9008	14
9350	Las Huertas	10920	9	9008	4
9351	Tierra Colorada	10926	9	9008	3
9352	Lomas De Chapultepec I Seccion	11000	9	9016	4
9353	Lomas De Chapultepec Viii Seccion	11000	9	9016	4
9354	Lomas De Chapultepec Ii Seccion	11000	9	9016	4
9355	Lomas De Chapultepec Iii Seccion	11000	9	9016	4
9356	Lomas De Chapultepec Iv Seccion	11000	9	9016	4
9357	Lomas De Chapultepec V Seccion	11000	9	9016	4
9358	Lomas De Chapultepec Vi Seccion	11000	9	9016	4
9359	Lomas De Chapultepec Vii Seccion	11000	9	9016	4
9360	Molino Del Rey	11040	9	9016	4
9361	Bosque De Chapultepec Ii Seccion	11100	9	9016	8
9362	Bosque De Chapultepec Iii Seccion	11100	9	9016	8
9363	Lomas Hermosa	11200	9	9016	4
9364	Lomas De Sotelo	11200	9	9016	4
9365	San Lorenzo Tlaltenango	11210	9	9016	14
9366	Periodista	11220	9	9016	4
9367	Argentina Poniente	11230	9	9016	4
9368	Ignacio Manuel Altamirano	11240	9	9016	4
9369	10 De Abril	11250	9	9016	4
9370	Mexico Nuevo	11260	9	9016	4
9371	San Joaquin	11260	9	9016	4
9372	Argentina Antigua	11270	9	9016	4
9373	Torre Blanca	11280	9	9016	4
9374	Ampliacion Torre Blanca	11289	9	9016	4
9375	Huichapan	11290	9	9016	4
9376	San Diego Ocoyoacac	11290	9	9016	4
9377	Veronica Anzures	11300	9	9016	4
9378	Mariano Escobedo	11310	9	9016	4
9379	Anahuac I Seccion	11320	9	9016	4
9380	Anahuac Ii Seccion	11320	9	9016	4
9381	Un Hogar Para Nosotros	11330	9	9016	4
9382	Santo Tomas	11340	9	9016	4
9383	Plutarco Elias Calles	11350	9	9016	4
9384	Agricultura	11360	9	9016	4
9385	Tlaxpana	11370	9	9016	4
9386	Popotla	11400	9	9016	4
9387	Legaria	11410	9	9016	4
9388	Tacuba	11410	9	9016	14
9389	Nextitla	11420	9	9016	4
9390	Pensil Norte	11430	9	9016	4
9391	Ventura Perez De Alva	11430	9	9016	4
9392	Reforma Pensil	11440	9	9016	4
9393	San Juanico	11440	9	9016	4
9394	Ahuehuetes Anahuac	11450	9	9016	4
9395	Modelo Pensil	11450	9	9016	4
9396	Peralitos	11450	9	9016	4
9397	Dos Lagos	11460	9	9016	4
9398	Lago Norte	11460	9	9016	4
9399	Lago Sur	11460	9	9016	4
9400	Los Manzanos	11460	9	9016	4
9401	5 De Mayo	11470	9	9016	4
9402	Deportivo Pensil	11470	9	9016	4
9403	Francisco I Madero	11480	9	9016	4
9404	Popo	11480	9	9016	4
9405	Ampliacion Popo	11489	9	9016	4
9406	Cuauhtemoc Pensil	11490	9	9016	4
9407	Pensil Sur	11490	9	9016	4
9408	Irrigacion	11500	9	9016	4
9409	Polanco I Seccion	11510	9	9016	4
9410	Granada	11520	9	9016	4
9411	Ampliacion Granada	11529	9	9016	4
9412	Polanco Ii Seccion	11530	9	9016	4
9413	Polanco Iii Seccion	11540	9	9016	4
9414	Polanco Iv Seccion	11550	9	9016	4
9415	Polanco V Seccion	11560	9	9016	4
9416	Chapultepec Morales	11570	9	9016	4
9417	Bosque De Chapultepec I Seccion	11580	9	9016	8
9418	Anzures	11590	9	9016	4
9419	Residencial Militar	11600	9	9016	4
9420	Manuel Avila Camacho	11610	9	9016	4
9421	Campo Militar 1	11619	9	9016	8
9422	Reforma Social	11650	9	9016	4
9423	Bosque De Las Lomas	11700	9	9016	4
9424	Escandon I Seccion	11800	9	9016	4
9425	Escandon Ii Seccion	11800	9	9016	4
9426	16 De Septiembre	11810	9	9016	4
9427	America	11820	9	9016	4
9428	Daniel Garza	11830	9	9016	4
9429	Ampliacion Daniel Garza	11840	9	9016	4
9430	San Miguel Chapultepec I Seccion	11850	9	9016	4
9431	San Miguel Chapultepec Ii Seccion	11850	9	9016	4
9432	Observatorio	11860	9	9016	4
9433	Tacubaya	11870	9	9016	4
9434	Lomas De Bezares	11910	9	9016	4
9435	Real De Las Lomas	11920	9	9016	4
9436	Lomas De Reforma	11930	9	9016	4
9437	Lomas Altas	11950	9	9016	4
9438	La Concepcion	12000	9	9009	2
9439	La Luz	12000	9	9009	2
9440	Los Angeles	12000	9	9009	2
9441	San Mateo	12000	9	9009	2
9442	Santa Cruz	12000	9	9009	2
9443	Santa Martha	12000	9	9009	2
9444	Villa Milpa Alta Centro	12000	9	9009	4
9445	San Agustin	12070	9	9009	2
9446	San Agustin Ohtenco	12080	9	9009	14
9447	Cruztitla	12100	9	9009	2
9448	Tecaxtitla	12100	9	9009	2
9449	Tenantitla	12100	9	9009	2
9450	Xaltipac	12100	9	9009	2
9451	Xochitepec	12100	9	9009	2
9452	Emiliano Zapata	12110	9	9009	4
9453	La Conchita	12110	9	9009	4
9454	Nochtla	12200	9	9009	2
9455	Ocotitla	12200	9	9009	2
9456	Panchimalco	12200	9	9009	2
9457	Tula	12200	9	9009	2
9458	San Bartolome Xicomulco	12250	9	9009	14
9459	San Salvador Cuauhtenco	12300	9	9009	14
9460	Centro	12400	9	9009	2
9461	San Juan	12400	9	9009	2
9462	San Miguel	12400	9	9009	2
9463	Chalmita	12410	9	9009	2
9464	San Lorenzo Tlacoyucan	12500	9	9009	14
9465	San Jeronimo Miacatlan	12600	9	9009	14
9466	San Francisco Tecoxpa	12700	9	9009	14
9467	San Juan Tepenahuac	12800	9	9009	14
9468	La Lupita Teticpac	12910	9	9009	2
9469	San Marcos	12920	9	9009	2
9470	San Miguel	12930	9	9009	2
9471	San Jose	12940	9	9009	2
9472	La Lupita Xolco	12950	9	9009	2
9473	La Asuncion	13000	9	9011	2
9474	Santa Cecilia	13010	9	9011	4
9475	San Jose	13020	9	9011	4
9476	San Juan	13030	9	9011	2
9477	San Mateo	13040	9	9011	2
9478	La Habana	13050	9	9011	4
9479	La Guadalupe	13060	9	9011	2
9480	Santa Ana	13060	9	9011	2
9481	La Magdalena	13070	9	9011	2
9482	San Miguel	13070	9	9011	2
9483	Los Reyes	13080	9	9011	2
9484	Quiahuatla	13090	9	9011	4
9485	San Sebastian	13093	9	9011	4
9486	San Isidro	13094	9	9011	4
9487	San Andres	13099	9	9011	2
9488	La Guadalupe	13100	9	9011	2
9489	Ampliacion Santa Catarina	13120	9	9011	4
9490	Santiago	13120	9	9011	2
9491	La Concepcion	13150	9	9011	2
9492	San Miguel	13180	9	9011	2
9493	Miguel Hidalgo	13200	9	9011	4
9494	Los Olivos	13210	9	9011	4
9495	Las Arboledas	13219	9	9011	4
9496	Ampliacion Los Olivos	13219	9	9011	4
9497	La Nopalera	13220	9	9011	4
9498	Granjas Cabrera	13230	9	9011	4
9499	La Turba	13250	9	9011	4
9500	Del Mar	13270	9	9011	4
9501	La Draga	13273	9	9011	4
9502	Villa Centroamericana	13278	9	9011	4
9503	Agricola Metropolitana	13280	9	9011	4
9504	Santa Ana Centro	13300	9	9011	2
9505	Santiago Centro	13300	9	9011	2
9506	Santa Ana Poniente	13300	9	9011	2
9507	Santa Ana Norte	13300	9	9011	2
9508	Santiago Norte	13300	9	9011	2
9509	Zapotitla	13310	9	9011	4
9510	Ampliacion Zapotitla	13315	9	9011	4
9511	La Estacion	13319	9	9011	4
9512	La Conchita Zapotitlan	13360	9	9011	4
9513	Santa Ana Sur	13360	9	9011	2
9514	Santiago Sur	13360	9	9011	2
9515	San Francisco Tlaltenco	13400	9	9011	14
9516	Lopez Portillo	13410	9	9011	4
9517	Ampliacion Jose Lopez Portillo	13419	9	9011	4
9518	Selene	13420	9	9011	4
9519	Ampliacion Selene	13430	9	9011	4
9520	Zacatenco	13440	9	9011	4
9521	Guadalupe Tlaltenco	13450	9	9011	4
9522	Ojo De Agua	13450	9	9011	4
9523	El Triangulo	13460	9	9011	4
9524	San Agustin	13508	9	9011	2
9525	La Soledad	13508	9	9011	2
9526	La Concepcion	13509	9	9011	2
9527	La Lupita	13510	9	9011	4
9528	Francisco Villa	13520	9	9011	4
9529	Jaime Torres Bodet	13530	9	9011	4
9530	La Asuncion	13530	9	9011	4
9531	El Rosario	13540	9	9011	4
9532	Tierra Blanca	13540	9	9011	4
9533	Ampliacion La Conchita	13545	9	9011	4
9534	Pena Alta	13549	9	9011	4
9535	Jardines Del Llano	13550	9	9011	4
9536	Potrero Del Llano	13550	9	9011	4
9537	San Bartolome	13600	9	9011	2
9538	Los Reyes	13610	9	9011	2
9539	Santa Cruz	13625	9	9011	2
9540	San Agustin	13630	9	9011	2
9541	San Miguel	13640	9	9011	2
9542	San Nicolas Tetelco	13700	9	9011	14
9543	Tepantitlamilco	13700	9	9011	4
9544	Tlalpan Centro	14000	9	9012	4
9545	Tlalpan	14000	9	9012	4
9546	Parque Del Pedregal	14010	9	9012	4
9547	Villa Olimpica	14020	9	9012	4
9548	Isidro Fabela	14030	9	9012	4
9549	Ampliacion Isidro Fabela	14039	9	9012	4
9550	Cantera Puente De Piedra	14040	9	9012	4
9551	Pueblo Quieto	14040	9	9012	4
9552	Comuneros De Santa Ursula	14049	9	9012	4
9553	Toriello Guerra	14050	9	9012	4
9554	Pena Pobre	14060	9	9012	4
9555	Romulo Sanchez Mireles	14070	9	9012	4
9556	San Fernando	14070	9	9012	2
9557	San Pedro Apostol	14070	9	9012	4
9558	Belisario Dominguez Seccion Xvi	14080	9	9012	4
9559	Del Nino Jesus	14080	9	9012	2
9560	La Joya	14090	9	9012	4
9561	Pedregal De San Nicolas 1A Seccion	14100	9	9012	4
9562	Pedregal De San Nicolas 2A Seccion	14100	9	9012	4
9563	Pedregal De San Nicolas 3A Seccion	14100	9	9012	4
9564	Pedregal De San Nicolas 4A Seccion	14100	9	9012	4
9565	Pedregal De San Nicolas 5A Seccion	14100	9	9012	4
9566	Chichicaspatl	14108	9	9012	4
9567	Ampliacion Fuentes Del Pedregal	14110	9	9012	4
9568	Rincon Del Pedregal	14120	9	9012	4
9569	Fuentes Del Pedregal	14140	9	9012	4
9570	Lomas Del Pedregal Framboyanes	14150	9	9012	4
9571	Popular Santa Teresa	14160	9	9012	4
9572	Heroes De Padierna	14200	9	9012	4
9573	Jardines Del Ajusco	14200	9	9012	4
9574	Colinas Del Ajusco	14208	9	9012	4
9575	Torres De Padierna	14209	9	9012	4
9576	Jardines En La Montana	14210	9	9012	4
9577	Six Flags (Reino Aventura)	14219	9	9012	8
9578	Parque Nacional Bosque Del Pedregal	14219	9	9012	8
9579	Cuchilla De Padierna	14220	9	9012	4
9580	Lomas Del Pedregal	14220	9	9012	4
9581	Cultura Maya	14230	9	9012	4
9582	Los Encinos	14239	9	9012	4
9583	Lomas De Padierna	14240	9	9012	4
9584	Lomas Hidalgo	14240	9	9012	4
9585	Cruz Del Farol	14248	9	9012	4
9586	Miguel Hidalgo 2A Seccion	14250	9	9012	4
9587	Miguel Hidalgo 3A Seccion	14250	9	9012	4
9588	Miguel Hidalgo 4A Seccion	14250	9	9012	4
9589	Miguel Hidalgo	14250	9	9012	4
9590	El Capulin	14260	9	9012	2
9591	Miguel Hidalgo 1A Seccion	14260	9	9012	4
9592	Zacayucan Pena Pobre	14266	9	9012	4
9593	De Caramaguey	14267	9	9012	2
9594	La Lonja	14268	9	9012	2
9595	La Fama	14269	9	9012	2
9596	Primavera	14270	9	9012	4
9597	Verano	14270	9	9012	4
9598	Paraje 38	14275	9	9012	4
9599	Nueva Oriental Coapa	14300	9	9012	4
9600	Residencial Acoxpa	14300	9	9012	4
9601	Residencial Miramontes	14300	9	9012	4
9602	Ex Hacienda Coapa	14308	9	9012	4
9603	Belisario Dominguez	14310	9	9012	4
9604	Floresta Coyoacan	14310	9	9012	4
9605	Vergel Coapa	14320	9	9012	4
9606	Rinconada Coapa 2A Seccion	14325	9	9012	4
9607	Tenorios	14326	9	9012	4
9608	Granjas Coapa	14330	9	9012	4
9609	Rinconada Coapa 1A Seccion	14330	9	9012	4
9610	Vergel De Coyoacan	14340	9	9012	4
9611	Vergel Del Sur	14340	9	9012	4
9612	Prado Coapa 1A Seccion	14350	9	9012	4
9613	Prado Coapa 2A Seccion	14357	9	9012	4
9614	Prado Coapa 3A Seccion	14357	9	9012	4
9615	Magisterial	14360	9	9012	4
9616	Magisterial Coapa	14360	9	9012	4
9617	Residencial Chimali	14370	9	9012	4
9618	San Lorenzo Huipulco	14370	9	9012	14
9619	Villa Lazaro Cardenas	14370	9	9012	4
9620	Arboledas Del Sur	14376	9	9012	4
9621	Hacienda San Juan	14377	9	9012	4
9622	A.M.S.A	14380	9	9012	4
9623	San Bartolo El Chico	14380	9	9012	4
9624	Rancho Los Colorines	14386	9	9012	4
9625	Ex Hacienda San Juan De Dios	14387	9	9012	4
9626	Guadalupe	14388	9	9012	4
9627	Arenal De Guadalupe	14389	9	9012	4
9628	Rinconada Las Hadas	14390	9	9012	4
9629	Narciso Mendoza	14390	9	9012	4
9630	Residencial Villa Coapa	14390	9	9012	4
9631	Villa Coapa	14390	9	9012	4
9632	San Andres Totoltepec	14400	9	9012	14
9633	Divisadero	14406	9	9012	4
9634	Nuevo Renacimiento De Axalco	14408	9	9012	4
9635	Tecorral	14409	9	9012	4
9636	Bosques De Tepeximilpa	14410	9	9012	4
9637	Fuentes Brotantes	14410	9	9012	4
9638	Cumbres De Tepetongo	14420	9	9012	4
9639	Mesa De Los Hornos	14420	9	9012	4
9640	Santa Ursula Xitla	14420	9	9012	4
9641	Texcaltenco	14426	9	9012	4
9642	Tlaxcaltenco La Mesa	14426	9	9012	4
9643	San Juan Tepeximilpa	14427	9	9012	4
9644	Tepeximilpa La Paz	14427	9	9012	4
9645	Santisima Trinidad	14429	9	9012	4
9646	El Truenito	14430	9	9012	2
9647	Tlalcoligia	14430	9	9012	4
9648	Pedregal De Santa Ursula Xitla	14438	9	9012	4
9649	Pedregal De Las Aguilas	14439	9	9012	4
9650	Los Volcanes	14440	9	9012	4
9651	El Mirador 1A Seccion	14449	9	9012	4
9652	El Mirador 2A Seccion	14449	9	9012	4
9653	El Mirador 3A Seccion	14449	9	9012	4
9654	Atocpa	14456	9	9012	4
9655	Atocpa Sur	14456	9	9012	4
9656	Tlalpuente	14460	9	9012	4
9657	Plan De Ayala	14470	9	9012	4
9658	La Palma	14476	9	9012	4
9659	Viveros Coatectlan	14479	9	9012	4
9660	La Magdalena Petlacalco	14480	9	9012	14
9661	San Miguel Xicalco	14490	9	9012	14
9662	San Miguel Topilejo	14500	9	9012	14
9663	Valle Escondido	14600	9	9012	4
9664	Colinas Del Bosque	14608	9	9012	4
9665	Las Tortolas	14609	9	9012	4
9666	Arenal Tepepan	14610	9	9012	4
9667	Club De Golf Mexico	14620	9	9012	4
9668	San Buenaventura	14629	9	9012	4
9669	Chimalcoyoc	14630	9	9012	14
9670	Villa Tlalpan	14630	9	9012	4
9671	Ejidos De San Pedro Martir	14640	9	9012	4
9672	Tecoantitla Xolalpa	14643	9	9012	4
9673	Fuentes De Tepepan	14643	9	9012	4
9674	Valle De Tepepan	14646	9	9012	4
9675	Juventud Unida	14647	9	9012	4
9676	Movimiento Organizado De Tlalpan	14647	9	9012	4
9677	Rinconada El Mirador	14647	9	9012	4
9678	San Pedro Martir	14650	9	9012	14
9679	Heroico Colegio Militar	14653	9	9012	4
9680	Dolores Tlalli	14654	9	9012	4
9681	Valle Verde	14655	9	9012	4
9682	Tlalmille	14657	9	9012	4
9683	Mirador Del Valle	14658	9	9012	4
9684	Maria Esther Zuno De Echeverria	14659	9	9012	4
9685	San Miguel Ajusco	14700	9	9012	14
9686	Santo Tomas Ajusco	14710	9	9012	14
9687	Belvedere Ajusco	14720	9	9012	4
9688	Lomas De Cuilotepec	14730	9	9012	4
9689	El Zacaton	14734	9	9012	4
9690	Lomas De Cuilotepec Ii Seccion	14735	9	9012	4
9691	Lomas De Tepemecatl	14735	9	9012	3
9692	Vistas Del Pedregal	14737	9	9012	4
9693	Bosques Del Pedregal	14738	9	9012	4
9694	2 De Octubre	14739	9	9012	4
9695	Lomas De Padierna Sur	14740	9	9012	4
9696	Mirador I	14748	9	9012	4
9697	Mirador Ii	14748	9	9012	4
9698	Chimilli	14749	9	9012	4
9699	Heroes De 1910	14760	9	9012	4
9700	Parres El Guarda	14900	9	9012	14
9701	General Ignacio Zaragoza	15000	9	9017	4
9702	Valentin Gomez Farias	15010	9	9017	4
9703	Puebla	15020	9	9017	4
9704	Zona Centro	15100	9	9017	4
9705	Janitzio	15200	9	9017	4
9706	Valle Gomez	15210	9	9017	4
9707	Nicolas Bravo	15220	9	9017	4
9708	Popular Rastro	15220	9	9017	4
9709	Emilio Carranza	15230	9	9017	4
9710	Michoacana	15240	9	9017	4
9711	Ampliacion Michoacana	15250	9	9017	4
9712	Ampliacion 20 De Noviembre	15260	9	9017	4
9713	Morelos	15270	9	9017	4
9714	Penitenciaria	15280	9	9017	4
9715	10 De Mayo	15290	9	9017	4
9716	20 De Noviembre	15300	9	9017	4
9717	5O Tramo 20 De Noviembre	15309	9	9017	4
9718	Felipe Angeles	15310	9	9017	4
9719	Azteca	15320	9	9017	4
9720	Tres Mosqueteros	15330	9	9017	4
9721	Ampliacion Venustiano Carranza	15339	9	9017	4
9722	Venustiano Carranza	15340	9	9017	4
9723	Ampliacion Penitenciaria	15350	9	9017	4
9724	Progresista	15370	9	9017	4
9725	Escuela De Tiro	15380	9	9017	4
9726	7 De Julio	15390	9	9017	4
9727	Romero Rubio	15400	9	9017	4
9728	Simon Bolivar	15410	9	9017	4
9729	Ampliacion Simon Bolivar	15420	9	9017	4
9730	Aquiles Serdan	15430	9	9017	4
9731	1¬∞ De Mayo	15440	9	9017	4
9732	Damian Carmona	15450	9	9017	4
9733	Revolucion	15460	9	9017	4
9734	Miguel Hidalgo	15470	9	9017	4
9735	Moctezuma 1A Seccion	15500	9	9017	4
9736	Pensador Mexicano	15510	9	9017	4
9737	Penon De Los Banos	15520	9	9017	4
9738	Moctezuma 2A Seccion	15530	9	9017	4
9739	Santa Cruz Aviacion	15540	9	9017	4
9740	Arenal 1A Seccion	15600	9	9017	4
9741	Cuchilla Pantitlan	15610	9	9017	4
9742	Mexico (Licenciado Benito Juarez)	15620	9	9017	1
9743	Caracol	15630	9	9017	4
9744	Arenal 4A Seccion	15640	9	9017	4
9745	Arenal Puerto Aereo	15640	9	9017	4
9746	Ampliacion Caracol	15650	9	9017	4
9747	Arenal 3A Seccion	15660	9	9017	4
9748	Adolfo Lopez Mateos	15670	9	9017	4
9749	Arenal 2A Seccion	15680	9	9017	4
9750	Federal	15700	9	9017	4
9751	Industrial Puerto Aereo	15710	9	9017	4
9752	4 Arboles	15730	9	9017	4
9753	Aviacion Civil	15740	9	9017	4
9754	Ampliacion Aviacion Civil	15750	9	9017	4
9755	Jamaica	15800	9	9017	4
9756	Merced Balbuena	15810	9	9017	4
9757	Lorenzo Boturini	15820	9	9017	4
9758	Artes Graficas	15830	9	9017	4
9759	Sevilla	15840	9	9017	4
9760	Magdalena Mixiuhca	15850	9	9017	4
9761	La Magdalena Mixiuhca	15860	9	9017	14
9762	Aaron Saenz	15870	9	9017	4
9763	Jardin Balbuena	15900	9	9017	4
9764	Del Parque	15960	9	9017	4
9765	Aeronautica Militar	15970	9	9017	4
9766	24 De Abril	15980	9	9017	4
9767	Alvaro Obregon	15990	9	9017	4
9768	La Concepcion Tlacoapa	16000	9	9013	2
9769	San Antonio	16000	9	9013	2
9770	San Juan	16000	9	9013	2
9771	Bosque Residencial Del Sur	16010	9	9013	4
9772	Las Peritas	16010	9	9013	4
9773	Paseos Del Sur	16010	9	9013	4
9774	San Bartolo El Chico	16010	9	9013	4
9775	San Juan Tepepan	16020	9	9013	4
9776	Santa Maria Tepepan	16020	9	9013	14
9777	Ampliacion Tepepan	16029	9	9013	4
9778	Huichapan	16030	9	9013	4
9779	La Noria	16030	9	9013	4
9780	Potrero De San Bernardino	16030	9	9013	4
9781	Ampliacion La Noria	16030	9	9013	4
9782	18	16034	9	9013	2
9783	San Lorenzo La Cebada	16035	9	9013	4
9784	Rinconada Coapa	16035	9	9013	4
9785	Mercado De Flores Plantas Y Hortalizas	16036	9	9013	8
9786	Ampliacion San Marcos Norte	16038	9	9013	4
9787	La Asuncion	16040	9	9013	2
9788	San Lorenzo	16040	9	9013	2
9789	Jardines Del Sur	16050	9	9013	4
9790	San Marcos	16050	9	9013	2
9791	Tierra Nueva	16050	9	9013	4
9792	Pueblo Santiago Tepalcatlalpan, U.H. Rinconada Del Sur	16059	9	9013	4
9793	El Mirador	16060	9	9013	4
9794	Belen	16070	9	9013	2
9795	El Rosario	16070	9	9013	2
9796	La Guadalupita	16070	9	9013	2
9797	Santa Crucita	16070	9	9013	2
9798	La Santisima	16080	9	9013	2
9799	San Cristobal	16080	9	9013	2
9800	San Diego	16080	9	9013	2
9801	San Esteban	16080	9	9013	2
9802	Caltongo	16083	9	9013	2
9803	San Pedro	16090	9	9013	2
9804	Tablas De San Lorenzo	16090	9	9013	4
9805	Xaltocan	16090	9	9013	2
9806	Santa Cruz Xochitepec	16100	9	9013	14
9807	Santiago Tepalcatlalpan	16200	9	9013	14
9808	Pueblo Santiago Tepalcatlalpan U.H. Res. Santiago	16210	9	9013	4
9809	La Concha	16210	9	9013	4
9810	Tlaxopan	16240	9	9013	4
9811	San Lucas Xochimanca	16300	9	9013	14
9812	La Canada	16310	9	9013	4
9813	San Lucas Oriente	16320	9	9013	4
9814	Texmic	16340	9	9013	4
9815	San Lorenzo Atemoaya	16400	9	9013	14
9816	Lomas De Tonalco	16410	9	9013	4
9817	San Jeronimo	16420	9	9013	4
9818	El Jazmin	16428	9	9013	4
9819	Rancho Tejomulco	16429	9	9013	4
9820	Xochipilli	16430	9	9013	4
9821	Ano De Juarez	16440	9	9013	4
9822	Pocitos	16443	9	9013	2
9823	Santa Maria Nativitas	16450	9	9013	14
9824	Lomas De Nativitas	16457	9	9013	4
9825	Ampliacion Nativitas	16459	9	9013	4
9826	Santa Cruz Acalpixca	16500	9	9013	14
9827	Apatlaco	16513	9	9013	2
9828	Del Puente	16513	9	9013	2
9829	La Gallera	16514	9	9013	2
9830	Tetitla	16514	9	9013	2
9831	Calpulco	16514	9	9013	2
9832	La Planta	16520	9	9013	2
9833	Las Cruces	16530	9	9013	2
9834	Las Flores	16530	9	9013	2
9835	Ahualapa	16533	9	9013	2
9836	Valle De Santa Maria	16550	9	9013	4
9837	San Gregorio Atlapulco	16600	9	9013	14
9838	San Andres	16604	9	9013	2
9839	Los Reyes	16605	9	9013	2
9840	3 De Mayo	16606	9	9013	2
9841	San Antonio	16607	9	9013	2
9842	La Candelaria	16609	9	9013	2
9843	San Luis Tlaxialtemalco	16610	9	9013	14
9844	Ninos Heroes	16614	9	9013	2
9845	La Asuncion	16615	9	9013	2
9846	Santa Cecilia	16616	9	9013	2
9847	San Sebastian	16617	9	9013	2
9848	San Jose	16620	9	9013	2
9849	La Guadalupana	16629	9	9013	2
9850	San Juan	16629	9	9013	2
9851	San Juan Moyotepec	16630	9	9013	2
9852	San Juan Minas	16640	9	9013	2
9853	Quirino Mendoza	16710	9	9013	4
9854	Del Carmen	16720	9	9013	4
9855	San Isidro	16739	9	9013	4
9856	Guadalupita	16740	9	9013	4
9857	Las Animas	16749	9	9013	4
9858	Calyequita	16750	9	9013	2
9859	San Felipe	16770	9	9013	4
9860	Santiaguito	16776	9	9013	4
9861	El Mirador	16776	9	9013	4
9862	Cerrillos Primera Seccion	16780	9	9013	4
9863	El Sacrificio	16780	9	9013	4
9864	Cristo Rey	16780	9	9013	4
9865	Cerrillos Segunda Seccion	16780	9	9013	4
9866	Cerrillos Tercera Seccion	16780	9	9013	4
9867	Nativitas	16797	9	9013	4
9868	Las Mesitas	16799	9	9013	4
9869	San Mateo Xalpa	16800	9	9013	14
9870	San Andres Ahuayucan	16810	9	9013	14
9871	Santa Ines	16810	9	9013	4
9872	Rosario Tlali	16810	9	9013	4
9873	El Calvario	16813	9	9013	2
9874	Santa Cruz Chavarrieta	16840	9	9013	4
9875	Chapultepec	16850	9	9013	2
9876	Santa Cruz De Guadalupe	16860	9	9013	4
9877	Santa Cecilia Tepetlapa	16880	9	9013	14
9878	San Francisco Tlalnepantla	16900	9	9013	14
\.


--
-- Data for Name: bitacora_paseo; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.bitacora_paseo (id_paseo, ruta_recorrida, kilometros, hora_inicio_paseo, hora_fin_paseo, observaciones_paseo, orden_servicioid_orden) FROM stdin;
1	PARQUE MEXICO	2.00	2026-01-06 13:00:00	2026-01-06 14:00:00	CONVIVIO CON OTROS PERROS EN EL PARQUE	7
2	PARQUE MEXICO	2.00	2026-01-06 17:00:00	2026-01-06 18:00:00	SE PORTO AGRESIVO CON UN PERRO	8
3	PARQUE MEXICO	1.00	2026-01-08 14:00:00	2026-01-08 14:30:00	SE CANSA RAPIDO	32
\.


--
-- Data for Name: clasificacion_alergenos; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.clasificacion_alergenos (id_clasificacion_alergia, nombre_clasificacion_alergia) FROM stdin;
1	Alergia a pulgas
2	Alergia alimentaria
3	Alergia Ambiental
4	Alergia a  medicamentos
5	Alergia a picadura de insectos
6	Alergia a productos quimicos
7	Alergia al polen estacional
8	Alergia a materiales sintéticos
9	Alergia por hongos en alimentos
10	Alergia por mordedura de otros parasitos
11	Alergia por contacto ocular
12	Alergia por perfumes o desodorantes
13	Alergia por sustratos
14	Fotosensibilidad
\.


--
-- Data for Name: color_combinacion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.color_combinacion (id_color_combinacion, nombre_color_combinacion) FROM stdin;
1	Amarillo
2	Azul
3	Blanco
4	Cafe
5	Carbonado
6	Chocolate
7	Color unico (sin combinacion)
8	Dorado
9	Golondrino
10	Negro
11	Otro color
12	Paja
13	Plata
14	Rojo
15	Sal y Pimienta
16	Sepia
17	Tabby
18	Verde
\.


--
-- Data for Name: color_ojos; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.color_ojos (id_color_ojos, nombre_color_ojos) FROM stdin;
2	Azul
3	Bicolor
4	Cafe
5	Gris
6	Miel
7	Negro
8	Verde
1	Amarillo
\.


--
-- Data for Name: color_principal; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.color_principal (id_color_principal, nombre_color_principal) FROM stdin;
2	Azul
3	Blanco
4	Cafe
5	Carbonado
6	Chocolate
7	Color unico (sin combinacion)
8	Dorado
9	Golondrino
10	Negro
11	Otro color
12	Paja
13	Plata
14	Rojo
15	Sal y Pimienta
16	Sepia
17	Tabby
18	Verde
1	Amarillo
\.


--
-- Data for Name: compuesto; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.compuesto (id_compuesto, compuesto_activo) FROM stdin;
1	ACEITE DE CRITONELA
2	ONDANSETRÓN
3	CICLOSPORINA
4	TOLTRAZURIL
5	PIMOBENDAN
6	METOCARBAMOL
7	CIPROFLOXACINA
8	ESTREPTOMICINA
9	CLOTRIMAZOL
10	DEXAMETASONA
11	MARBOFLOXACINA
12	ENROFLOXACINA
13	BROMHEXINA HCL
14	COMPLEJO B
15	PROGESTERONA
16	TILOSINA
17	FLORFENICOL
18	PENICILINA
19	ISOTRETINOÍNA
20	ALBENDAZOL
21	PRAZIQUANTEL
22	VITAMINA B12
23	VITAMINA B15
24	CLORHEXIDINA
25	MICONAZOL
26	MICROSILVER BG
27	OMEGA 3
28	ÁCIDO FÓLICO
29	ZINC
30	FLUNIXIN MEGLUMINA
31	TRAMADOL CLORHIDRATO
32	METOCLOPRAMIDA
33	FLUOXETINA
34	CANITENOL-B
35	SULFATO DE ATROPINA
36	ENALAPRIL
37	SILDENAFIL
38	ETAMSILATO
39	MARBOFLOXACINO
40	GONADOTROPINA CORIONICA
41	SULFAMETOXAZOL
42	DIFENHIDRAMINA HIDROCLORHÍDRICA
43	FUROSEMIDA
44	DICLOFENACO SÓDICO
45	MEBENDAZOL
46	DERMATOPIC
47	FENBENDAZOL
48	CLORHIDRATO DE CLINDAMICINA
49	ITRACONAZOL
50	TACROLIMUS MONOHIDRATO
51	PREDNISOLONA
52	NIMESULIDA
53	PERÓXIDO DE BENZOÍLO
54	KETOCONAZOL
55	LIDOCAINA
56	NITRATO DE MICONAZOL
57	GLUCONATO DE CLORHEXIDINA
58	CITRONELA
59	LIMONENO
60	AMOXICILINA
61	BENCILPENICILINA BENZATINA
62	FEBUXOSTAT
63	DOXICICLINA
64	AMOXICILINA BASE
65	DIPIRONA SÓDICA
66	RANITIDINA
67	GLUCOSAMINA SULFATO
68	DIGLUCONATO DE CLORHEXIDINA
69	CAOLÍN
70	MELOXICAN
71	MULTIVITAMINICO
72	ACETÓNIDO DE FLUOCINOLONA
73	HEXACLORURO DE ALUMINIO
74	PENTOBARBITAL SÓDICO
75	SORBITOL
76	NEOMICINA
77	NISTATINA
78	TRIAMCINOLONA
79	ÁCIDO CLAVULÁNICO
80	BROMURO DE PRIFINIO
81	CLOROXILENOL
82	ÁCIDO SALICÍLICO
83	TIOSULFATO DE SODIO
84	TERBINAFINA CLORHIDRATO
85	GLUCONATO DE CALCIO
86	FÓSFORO
87	MAGNESIO
88	VITAMINA B
89	OXITOCINA
90	CEFOVECINA
91	TRIMETOPRIM
92	IVERMECTINA
93	NORFLOXACINA
94	PAMOATO DE PIRANTEL
95	SALICILATO
96	SULFAQUINOXALINA
97	PARAHIDROXIBENZOATO DE METILO
98	AZUFRE PRECIPITADO
99	PARACETAMOL
100	ALCANFOR
101	MENTOL
102	EUCALIPTOL
103	SULFATO DE MEFENTERMINA
104	ISOFLURANO
105	ÁCIDO HIPOCLOROSO
106	ALBENDAZOL, PRAZIQUANTEL
107	ALCANFOR, MENTOL, EUCALIPTOL
108	AMOXICILINA
109	AMOXICILINA, ÁCIDO CLAVULÁNICO
110	ÁCIDO HIPOCLOROSO
111	BENCILPENICILINA BENZATINA
112	CICLOSPORINA, DERMATOPIC
113	CITRONELA, LIMONENO
114	CLORHEXIDINA, MICONAZOL, MICROSILVER BG
115	CLOROXILENOL, ÁCIDO SALICÍLICO, TIOSULFATO DE SODIO
116	COMPLEJO B
117	DIPIRONA SÓDICA, ENROFLOXACINA
118	DIPIRONA SÓDICA, PARACETAMOL
119	ENALAPRIL, SILDENAFIL
120	ENROFLOXACINA
121	ENROFLOXACINA MICRONIZADA
122	ENROFLOXACINA Y BROMHEXINA HCL
123	ESTREPTOMICINA
124	ESTREPTOMICINA, CLOTRIMAZOL Y DEXAMETASONA
125	FENBENDAZOL
126	GLUCONATO DE CALCIO, FÓSFORO, MAGNESIO
127	ISOFLURANO
128	KETOCONAZOL, LIDOCAINA
129	MEBENDAZOL
130	MELOXICAM
131	NEOMICINA, NISTATINA, TRIAMCINOLONA
132	NITRATO DE MICONAZOL, GLUCONATO DE CLORHEXIDINA
133	OMEGA 3, ACIDO FÓLICO, ZINC
134	OXITOCINA
135	SULFATO DE MEFENTERMINA
136	SULFAMETOXAZOL, TRIMETOPRIM
137	SULFAQUINOXALINA
138	TERBINAFINA CLORHIDRATO
139	TILOSINA, FLORFENICOL
140	TOLTRAZURIL
141	VITAMINA B12 Y B15
9999999	DESCONOCIDO
\.


--
-- Data for Name: condicionespecial; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.condicionespecial (id_condicioncond, nombrecond) FROM stdin;
1	Antecedente de Enfermedad
2	Gestante
3	Ingreso a refugio
\.


--
-- Data for Name: contacto_emergencia; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.contacto_emergencia (id_contemer, nombre_contemer, apellido_contemer, telefono_contemer, parentesco_contemer, duenoid_dueno) FROM stdin;
1	Fernando	Rojas	5514026140	Amigo(a)	1
2	Luisa	Pineda	5519314170	Hermano(a)	2
3	Javier	Castillo	5549208312	Hermano(a)	3
4	Mariana	Vargas	5534483478	Amigo(a)	4
5	Paola	Reyes	5550400088	Padre	5
6	Oscar	Pena	5537167868	Hermano(a)	6
7	Andrea	Luna	5553265020	Madre	7
8	Monica	Suarez	5520168493	Amigo(a)	8
9	Isabel	Ramirez	5572247045	Hermano(a)	9
10	Javier	Rojas	5530435205	Esposo(a)	10
11	Luisa	Pena	5548338014	Tio(a)	11
12	Luisa	Diaz	5569060443	Madre	12
13	Ricardo	Diaz	5596572492	Padre	13
14	Oscar	Suarez	5582889093	Padre	14
15	Ana	Ramirez	5525167800	Amigo(a)	15
16	Javier	Silva	5574071881	Amigo(a)	16
17	Oscar	Ruiz	5574143337	Esposo(a)	17
18	Daniel	Ruiz	5574093192	Hermano(a)	18
19	Monica	Salas	5599207074	Amigo(a)	19
20	Sofia	Mendoza	5574847771	Hijo(a)	20
22	Jennifer	Zeron	5548132200	Madre	22
21	Paola	Alfaro	5566861370	Hermano(a)	21
\.


--
-- Data for Name: contenido_paquete; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.contenido_paquete (id_contenido_paquete, cantidad, paquetesid_paquete, serviciosid_servicio, es_servicio_diario) FROM stdin;
1	1	1	1	f
2	1	1	4	t
3	2	1	29	t
4	2	1	22	t
5	1	1	8	f
6	1	1	7	f
7	1	1	11	f
8	1	2	1	f
9	1	2	4	t
10	2	2	30	t
11	2	2	23	t
12	1	2	8	f
13	1	2	7	f
14	1	2	11	f
15	1	2	10	t
16	1	2	24	t
17	1	3	4	t
18	2	3	31	t
19	2	3	21	t
20	1	3	1	f
21	1	3	7	f
22	1	3	8	f
23	1	3	9	f
24	1	3	11	f
25	1	3	10	f
26	1	3	24	t
27	1	3	25	t
28	1	3	32	f
29	1	4	4	t
30	2	4	29	t
31	1	4	15	f
32	1	4	10	t
33	1	4	1	f
34	1	5	4	t
35	2	5	30	t
36	1	5	15	f
37	1	5	10	t
38	1	5	1	f
39	1	5	27	t
40	1	5	24	t
41	1	6	4	t
42	2	6	31	t
43	1	6	15	f
44	1	6	10	t
45	1	6	1	f
46	1	6	27	t
47	1	6	24	t
48	1	6	25	t
49	1	6	32	f
50	1	7	29	t
51	1	7	4	t
52	1	7	1	f
53	1	8	30	t
54	1	8	13	f
55	1	8	15	t
56	1	8	4	t
57	1	8	1	f
58	1	9	31	t
59	1	9	14	f
60	1	9	3	f
61	1	9	27	t
62	1	9	26	t
63	1	9	4	t
64	1	9	15	t
65	1	9	13	f
66	1	9	32	f
67	1	9	1	f
68	2	10	29	t
69	1	10	4	t
70	1	10	1	f
71	2	11	31	t
72	1	11	17	f
73	1	11	18	f
74	1	11	16	t
75	1	11	32	f
76	1	11	1	f
\.


--
-- Data for Name: datos_facturacion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.datos_facturacion (id_datos_facturacion, rfc_fact, razon_social_fact, codigo_postal, regimen_fiscalclave_sat_regimen, duenoid_dueno, predeterminado_fact) FROM stdin;
1	NAJH830213H42	Hector Navarro Jimenez	46374	612	1	t
2	RUXR7606161K0	Ricardo Ruiz	62396	616	2	t
3	SUXJ740326M99	Javier Suarez	19586	606	3	t
4	ORXI8208132B1	Isabel Ortiz	99400	601	4	t
5	VAXS040805J53	Sofia Vargas	40484	612	5	t
6	SARH680622P77	Hector Salas Rivera	19221	605	6	t
7	CARC960731Q20	Carolina Chavez Ruiz	70383	605	7	t
8	CAOR700912L12	Ricardo Castillo Ortega	17249	601	8	t
9	RICL750602T45	Luisa Rivera Castillo	74611	601	9	t
10	ROXJ7008249C9	Jose Rojas	36898	606	10	t
11	RIXI820513Z81	Isabel Rivera	89966	603	11	t
12	REXJ821206K33	Jose Reyes	88135	603	12	t
13	SAXC820522V19	Carlos Salas	53154	603	13	t
14	GUXA861215W22	Andrea Guerrero	67990	603	14	t
15	ORXP990906D11	Paola Ortega	50461	606	15	t
16	MEXA730418R55	Ana Mendoza	13969	616	16	t
17	TOXD8204128N8	Diego Torres	43687	603	17	t
18	OEDM8909287J7	Mariana Ortega Delgado	48981	601	18	t
19	RECM031223P31	Monica Reyes Castro	42905	606	19	t
20	RECM0009055L5	Monica Reyes Castillo	51883	606	20	t
\.


--
-- Data for Name: detalle_estancia; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.detalle_estancia (id_estancia, fecha_hora_entrada_real, fecha_hora_salida_real, reservacionid_reservacion, mascotaid_mascotamasc, habitacionid_habitacion) FROM stdin;
1	\N	\N	1	1	11
2	\N	\N	2	6	1
3	\N	\N	3	12	6
4	\N	\N	4	13	6
6	\N	\N	10	21	6
5	2025-06-10 11:00:00	2026-01-07 22:05:54.796703	5	1	11
7	2026-01-10 19:06:58.529196	\N	11	21	6
\.


--
-- Data for Name: direccion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.direccion (id_direccion, calle_direccion, num_ext_direccion, num_int_direccion, referencias_direccion, asentamientoid_asentamiento, principal_direccion, alias_direccion, duenoid_dueno) FROM stdin;
1	Arboleda	88	\N	\N	8880	t	Casa	1
2	El Rocío	461	25	\N	8881	t	Trabajo	2
3	Fuente de los ángeles	93	\N	\N	8882	t	Departamento	3
4	Hidalgo	840	\N	\N	8883	t	Casa	4
5	Progreso	510	32	\N	8884	t	Trabajo	5
6	Los Cipreses	504	26	\N	8885	t	Trabajo	6
7	San Jerónimo	386	\N	Frente a la iglesia	8886	t	Departamento	7
8	Independencia	963	46	\N	8887	t	Departamento	8
9	Los álamos	67	\N	Esquina con calle principal	8888	t	Departamento	9
10	Sanacoche	282	18	\N	8889	t	Departamento	10
11	Palo Amarillo	995	\N	\N	8890	t	Trabajo	11
12	Sedue	980	\N	\N	8891	t	Oficina	12
13	Zopilocalco	209	4	A una cuadra del boulevard	8892	t	Trabajo	13
14	Loma Alta	51	36	\N	8893	t	Oficina	14
15	Los Metates	289	\N	Detrás de la escuela prim	8894	t	Oficina	15
16	Camino a la Hacienda	495	\N	\N	8895	t	Trabajo	16
17	El Nogal	213	\N	Entre calle 71 y 129	8896	t	Oficina	17
18	Camino Viejo	461	\N	\N	8897	t	Trabajo	18
19	Nativitas	351	\N	\N	8898	t	Departamento	19
20	Padre Carvajal	3	29	Iglesia de San Judas	9132	t	Casa	20
22	Francisco Villa	23	\N	Tienda a 3 casas	4900	t	Casa	22
21	And. Padre Carvajal	3	\N	Frente a la secundaria 264	9132	t	Casa	21
\.


--
-- Data for Name: dueno; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.dueno (id_dueno, nombre_dueno, apellido1_dueno, apellido2_dueno, fechanac_dueno, correo_dueno, url_foto_dueno, permite_fotos_pub_dueno, usuario_sistemaid_usuario_sistema, sexoid_sexo) FROM stdin;
1	Hector	Navarro	Jimenez	1983-02-13	hector.navarro@example.com	https://sitio.com/foto1.jpg	t	32	1
2	Ricardo	Ruiz	\N	1976-06-16	ricardo.ruiz@example.com	\N	t	33	1
3	Javier	Suarez	\N	1974-03-26	javier.suarez@example.com	https://sitio.com/foto3.jpg	f	34	1
4	Isabel	Ortiz	\N	1982-08-13	isabel.ortiz@example.com	\N	t	35	2
5	Sofia	Vargas	\N	2004-08-05	sofia.vargas@example.com	\N	t	36	2
6	Hector	Salas	Rivera	1968-06-22	hector.salas@example.com	https://sitio.com/foto6.jpg	t	37	1
7	Carolina	Chavez	Ruiz	1996-07-31	carolina.chavez@example.com	https://sitio.com/foto7.jpg	t	38	2
8	Ricardo	Castillo	Ortega	1970-09-12	ricardo.castillo@example.com	\N	t	39	1
9	Luisa	Rivera	Castillo	1975-06-02	luisa.rivera@example.com	\N	t	40	2
10	Jose	Rojas	\N	1970-08-24	jose.rojas@example.com	https://sitio.com/foto10.jpg	f	41	1
11	Isabel	Rivera	\N	1982-05-13	isabel.rivera@example.com	\N	t	42	2
12	Jose	Reyes	\N	1982-12-06	jose.reyes@example.com	\N	f	43	1
13	Carlos	Salas	\N	1982-05-22	carlos.salas@example.com	\N	t	44	1
14	Andrea	Guerrero	\N	1986-12-15	andrea.guerrero@example.com	https://sitio.com/foto14.jpg	t	45	2
15	Paola	Ortega	\N	1999-09-06	paola.ortega@example.com	\N	f	46	2
16	Ana	Mendoza	\N	1973-04-18	ana.mendoza@example.com	https://sitio.com/foto16.jpg	t	47	2
17	Diego	Torres	\N	1982-04-12	diego.torres@example.com	https://sitio.com/foto17.jpg	f	48	1
18	Mariana	Ortega	Delgado	1989-09-28	mariana.ortega@example.com	\N	f	49	2
19	Monica	Reyes	Castro	2003-12-23	monica.reyes@example.com	\N	f	50	2
20	Monica	Reyes	Castillo	2000-09-05	monica.reyes2@example.com	\N	f	51	2
22	Ingrid Yanik	Salceda	Zeron	2005-04-12	ingrid@prueba.com	static/uploads/ingrid@prueba.com_WhatsApp_Image_2026-01-07_at_10.34.15.jpeg	t	53	2
21	Daniel Alejandro	Alfaro	\N	1995-03-06	alejandro@prueba.com	static/uploads/alejandroprueba.com_85A020A0-3684-439D-BEA1-E462DEAB4C3A.JPG	t	52	1
\.


--
-- Data for Name: empleado; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.empleado (id_empleado, nombre_empleado, rol_empleadoid_rol, sucursalid_sucursal, usuario_sistemaid_usuario_sistema, hora_entrada, hora_salida) FROM stdin;
1	Administrador General del Sistema	1	1	1	09:00:00	18:00:00
3	Dra. Ana López	2	1	5	09:00:00	18:00:00
4	Laura Torres	4	1	8	09:00:00	18:00:00
5	Miguel Ruiz	4	1	9	09:00:00	18:00:00
6	José Hernández	5	1	10	09:00:00	18:00:00
7	Ana González	5	1	11	09:00:00	18:00:00
8	Ivan Hernández	6	1	12	09:00:00	18:00:00
9	Luis Salgado	6	1	13	09:00:00	18:00:00
10	Julio Salgado	1	2	14	09:00:00	18:00:00
11	Rodolfo Rosales	3	2	15	09:00:00	18:00:00
12	Dr. Isaac Hidalgo	2	2	16	09:00:00	18:00:00
13	Guadalupe Ibarra	4	2	17	09:00:00	18:00:00
14	Juan Roa	4	2	18	09:00:00	18:00:00
15	Karen Hernandez	5	2	19	09:00:00	18:00:00
16	Paola Delgado	5	2	20	09:00:00	18:00:00
17	Jose Rodriguez	6	2	21	09:00:00	18:00:00
18	Diego Quiros	6	2	22	09:00:00	18:00:00
19	Maricarmen Gonzalez	1	3	23	09:00:00	18:00:00
20	Elizabeth Rosales	3	3	24	09:00:00	18:00:00
21	Dr. Pedro Brito	2	3	25	09:00:00	18:00:00
22	Julian Brito	4	3	26	09:00:00	18:00:00
23	Sarai Salgado	4	3	27	09:00:00	18:00:00
24	Jaime Godinez	5	3	28	09:00:00	18:00:00
25	Concepcion Benito	5	3	29	09:00:00	18:00:00
26	Marisa Nava	6	3	30	09:00:00	18:00:00
27	Juan Cuesta	6	3	31	09:00:00	18:00:00
28	Minerva Perez	4	1	54	09:00:00	18:00:00
2	Carlos Mendoza Martinez	3	1	4	09:00:00	18:00:00
\.


--
-- Data for Name: enfermedad; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.enfermedad (id_enfermedadenf, nombreenf, descripcion_enf, transmision_enf, tratamiento_enf, patogeno_enf, tipo_patogenoid_patogeno) FROM stdin;
1	Anthrax	Infección bacteriana aguda, a menudo fatal, con fiebre, edema e intoxicación sanguínea.	Inoculación de esporas en suelo/tejidos contaminados	Antibióticos (ej. Penicilina, Doxiciclina)	Bacillus anthracis	1
2	Brucelosis	Enfermedad bacteriana que causa abortos, infertilidad y orquitis (inflamación testicular) en ganado y otros mamíferos.	Contacto directo con fluidos reproductivos o secreciones	Antibióticos combinados (ej. Sulfametoxazol/Trimetoprim)	Brucella spp.	1
3	Campylobacter enteritis	Diarrea, a menudo con sangre y moco, inflamación intestinal y dolor abdominal.	Fecal-oral por agua/alimentos contaminados (carne cruda)	Antibióticos (ej. Enrofloxacina)	Campylobacter spp. (ej. C. jejuni)	1
4	Bartonella	Infecciones bacterianas que pueden causar endocarditis, miocarditis, artritis, hepatitis y fiebre (especialmente en perros y gatos).	Vector (pulgas/garrapatas) o arañazos/mordeduras contaminados	Antibióticos (ej. Doxiciclina)	Bartonella spp. (ej. B. henselae)	1
5	Leptospirosis	Enfermedad bacteriana que afecta riñones e hígado, causando insuficiencia renal, ictericia y fiebre.	Contacto con agua/suelo contaminado con orina	Antibióticos (ej. Penicilina, Doxiciclina)	Leptospira spp.	1
6	Pasteurellosis	Diversas infecciones bacterianas que causan neumonía, septicemia, rinitis (resfriado) y celulitis (ej. 'fiebre de embarque' o 'cólera aviar').	Contacto directo con secreciones respiratorias o mordeduras	Antibióticos (ej. Penicilina, Tilosina)	Pasteurella multocida	1
7	Peste	Enfermedad bacteriana grave (zoonética), causa fiebre, inflamación de ganglios linfáticos (bubones) y septicemia.	Vector (pulgas de roedores) o contacto con animales enfermos	Antibióticos urgentes (ej. Espiramicina)	Yersinia pestis	1
8	Psittacosis and ornithosis	Infección bacteriana (Chlamydia) que causa síntomas respiratorios, conjuntivitis y debilidad, especialmente en aves.	Inhalación de heces secas o secreciones de aves infectadas	Antibióticos (ej. Doxiciclina)	Chlamydia psittaci	1
9	Salmonellosis	Infección bacteriana que provoca diarrea aguda (a veces sanguinolenta), fiebre, septicemia y abortos.	Fecal-oral por ingesta de alimento/ambiente contaminado	Fluidoterapia, electrolitos y vitaminas	Salmonella spp.	1
10	Tularemia	Fiebre, letargo, úlceras y abscesos en órganos internos; a menudo fatal en conejos y liebres.	Vector (garrapatas/moscas), ingesta de carne cruda o contacto con carcasas	Antibióticos (ej. Estreptomicina, Oxitetraciclina)	Francisella tularensis	1
11	Ehrlichiosis	Enfermedad transmitida por garrapatas que causa fiebre, letargo, sangrado anormal, anemia y dolor articular.	Vector artrópodo: picadura de garrapatas	Antibióticos (principalmente parenterales)	Ehrlichia spp.	1
12	Fiebre Q	Infección bacteriana que puede ser asintomática, pero causa abortos y partos de crías débiles en rumiantes.	Aerosoles/ingestión de productos de puerto de animales de granja	Antibióticos (ej. Tetraciclinas)	Coxiella burnetii	1
13	Candidiasis	Infección por hongos (levaduras) que causa picazón intensa, erupciones, enrojecimiento y secreción (común en piel y oídos de perros).	Infección oportunista (endógena) por desequilibrio microbiano	Antifúngicos tópicos u orales (ej. Nistatina)	Candida spp. (ej. C. albicans)	2
14	Cryptococcosis	Infección fúngica que afecta principalmente vías respiratorias superiores (estornudos, secreción nasal) y puede diseminarse al SNC y ojos.	Inhalación de esporas en suelos contaminados con excrementos de aves	Antifúngicos (ej. Fluconazol)	Cryptococcus neoformans	2
15	Histoplasmosis	Infección fúngica que afecta pulmones, intestino, hígado y bazo; causa diarrea crónica, pérdida de peso y dificultad respiratoria.	Inhalación de esporas en suelos contaminados con excrementos (murciélagos/aves)	Antifúngicos (ej. Itraconazol)	Histoplasma capsulatum	2
16	Sporotrichosis	Infección fúngica que provoca nódulos o úlceras en la piel y tejido subcutáneo.	Inoculación a través de heridas (espinas, arañazos de gato)	Antifúngicos (ej. Itraconazol)	Sporothrix spp.	2
17	Giardiasis	Parasitosis intestinal que causa diarrea acuosa o blanda, heces grasosas, malabsorción y pérdida de peso.	Fecal-oral por ingesta de quistes en agua o alimentos	Antiparasitarios (ej. Metronidazol)	Giardia lamblia	3
18	Leishmaniasis	Parasitosis que afecta la piel (úlceras, lesiones) y órganos internos (hígado, bazo), causando pérdida de peso, letargo y insuficiencia renal.	Vector artrópodo: picadura de mosquitos flebótomo	Antimoniales pentavalentes	Leishmania spp.	3
19	Toxoplasmosis	Parasitosis que puede ser asintomótica o causar fiebre, neumonía, hepatitis y problemas neurológicos (especialmente en gatos y fetos).	Fecal-oral (ooquistes en heces de gato) o ingesta de quistes en carne cruda	Antiparasitarios (ej. Clindamicina)	Toxoplasma gondii	3
20	Dipylidiasis	Infección por un tipo de tenia (gusano plano) que puede causar prurito anal, irritación y, raramente, diarrea o pérdida de peso.	Ingestión de pulgas infectadas con la larva de la tenia	Desparasitación (ej. Praziquantel, Fenbendazol)	Dipylidium caninum	3
21	Toxocara	Infección por gusanos redondos intestinales (ascóridos), más grave en cachorros, causando vientre hinchado, diarrea, vómitos y retraso en el crecimiento.	Fecal-oral, transplacentaria o a través de la leche materna	Desparasitación con antihelmínticos	Toxocara spp. (ej. T. canis)	3
22	Acariasis	Infestación por ácaros (ej. sarna) que provoca picazón, pérdida de pelo, enrojecimiento, inflamación e infecciones cutáneas.	Contacto directo o indirecto con animales infectados	Acaricidas tópicos u orales (ej. Ivermectina)	Ácaros (ej. Sarcoptes scabiei)	5
23	Myiasis	Infestación de tejidos vivos por larvas de mosca (gusanos) que puede causar lesiones, abscesos, daño tisular y, a veces, la muerte.	Depósito de huevos en heridas abiertas, piel o pelaje húmedo	Retiro manual de larvas y curación de heridas	Larvas de moscas (Dípteros)	5
24	Hendra	Enfermedad viral zoonética muy grave que causa insuficiencia respiratoria y problemas neurológicos (especialmente en caballos).	Contacto directo con fluidos (orina/secreciones) de murciélagos/caballos	Cuidado de soporte intensivo	Virus Hendra (Hendra virus)	4
25	Hepatitis E	Infección viral que puede causar enfermedad hepática leve o grave (más estudiada en cerdos).	Fecal-oral por agua o alimentos contaminados	Cuidado de soporte: la enfermedad suele ser autolimitante	Virus de la Hepatitis E (HEV)	4
26	Virus del nilo occidental	Infección viral que puede ser asintomática o causar síntomas neurológicos graves como ataxia, debilidad y parálisis (principalmente en caballos y aves).	Vector (mosquito) que pica a un huésped infectado	Cuidado de soporte: control de la fiebre	Virus del Nilo Occidental (WNV)	4
27	Parvovirus	Infección viral altamente contagiosa que causa gastroenteritis hemorrágica, vómitos severos, diarrea y deshidratación (especialmente en cachorros).	Fecal-oral (altamente contagioso en ambiente) o por fomites	Fluidoterapia intensiva, control de electrolitos	Parvovirus spp. (ej. Parvovirus B19)	4
28	Neorickettsia helminthoeca	Infección bacteriana (en perros) transmitida por un parásito del salmón que causa fiebre, vómitos, diarrea severa y alta mortalidad.	Ingestión de trematodos presentes en peces/anfibios crudos	Antibióticos (ej. Doxiciclina)	Neorickettsia helminthoeca	1
29	Neumonía	Inflamación de los pulmones que causa tos, dificultad para respirar, letargo y fiebre (puede ser causada por bacterias, virus o parásitos).	Inhalación de agentes infecciosos o aspiración	Terapia basada en la causa (ej. Diuréticos, esteroides)	Múltiples agentes: Bacterias - Virus - Hongos	8
30	Colapso traqueal	Afección de las vías respiratorias (principalmente en perros pequeños) que provoca una tos seca y áspera ('graznido de ganso') y dificultad para respirar.	No infeccioso - Condición genética/estructural	Manejo médico (antitusivos, mucolíticos)	Condición idiopática o congénita	8
31	Ascáridos	Infección por gusanos redondos intestinales, causando mala absorción, diarrea, vómitos y vientre hinchado.	Fecal-oral por ingesta de huevos del suelo o huésped intermediario	Desparasitación con antihelmínticos	Ascaris lumbricoides	3
32	Anquilostomas	Parásitos intestinales que se adhieren y chupan sangre, causando anemia severa (encías pálidas), diarrea (a menudo negra) y debilidad.	Fecal-oral, transcutánea (a través de la piel) o transmermaria	Desparasitación con antihelmínticos	Ancylostoma spp o Necator americanus	3
33	Tenias	Infección por gusanos planos intestinales que causa molestias anales, pelaje áspero y, en casos severos, obstrucción.	Ingestión de quistes en carne cruda de huésped intermediario	Desparasitación (ej. Praziquantel)	Taenia spp. (ej. T. solium)	3
34	Trematodos o gusanos pulmonares	Infección por gusanos (Dirofilaria) que viven en el corazón y vasos pulmonares, causando tos, intolerancia al ejercicio, dificultad respiratoria e insuficiencia cardiaca.	Ingestión de huéspedes intermediarios (caracoles, cangrejos) o agua	Antihelmínticos (ej. Fenbendazol)	Especies de Trematodos (ej. Paragonimus spp	3
35	Gusanos del corazón	Infección por gusanos (Dirofilaria) que viven en el corazón y vasos pulmonares, causando tos, intolerancia al ejercicio, dificultad respiratoria e insuficiencia cardiaca.	Vector (mosquito) que inyecta larvas del parásito al picar	Terapia analgésica (Meloxicam)	Dirofilaria immitis	3
36	Pulgas  garrapatas y acaros	Infestación de ectoparásitos que causan picazón, irritación de la piel, pérdida de pelo y pueden transmitir enfermedades (ej. Ehrlichiosis).	Contacto directo con animales infectados o exposición ambiental	Control parasitario con productos de amplio espectro	Ctenocephalides spp.  Ixodes spp. Etc.	5
37	Cuterebra	Infestación de larvas de mosca que se alojan bajo la piel (formando nódulos) o migran a tejidos sensibles como fosas nasales o cerebro, causando síntomas neurológicos.	Penetración de la piel por larvas (a través de aperturas naturales)	Extracción quirúrgica de la lente	Larvas de moscas Cuterebra spp.	5
38	Enfermedad Renal Poliquística (PKD)	Enfermedad genética (principalmente en gatos) que causa la formación de quistes en los riñones, llevando a insuficiencia renal crónica.	No infeccioso - Hereditario	Manejo dietético y soporte nutricional	Mutaciones genéticas (PKD1 o PKD2)	7
39	Cardiomiopatía Hipertrófica y Atrofia Muscular Espinal	Trastorno genético que combina el engrosamiento del músculo cardiaco (HCM) con la degeneración de las neuronas motoras (AME), causando debilidad y parálisis.	No infeccioso - Hereditario	Manejo cardiológico (Betabloqueantes, Diuréticos)	Mutaciones genéticas	7
40	Osteocondrodisplasia	Enfermedad ósea (principalmente en perros) que causa un engrosamiento anormal de los huesos del cráneo y la mandíbula, provocando dolor y dificultad para masticar.	No infeccioso - Hereditario/Congénito	Manejo del dolor, control de la inflamación	Mutaciones genéticas/Desarrollo óseo anormal	9
41	Atrofia Progresiva de Retina y Amiloidosis	Afección hereditaria que combina la degeneración gradual de la retina (APR), llevando a ceguera (primero nocturna), con la deposición de proteína amiloide en órganos.	No infeccioso - Hereditario/Metabólico	No hay cura para la ceguera	Mutaciones genéticas o depósito de proteínas	8
42	Cardiomiopatía Hipertrófica (HCM)	Engrosamiento anormal del músculo cardiaco (principalmente en gatos), lo que dificulta el bombeo de sangre, causando insuficiencia cardiaca y coágulos (tromboembolismo).	No infeccioso - Hereditario	Manejo cardiológico (Betabloqueantes, IECA)	Mutaciones genéticas (ej. MYBPC3)	7
43	Deficiencia de Piruvato Quinasa (DPK) y Atrofia Progresiva de Retina	Trastorno genético que combina la deficiencia enzimática en glóbulos rojos (causando anemia hemolítica, debilidad) con la degeneración progresiva de la retina (ceguera).	No infeccioso - Hereditario	Manejo de transfusiones periódicas	Mutaciones genéticas específicas	7
44	Glucosidosis Tipo IV (GSD IV) y Deficiencia de Piruvato Quinasa (DPK)	Enfermedad de almacenamiento que combina la deficiencia enzimática en glóbulos rojos (causando anemia hemolítica, debilidad) con la degeneración progresiva de la retina (ceguera).	No infeccioso - Hereditario	Cuidado paliativo (GSD IV); No hay tratamiento para GSD II	Mutaciones genéticas específicas	7
45	Gangliosidosis (GM1) y Gangliosidosis (GM2)	Enfermedades de almacenamiento lisosomal que causan acumulación de lípidos en el cerebro y otros órganos, llevando a síntomas neurológicos progresivos y muerte temprana.	No infeccioso - Hereditario	Cuidado de soporte y manejo de síntomas	Mutaciones genéticas (Deficiencia enzimática)	7
46	Riñón Poliquístico (PKD) y Cardiomiopatía Hipertrófica (HCM)	Coexistencia de quistes renales y engrosamiento del músculo cardiaco, llevando a insuficiencia renal e insuficiencia cardiaca.	No infeccioso - Hereditario	Manejo renal (PKD) y cardíaco (HCM)	Mutaciones genéticas	7
47	Adenovirus	Infección viral que puede causar enfermedades respiratorias (tos, secreción nasal), conjuntivitis o gastroenteritis.	Fecal-oral, respiratoria o contacto con secreciones	Cuidado de soporte (fluidos, electrolitos, vitaminas)	Adenovirus spp.	4
48	Papilomavirus	Infección viral que causa la formación de verrugas (papilomas) en la piel y mucosas.	Contacto directo (oral o cutáneo) con el virus	Observación (muchos se resuelven solos)	Human Papillomavirus (HPV o VPH)	4
49	Herpesvirus	Infección viral que causa una variedad de problemas, como enfermedades respiratorias, lesiones oculares (queratitis), o problemas de reproducción y nacimiento.	Contacto directo con secreciones (nasales/oculares/genitales); inhalación	Antivirales (ej. Famciclovir), L-Lisina	Herpesvirus spp. (ej. Herpes simplex virus)	4
50	Colibacilosis (E. coli)	Infección bacteriana que causa diarrea severa, deshidratación, septicemia y, en lechones, enfermedad edematosa (hinchazón y problemas nerviosos).	Fecal-oral por ingesta de alimentos o agua contaminada	Antibióticos basados en cultivo y sensibilidad	Escherichia coli (cepas patógenas)	1
51	Mycoplasmosis aviar	Infección bacteriana en aves que causa enfermedad respiratoria crónica, disminución en la producción de huevos y artritis.	Contacto directo, transovarial (madre a huevo) o aerosoles	Antibióticos (ej. Tilosina) y manejo dietético	Mycoplasma spp. (ej. M. gallisepticum)	2
52	Coccidiosis	Parasitosis intestinal que destruye el revestimiento del intestino, causando diarrea (a menudo sanguinolenta), deshidratación, pérdida de peso y retraso en el crecimiento.	Fecal-oral por ingesta de ooquistes del ambiente	Anticoccidiales (ej. Sulfonamidas)	Coccidia (ej. Eimeria spp.)	3
53	Deficiencia de calcio / hipocalcemia	Bajos niveles de calcio en la sangre, causando temblores, espasmos musculares, rigidez, falta de coordinación, fiebre y convulsiones (especialmente en perras lactantes - eclampsia).	No infeccioso - Carencia o desequilibrio dietético	Suplementación con calcio y vitamina D	Falta de ingesta o alteración metabólica de Ca	8
54	Deficiencia de vitamina A	Niveles bajos de Vitamina A en la sangre.	No infeccioso - Carencia dietética	Suplementación con vitaminas del complejo B	Falta de ingesta o absorción de Vitamina A	8
55	Obesidad / sobrealimentación	Acumulación excesiva de grasa corporal, llevando a problemas articulares, diabetes, problemas cardiovasculares y disminución de la esperanza de vida.	No infeccioso - Exceso nutricional/sedentarismo	Programas de control de peso y ejercicio	Exceso de ingesta calórica y/o falta de ejercicio	8
56	Aspergilosis	Infección fúngica que afecta principalmente las vías respiratorias (sinonasal) causando estornudos, secreción nasal y, si se disemina, daño a otros órganos.	Inhalación de esporas fúngicas del ambiente (alimentos, heno, cama)	Antifúngicos (ej. Itraconazol)	Aspergillus fumigatus	2
57	Bronquitis viral aviar	Infección viral altamente contagiosa en aves que causa dificultad respiratoria (tos, estornudos), disminución en la producción y calidad del huevo.	Aerosoles y contacto directo entre aves	Cuidado de soporte, mejoría espontánea	Infectious Bronchitis Virus (IBV)	4
58	Rabia	Parálisis progresiva, convulsiones, temblores, salivación excesiva.	Mordedura por un animal infectado (transmisión por saliva)	No hay tratamiento una vez que aparece la ceguera	Virus de la rabia (Rabies lyssavirus)	4
59	Hepatitis Infecciosa canina	Provoca inflamación del hígado, fiebre, vómitos, diarrea y puede causar daño hepático grave, especialmente en cachorros.	Contacto con orina, heces, saliva o secreciones de perros infectados.	Tratamiento de soporte: fluidoterapia, control de vómitos, antibióticos para infecciones secundarias y cuidados hepáticos.	Virus de la hepatitis canina (Adenovirus canino tipo 1)	4
60	Influenza Canina por cepa H3N8	Enfermedad respiratoria contagiosa que causa tos, secreción nasal, fiebre y letargo; suele ser leve pero muy transmisible.	Vía respiratoria por contacto directo, aerosoles, tos o superficies contaminadas.	Manejo de síntomas: reposo, fluidos, antipiréticos y antibióticos si hay infecciones secundarias.	Virus de la influenza A subtipo H3N8	4
61	Influenza Canina por cepa H3N2	Produce signos respiratorios similares a la gripe, con tos persistente, fiebre y en algunos casos neumonía.	Transmisión respiratoria por secreciones nasales, tos y contacto cercano.	Tratamiento sintomático con soporte respiratorio y antibióticos en caso de complicaciones bacterianas.	Virus de la influenza A subtipo H3N2	4
62	Leishmaniosis canina	Enfermedad parasitaria crónica que afecta piel, riñones y sistema inmunológico; puede ser mortal sin tratamiento.	Picadura de flebótomos (mosquitos del género Phlebotomus).	Medicación antiparasitaria específica, tratamiento prolongado y control de síntomas; no suele tener cura definitiva.	Leishmania infantum	3
63	Herpesvirus canino	En cachorros puede causar infecciones graves y muerte; en adultos suele provocar síntomas respiratorios leves o reproductivos.	Contacto directo con secreciones respiratorias, genitales o durante el parto.	Tratamiento de soporte; control de temperatura en cachorros y manejo de infecciones secundarias.	Herpesvirus canino tipo 1 (CHV-1)	4
64	Enterisis por coronavirus canino 	Provoca diarrea leve a moderada, vómitos y deshidratación, especialmente en perros jóvenes.	Vía fecal-oral mediante heces contaminadas y ambientes sucios.	Hidratación, dieta blanda, control de diarrea y vómitos; antibióticos solo si hay infecciones secundarias.	Coronavirus canino	4
65	Giardiasis Canina	Infección intestinal que causa diarrea persistente, pérdida de peso y malabsorción de nutrientes.	Ingestión de agua, alimentos o superficies contaminadas con quistes del parásito.	Antiparasitarios específicos y medidas higiénicas para evitar reinfecciones.	Giardia duodenalis	3
66	Dermatofitosis	Infección fúngica de piel, pelo y uñas que causa lesiones circulares, caída de pelo y picazón; es zoonótica.	Contacto directo con animales infectados o con objetos y superficies contaminadas.	Antifúngicos tópicos y/o sistémicos, junto con desinfección del ambiente.	Hongos dermatofitos (Microsporum, Trichophyton, Epidermophyton)	2
67	Tos de perreras	Complejo respiratorio contagioso caracterizado por tos seca intensa, secreción nasal y ocasional fiebre.	Vía aérea por tos, estornudos y contacto cercano entre perros.	Reposo, antitusígenos, antibióticos si es necesario y aislamiento del animal.	Bordetella bronchiseptica y virus respiratorios asociados	1
68	Panleucopenia felina	Enfermedad viral grave que destruye células del sistema inmune e intestino; causa vómitos, diarrea y alta mortalidad.	Contacto con heces, secreciones, objetos contaminados o transmisión indirecta ambiental.	Tratamiento intensivo de soporte: fluidoterapia, control de infecciones secundarias y cuidados hospitalarios.	Parvovirus felino	4
69	Rinotraqueítis felina	Infección respiratoria causada por herpesvirus que provoca estornudos, secreción nasal y ocular, y fiebre.	Contacto directo con secreciones nasales, oculares y aerosoles.	Antivirales en algunos casos, antibióticos para infecciones secundarias y manejo de síntomas respiratorios.	Herpesvirus felino tipo 1 (FHV-1)	4
70	Calicivirus felino	Produce úlceras orales, fiebre, dificultad respiratoria y cojera temporal en algunos casos.	Vía oral y respiratoria por secreciones y contacto con superficies contaminadas.	Tratamiento de soporte, control del dolor oral, antibióticos y fluidos según gravedad.	Calicivirus felino	4
71	Leucemia felina	Enfermedad viral que debilita el sistema inmunológico, provoca anemia y aumenta el riesgo de cáncer.	Saliva, mordidas, acicalamiento, contacto estrecho y de madre a cría.	No tiene cura; manejo de síntomas, tratamiento de infecciones secundarias y cuidados de soporte.	Virus de la leucemia felina (FeLV)	4
72	Síndrome de Inmunodeficiencia felina	Virus que reduce progresivamente las defensas del gato, haciéndolo vulnerable a infecciones secundarias.	Principalmente por mordidas profundas entre gatos.	No curativo; control de infecciones secundarias y mantenimiento de buena calidad de vida.	Virus de la inmunodeficiencia felina (FIV)	4
73	Clamidosis felina 	Infección bacteriana que afecta principalmente los ojos, causando conjuntivitis crónica.	Contacto directo con secreciones oculares y respiratorias infectadas.	Antibióticos específicos durante varias semanas y control de recaídas.	Chlamydia felis	1
74	Peritonitis infecciosa 	Enfermedad viral grave y generalmente mortal que causa inflamación abdominal y fallo de órganos.	Ingestión del virus presente en heces de gatos infectados.	Tratamiento complejo; cuidados paliativos o antivirales específicos en algunos casos seleccionados.	Coronavirus felino (FCoV, mutado)	4
75	Enfermedad de Marek	Enfermedad viral en aves que causa parálisis, tumores y alta mortalidad en gallinas.	Inhalación de polvo y plumas contaminadas en el ambiente.	No existe tratamiento; solo medidas preventivas y vacunación.	Herpesvirus aviar (Gallid herpesvirus 2)	4
76	Enfermedad de Newcastle 	Infección viral altamente contagiosa en aves que afecta sistema respiratorio, digestivo y nervioso.	Contacto directo con aves infectadas, heces, secreciones y aerosoles.	No hay tratamiento específico; control sanitario y eliminación de animales afectados.	Virus de Newcastle (Avian orthoavulavirus 1)	4
77	Moquillo	Enfermedad viral grave en perros que afecta sistemas respiratorio, digestivo y nervioso; puede ser mortal.	Vía respiratoria por aerosoles y contacto con secreciones corporales.	Tratamiento de soporte intensivo y control de síntomas neurológicos y respiratorios.	Virus del moquillo canino	4
78	Parainfluenza canina	Virus respiratorio que causa tos, secreción nasal y contribuye al complejo de tos de las perreras.	Transmisión aérea por tos, estornudos y contacto cercano.	Manejo sintomático, reposo y antibióticos si hay infecciones secundarias.	Virus de la parainfluenza canina	4
79	Giardiasis Felina	Infección intestinal que provoca diarrea, deshidratación y pérdida de peso en gatos.	Ingestión de agua, alimentos o superficies contaminadas con quistes.	Antiparasitarios y estrictas medidas de higiene ambiental.	Giardia duodenalis	3
\.


--
-- Data for Name: enfermedad_especie; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.enfermedad_especie (enfermedadid_enfermedadenf, especieid_especie) FROM stdin;
1	1
1	2
2	1
2	2
3	1
3	2
3	3
4	2
5	1
6	1
6	2
7	2
8	3
9	1
9	2
9	3
9	4
10	1
10	2
11	1
12	1
12	2
13	1
13	2
13	3
13	4
14	1
14	2
14	3
15	1
15	2
16	1
16	2
17	1
17	2
18	1
19	2
20	1
20	2
21	1
21	2
22	1
22	2
23	1
23	2
24	1
24	2
25	1
25	2
26	3
27	1
27	2
27	3
28	1
29	1
29	2
29	3
29	4
30	1
31	1
31	2
32	1
32	2
33	1
33	2
34	3
35	1
35	2
35	3
35	4
36	4
37	2
38	2
39	2
40	1
41	1
41	2
42	2
43	1
43	2
44	2
45	1
45	2
46	2
46	1
47	3
47	1
48	2
49	1
49	2
49	3
49	4
50	1
50	2
50	3
51	3
52	1
52	2
52	3
52	4
53	4
54	4
55	1
55	2
55	3
55	4
56	1
56	2
56	3
57	3
58	1
58	2
58	3
59	1
60	1
61	1
62	1
63	1
64	1
65	1
66	1
67	1
68	2
69	2
70	2
71	2
72	2
73	2
74	2
75	3
76	3
77	2
77	1
78	1
79	2
\.


--
-- Data for Name: entidad_federativa; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.entidad_federativa (id_entidad, entidad_federativa) FROM stdin;
9	Ciudad de Mexico
15	Mexico
\.


--
-- Data for Name: especie; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.especie (id_especie, nombre_especie, grupo_animalid_grupo_animal) FROM stdin;
1	Perro	1
2	Gato	1
3	Ave	3
4	Reptil	4
\.


--
-- Data for Name: esquema; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.esquema (id_esquemaesq, id_vacunavac, id_estadoestado, edadprimeraaplicesq, numerodosisprimeraaplicesq, frecuenciadosisprimeraplicesq, intervalodosisprimeraplicesq, edadrefuerzoesq, numerodosisrefuerzoesq, frecuenciadosisrefuerzoesq, intervalodosisrefuerzoesq, especieid_especie) FROM stdin;
1	1	1	1.50	3	Mensual	1	6.00	1	Anual	3	1
2	2	1	1.50	3	Mensual	1	6.00	1	Anual	3	1
3	3	1	1.50	3	Mensual	1	6.00	1	Anual	3	1
55	19	1	1.50	3	Mensual	1	6.00	1	Anual	3	1
4	20	1	1.00	1	Unica	0	\N	\N	\N	\N	1
5	4	1	1.00	2	Trimestral	2	12.00	1	Anual	1	1
6	5	1	2.00	2	Mensual	1	12.00	1	Anual	1	1
7	6	1	1.50	2	Mensual	1	12.00	1	Anual	1	1
8	7	1	1.50	2	Mensual	1	12.00	1	Anual	1	1
9	21	1	1.50	2	Mensual	1	12.00	1	Anual	1	1
10	54	1	4.00	3	Semanal	1	12.00	1	Anual	1	1
11	55	1	6.00	3	Semanal	3	12.00	1	Anual	1	1
12	8	1	6.00	1	Unica	0	12.00	1	Anual	1	1
13	9	1	\N	1	Unica	0	\N	1	Mensual	8	1
14	10	1	\N	\N	\N	\N	\N	\N	\N	\N	1
15	11	1	\N	\N	\N	\N	\N	\N	\N	\N	1
16	12	1	\N	\N	\N	\N	\N	\N	\N	\N	1
17	13	1	\N	\N	\N	\N	\N	\N	\N	\N	1
18	14	2	1.00	6	Semanal	3	\N	\N	\N	\N	1
19	15	2	1.00	6	Semanal	3	\N	\N	\N	\N	1
20	16	2	1.00	6	Semanal	3	\N	\N	\N	\N	1
21	17	2	1.00	6	Semanal	3	\N	\N	\N	\N	1
22	18	2	2.00	1	Unica	0	\N	\N	\N	\N	1
23	22	2	1.00	6	Semanal	3	\N	\N	\N	\N	1
24	23	2	2.00	1	Unica	0	\N	\N	\N	\N	1
25	24	2	2.00	1	Unica	0	\N	\N	\N	\N	1
26	25	2	2.00	1	Unica	0	\N	\N	\N	\N	1
27	26	2	1.00	2	Trimestral	2	12.00	1	Anual	1	1
28	27	1	1.50	3	Mensual	1	36.00	1	Anual	1	2
29	28	1	1.50	3	Mensual	1	36.00	1	Anual	1	2
30	29	1	1.50	3	Mensual	1	36.00	1	Anual	1	2
31	30	1	1.50	3	Mensual	1	36.00	1	Anual	1	2
32	31	1	1.50	3	Mensual	1	36.00	1	Anual	1	2
33	32	1	4.00	1	Unica	0	12.00	1	Anual	1	2
34	33	1	4.00	1	Unica	0	12.00	1	Anual	1	2
35	34	1	4.00	1	Unica	0	12.00	1	Anual	1	2
36	35	1	4.00	1	Unica	0	12.00	1	Anual	1	2
37	36	1	4.00	1	Unica	0	12.00	1	Anual	1	2
38	37	1	1.00	2	Trimestral	2	12.00	1	Anual	1	2
39	38	1	1.00	2	Trimestral	2	12.00	1	Anual	1	2
40	39	1	2.00	2	Mensual	1	12.00	1	Anual	1	2
41	40	1	2.00	2	Mensual	1	12.00	1	Anual	1	2
42	41	1	2.00	3	Mensual	1	14.00	1	Anual	1	2
43	42	1	2.00	2	Mensual	1	14.00	1	Anual	1	2
44	43	1	2.00	2	Semanal	3	14.00	1	Anual	1	2
45	44	1	1.00	1	Unica	0	12.00	1	Anual	1	2
46	45	1	\N	\N	\N	\N	\N	\N	\N	\N	2
47	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2
48	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2
49	48	2	1.00	3	Mensual	1	\N	\N	\N	\N	2
50	49	2	\N	\N	\N	\N	\N	\N	\N	\N	2
51	50	2	\N	\N	\N	\N	\N	\N	\N	\N	2
52	51	2	1.00	2	Trimestral	2	12.00	1	Anual	1	2
53	52	1	0.00	1	Unica	0	\N	\N	\N	\N	3
54	53	1	0.00	1	Unica	0	\N	\N	\N	\N	3
\.


--
-- Data for Name: estado; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.estado (id_estadoestado, nombreestado) FROM stdin;
1	Casa
2	Refugio
\.


--
-- Data for Name: estado_pago; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.estado_pago (id_estado_pago, nombre_estado_pago) FROM stdin;
1	Pendiente de Pago
2	Pagado Totalmente
3	Cancelado / Anulado
\.


--
-- Data for Name: estado_reservacion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.estado_reservacion (id_estado_reservacion, nombre_estado_reservacion) FROM stdin;
1	Solicitada
2	Confirmada
3	En Estancia / Check-In Realizado
4	Finalizada / Check-Out Realizado
5	Cancelada por el Cliente
6	Cancelada por el Hotel
7	No se presentó
\.


--
-- Data for Name: estado_servicio; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.estado_servicio (id_estado_servicio, nombre_estado_servicio) FROM stdin;
1	Pendiente
2	En Proceso
3	Realizado
4	Cancelado por Cliente
5	Cancelado por Operación
6	Intento Fallido
\.


--
-- Data for Name: estandares_iso; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.estandares_iso (id_estandar, codigo_estandar) FROM stdin;
1	ISO 11784/11785
2	ISO 11785
3	ISO 11784
\.


--
-- Data for Name: grupo; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.grupo (id_grupo, nombre_grupo) FROM stdin;
1	Perros de muestra
2	Terriers
3	Perros cobradores de caza
4	Perros tipo spitz y tipo primitivo
5	Perros de pastor y perros boyeros
6	Perros Tipo sabueso, perros de rastro y razas semejantes
7	Perros tipo pinscher y schnauzer
8	Perros de compañía
9	Teckels
10	Lebreles
11	Natural / Estándar
12	Desarrollado - Pelo corto
13	Derivado - Orientales
14	Híbrido / Desarrollado - Salvaje apariencia
15	Mutación de cola corta/larga variable
16	Desarrollado para apariencia salvaje
17	Origen sudeste asiático
18	Mutación - Rex (rizado)
19	No-pedigree / Criolla
20	Nombre poco común / posible variante
21	Desarrollado - Cara achatada
22	Raza exótica o natural
23	Desarrollado - Pelo largo
24	Natural - Gran talla
25	Mutación - Enana
26	Natural - Oriental / Africana
27	Mutación - Sin pelo
28	Loro Verdadero
29	Cacatúa (Cacatuoidea)
30	Loris/Loriquetos (Loriini - Tribu)
31	Pajarillo (Fringílido)
32	Paloma / Tórtola
33	Estúrnido (Common Myna)   
34	Pichón / Cría de Paloma
35	Tucán
36	Gallinaceas
37	Lagartos
38	Serpientes
39	Tortugas
\.


--
-- Data for Name: grupo_animal; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.grupo_animal (id_grupo_animal, nombre_grupo_animal) FROM stdin;
1	Mamiferos domesticos
2	Ganado
3	Aves
4	Reptiles
\.


--
-- Data for Name: habitacion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.habitacion (id_habitacion, numero_habitacion, disponibilidad, tipos_habitacionid_tipo_habitacion, sucursalid_sucursal) FROM stdin;
1	1	true	1	1
2	2	true	1	1
3	3	true	1	1
4	4	true	1	1
5	5	true	1	1
6	6	true	2	1
7	7	true	2	1
8	8	true	2	1
9	9	true	2	1
10	10	true	2	1
11	11	true	3	1
12	12	true	3	1
13	13	true	3	1
14	14	true	3	1
15	15	true	3	1
16	16	true	4	1
17	17	true	4	1
18	18	true	4	1
19	19	true	4	1
20	20	true	4	1
21	21	true	5	1
22	22	true	5	1
23	23	true	5	1
24	24	true	5	1
25	25	true	5	1
26	26	true	6	1
27	27	true	6	1
28	28	true	6	1
29	29	true	6	1
30	30	true	6	1
31	31	true	7	1
32	32	true	7	1
33	33	true	7	1
34	34	true	7	1
35	35	true	7	1
36	36	true	8	1
37	37	true	8	1
38	38	true	8	1
39	39	true	8	1
40	40	true	8	1
41	41	true	9	1
42	42	true	9	1
43	43	true	9	1
44	44	true	9	1
45	45	true	9	1
46	46	true	10	1
47	47	true	10	1
48	48	true	10	1
49	49	true	10	1
50	50	true	10	1
51	51	true	1	2
52	52	true	1	2
53	53	true	1	2
54	54	true	1	2
55	55	true	1	2
56	56	true	2	2
57	57	true	2	2
58	58	true	2	2
59	59	true	2	2
60	60	true	2	2
61	61	true	3	2
62	62	true	3	2
63	63	true	3	2
64	64	true	3	2
65	65	true	3	2
66	66	true	4	2
67	67	true	4	2
68	68	true	4	2
69	69	true	4	2
70	70	true	4	2
71	71	true	5	2
72	72	true	5	2
73	73	true	5	2
74	74	true	5	2
75	75	true	5	2
76	76	true	6	2
77	77	true	6	2
78	78	true	6	2
79	79	true	6	2
80	80	true	6	2
81	81	true	7	2
82	82	true	7	2
83	83	true	7	2
84	84	true	7	2
85	85	true	7	2
86	86	true	8	2
87	87	true	8	2
88	88	true	8	2
89	89	true	8	2
90	90	true	8	2
91	91	true	9	2
92	92	true	9	2
93	93	true	9	2
94	94	true	9	2
95	95	true	9	2
96	96	true	10	2
97	97	true	10	2
98	98	true	10	2
99	99	true	10	2
100	100	true	10	2
101	101	true	1	3
102	102	true	1	3
103	103	true	1	3
104	104	true	1	3
105	105	true	1	3
106	106	true	2	3
107	107	true	2	3
108	108	true	2	3
109	109	true	2	3
110	110	true	2	3
111	111	true	3	3
112	112	true	3	3
113	113	true	3	3
114	114	true	3	3
115	115	true	3	3
116	116	true	4	3
117	117	true	4	3
118	118	true	4	3
119	119	true	4	3
120	120	true	4	3
121	121	true	5	3
122	122	true	5	3
123	123	true	5	3
124	124	true	5	3
125	125	true	5	3
126	126	true	6	3
127	127	true	6	3
128	128	true	6	3
129	129	true	6	3
130	130	true	6	3
131	131	true	7	3
132	132	true	7	3
133	133	true	7	3
134	134	true	7	3
135	135	true	7	3
136	136	true	8	3
137	137	true	8	3
138	138	true	8	3
139	139	true	8	3
140	140	true	8	3
141	141	true	9	3
142	142	true	9	3
143	143	true	9	3
144	144	true	9	3
145	145	true	9	3
146	146	true	10	3
147	147	true	10	3
148	148	true	10	3
149	149	true	10	3
150	150	true	10	3
\.


--
-- Data for Name: laboratorio; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.laboratorio (id_laboratorio, razon_social_laboratorio) FROM stdin;
1	4E GLOBAL S.A.P.I DE C.V.
2	ADLER PHARMA, S. DE R.L. DE C.V.
3	AGROVET, S.A. DE C.V.
4	ALPHA CHEM S.A. DE C.V.
5	ALTA TECNOLOGIA INDUSTRIAL PARA LA SALUD ANIMAL, S.A DE C.V
6	ALTA TECNOLOGIA VETERINARIA, S.A. DE C.V.
7	ANGLO CORP, S.A. DE C.V.
8	ANIMAL CARE PRODUCTS S.A. DE C.V.
9	ANIMAL CARE PRODUCTS, S.A. DE C.V.
10	AVEPSA, S.A. DE C.V.
11	BAYER DE MEXICO, S.A. DE C.V.
12	BIMEDA DE MÉXICO, S. A. DE C.V.
13	BIO PHARMA SOLAR, S.A. DE C.V.
14	BIO ZOO S.A. DE C.V.
15	BIOCHEM SYSTEMS SA DE CV
16	BOEHRINGER INGELHEIM ANIMAL HEALTH MÉXICO, S.A. DE C.V.
17	BOEHRINGER INGELHEIM ANIMAL HEALTH S.A. DE C.V.
18	BOEHRINGER INGELHEIM PROMECO, S.A. DE C.V.
19	BOEHRINGER INGELHEIM VETMEDICA, S.A. DE C.V.
20	CARE QUIMICA HUMANA, S.A. DE C.V.
21	CASAL'S INTERNACIONAL, S.A. DE C.V.
22	CEVA SALUD ANIMAL, S.A. DE C.V.
23	CHEMINOVA DE MEXICO, S.A. DE C.V.
24	CIENCIA NATURISTA Y FARMACIA, S.A. DE C.V.
25	COLLINS DIVISION VETERINARIA S.A. DE C.V.
26	COMERCIALIZADORA AGROPECUARIA DEGOLLADO, S.A. DE C.V.
27	COMERCIALIZADORA PECUARIA DE MÉXICO, S.A. DE C.V.
28	COMPAÑÍA CALIFORNIA SUCURSAL MÉXICO, S.A. DE C.V.
29	DECHRA PRODUCTOS VETERINARIOS
30	DECHRA PRODUCTOS VETERINARIOS, S.A. DE C.V.
31	DECHRA-BROVEL, S.A. DE C.V.
32	DERMAVET DISTRIBUCIÓN, S.A. DE C.V.
33	DIAPLISA, S.A. DE C.V.
34	DIPEQ PHARMA, S.A. DE C.V.
35	DISTRIBUIDORA ESPECIALIZADA EN SERVICIOS Y PRODUCTOS PECUARIOS DE OCCIDENTE, S.A. DE C.V.
36	ECONOVET, S.A. DE C.V.
37	ELANCO SALUD ANIMAL, S.A. DE C.V.
38	FARMABASE MEXICO, S. DE R.L. DE C.V.
39	FARMACOM DE MEXICO, S.A. DE C.V.
40	FARMACOM DE MEXICO, S.A DE C.V
41	FERMACK, S.A. DE C.V.
42	FERMARK, S.A. DE C.V.
43	FIORI, S.A. DE C.V.
44	GENERICOS VETERINARIOS, S.A. DE C.V.
45	GENÉRICOS VETERINARIOS, S.A. DE C.V.
46	GLOBAL HEALTH DE MÉXICO, S.A. DE C.V.
47	GORTIE PHARMA, S.A. DE C.V.
48	GRUPO ACUARIO LOMAS, S.A. DE C.V.
49	HALVET CORPORATIVO, S.A. DE C.V.
50	HOLLAND DE MEXICO, S.A. DE C.V.
51	HOLLIDAY SCOTT DE MEXICO, S.A. DE C.V.
52	HOLLIDAY SCOTT DE MÉXICO, S.A. DE C.V.
53	HOLLIDAY-SCOTT DE MEXICO, S.A. DE C.V.
54	INNOPHARMA, S. DE R.L. DE C.V.
55	INNOPHARMA, S.A. DE C.V.
56	INSTITUTO AGROBIOQUIMICO, S.A. DE C.V.
57	INTER CHEM BIO, S.A. DE C.V.
58	INTERNACIONAL PRODE, S.A. DE C.V.
59	INTERVET MEXICO, S.A. DE C.V.
60	IRDENCO DE MÉXICO, S.A. DE C.V.
61	JORAS INTERNACIONAL CORPORATION S. DE R.L. DE C.V.
62	LAB MAVER, S.A. DE C.V.
63	LABIANA DE MEXICO, S.A. DE C.V.
64	LABORATORIO SANGAR FORMULAS MAGISTRALES DE MÉXICO, S.A. DE C.V.
65	LABORATORIO SANTGAR FORMULAS MAGISTRALES DE MÉXICO, S.A. DE C.V.
66	LABORATORIO SANTGAR FORMULAS MAGISTRALES, S.A. DE C.V.
67	LABORATORIOS AGRO-VET, S.A. DE C.V.
68	LABORATORIOS AGRO-VET, S.A.DE C.V.
69	LABORATORIOS ANDOCI, S.A.
70	LABORATORIOS ARANDA, S.A. DE C.V.
71	LABORATORIOS ASTRO NOVA, S.A. DE C.V.
72	LABORATORIOS AVILAB, S.A. DE C.V.
73	LABORATORIOS BIOFARMEX, S.A. DE C.V.
74	LABORATORIOS BIOVET DE MÉXICO, S. A. DE C. V.
75	LABORATORIOS BIOVET DE MEXICO, S.A. DE C.V.
76	LABORATORIOS BIOVET DE MÉXICO, S.A. DE C.V.
77	LABORATORIOS CALIER DE MÉXICO, S.A. DE C.V.
78	LABORATORIOS DESPPO, S.A. DE C.V.
79	LABORATORIOS DFV DE MÉXICO, S.A. DE C.V.
80	LABORATORIOS ECOZOO, S.A. DE C.V.
81	LABORATORIOS KIRON MEXICO, S.A. DE C.V.
82	LABORATORIOS KIRON MÉXICO, S.A. DE C.V.
83	LABORATORIOS MEDICAL VET, S.A. DE C.V.
84	LABORATORIOS MICROSULES MÉXICO, S.A. DE C.V.
85	LABORATORIOS NORVET S.A. DE C.V.
86	LABORATORIOS NORVET, S.A. DE C.V.
87	LABORATORIOS ORDOÑEZ, S.A. DE C.V.
88	LABORATORIOS OVEJERO DE MEXICO, S.A. DE C.V.
89	LABORATORIOS SALUD ANIMAL, S.A. DE C.V.
90	LABORATORIOS SENOSIAIN, S.A. DE C.V.
91	LABORATORIOS SYVA, S.A. DE C.V.
92	LABORATORIOS TORNEL S.A. DE C.V.
93	LABORATORIOS TORNEL, S.A.
94	LABORATORIOS TORNEL, S.A. DE C.V.
95	LABORATORIOS VETERINARIOS HALVET, S.A. DE C.V.
96	LABYES DE MÉXICO, S.A. DE C.V.
97	LAPISA, S.A. DE C.V.
98	MACROVITA INTERNACIONAL, S.A. DE C.V.
99	MARIO JOSE DURAN MIRAMONTES
100	MARIO JOSÉ DURAN MIRAMONTES Y/O DIPROFA'Q
101	MAVET, S.A. DE C.V.
102	MEDERI LAB, S.A.P.I. DE C.V.
103	MEDERILAB, S.A. DE C.V.
104	MEDERILAB, S.A.P.I. DE C.V.
105	MEDICAL SUPPLIERS VETERINARIA, S.A. DE C.V.
106	MOISES CHAIT RUIZ Y/O PRODUCTOS MOY
107	NAVAJAS BUGARIN, S. DE R.L DE C.V.
108	NEOFARMA, S.A. DE C.V.
109	OURO FINO DE MEXICO SA DE CV
110	OURO FINO DE MÉXICO, S.A. DE C.V.
111	PANAMERICANA VETERINARIA DE MEXICO, S.A. DE C.V.
112	PANAMERICANA VETERINARIA DE MÉXICO, S.A. DE C.V.
113	PARFARM, S.A.
114	PARFARM, S.A. DE C.V.
115	PECUARIUS LABORATORIOS, S.A. DE C.V.
116	PET'S PHARMA DE MÉXICO, S. A. DE C. V.
117	PETS PHARMA DE MEXICO, S.A. DE C.V.
118	PISA AGROPECUARIA, S.A. DE C.V.
119	PRODUCTOS FARMACEUTICOS, S.A. DE C.V.
120	PRODUCTOS FARMACÉUTICOS, S.A. DE C.V.
121	PRODUCTOS FARMACEUTICOS, S.A. DE C.V. (CHINOIN)
122	PRODUCTOS HESS, S.A.
123	PROSITTER, S.A. DE C.V.
124	QUIMICA FARVET, S.A. DE C.V.
125	QUIMICA VETERINARIA, S.A. DE C.V.
126	RIVERFARMA, S.A. DE C.V.
127	RODRUILAB, S.A. DE C.V.
128	SABRA PHARMA, S.A. DE C.V.
129	SALUD ANIMAL DE LATIONOAMERICA, S. DE R.L. DE C.V.
130	SALUD Y BIENESTAR ANIMAL, S.A. DE C.V.
131	SANFER SALUD ANIMAL, S.A. DE C.V.
132	TMV FRAM, S.A. DE C.V.
133	UBI LAB, S.A. DE C.V.
134	VEDILAB, S.A. DE C.V.
135	VET SCIENCE SA DE CV
136	VET SCIENCE, S.A. DE C.V.
137	VETERMEX ANIMAL HEALT, S.A. DE C.V.
138	VETERMEX ANIMAL HEALTH, S. A. DE C. V.
139	VETERMEX ANIMAL HEALTH, S.A. DE C.V.
140	VETILAB INTERNACIONAL, S.A. DE C.V.
141	VETOQUINOL DE MÉXICO, S.A. DE C.V.
142	VEYSI PHARMA, S.A. DE C.V.
143	VICAR FARMACEUTICA MÉXICO, S.A. DE C.V.
144	VIRBAC MEXICO, S.A. DE C.V.
145	VIRBAC MÉXICO, S.A. DE C.V.
146	VOLTIER, S.A. DE C.V.
147	WEILENMANN Y CIA, S.A. DE C.V.
148	WITTNEY DE MEXICO, S.A. DE C.V.
149	WITTNEY DE MÉXICO, S.A. DE C.V.
150	WYLY PHARMA DE MEXICO, S.A DE C.V.
151	ZIRIN LABORATORIOS, S.A. DE C.V.
152	ZOETIS MEXICO, S. DE R.L. DE C.V.
153	ZULA FARMACEUTICA, S.A. DE C.V.
154	BIOPRODUCTOS MARVELL, S. DE R.L. DE C.V.
155	EXPERIENCIA VETERINARIA, S.A. DE C.V.
156	LABORATORIOS DFV DE MÉXICO, S.A. DE C.V.
157	ZURICH TEC DE MÉXICO, S.A. DE C.V.
\.


--
-- Data for Name: mascota; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.mascota (id_mascotamasc, nombremasc, url_foto_masc, ruac_masc, duenoid_dueno, especieid_especie, color_ojosid_color_ojos, color_principalid_color_principal, color_combinacionid_color_combinacion, mascota_funcionid_mascota_funcion, mascota_llegoid_mascota_llego, mascota_patron_pelajeid_mascota_patron, mascota_tipoid_mascota_tipo, mascota_identificadorid_mascota_identificador, codigo_chip, mascota_chipsid_chip, tiene_alergias, tiene_enfermedades, sexo_mascotaid_sexo_mascota, razaid_raza, fecha_nacimiento) FROM stdin;
1	Mia	https://sitio.com/mia.jpg	PMCXA71840	1	1	2	3	10	1	1	18	1	2	\N	\N	t	t	2	1	2024-12-12
6	Ivy	https://sitio.com/ivy.jpg	\N	6	1	2	2	8	1	1	3	1	2	\N	\N	t	f	2	2	2025-01-12
12	Cascabel	https://sitio.com/cascabel.jpg	GAXHM76541	12	1	1	5	15	1	1	7	1	2	\N	\N	f	t	1	3	2025-02-12
13	Slinky	\N	PSLIC87654	13	1	1	7	4	1	1	5	1	1	FDB1209645	4	t	f	1	4	2025-03-12
18	Shury	https://sitio.com/shury.jpg	PSHUC87654	18	1	2	3	6	1	1	6	1	4	\N	\N	t	t	2	5	2025-04-12
2	Max	https://sitio.com/max.jpg	GHCXE87231	2	2	1	1	4	1	1	7	1	\N	\N	\N	f	t	2	351	2020-05-15
3	Kiwi	\N	GMSCA90123	3	2	1	7	4	1	1	7	1	1	FDX-B32875F453	1	t	f	2	352	2019-11-20
4	Pipa	https://sitio.com/pipa.jpg	\N	4	4	2	7	14	1	1	1	1	1	RFID-3490877612	2	f	f	1	470	2022-08-10
5	Spike	https://sitio.com/spike.jpg	GHARC65342	5	2	1	7	5	1	1	9	1	2	\N	\N	f	t	1	353	2021-03-25
7	Naga	\N	PNAGC87654	7	2	2	7	16	1	1	7	1	1	LTE-M1109239102	3	f	f	2	354	2023-01-30
8	Sombra	https://sitio.com/sombra_8006.jpg	\N	8	2	1	5	10	1	1	1	1	2	\N	\N	f	t	1	355	2018-07-14
9	Kimba	https://sitio.com/kimba.jpg	\N	9	3	2	2	1	1	1	2	1	1	FDX-B092875F45	1	f	f	2	428	2022-12-05
10	Loki	https://sitio.com/loki.jpg	RAXCH09154	10	2	1	7	12	1	1	2	1	2	\N	\N	f	f	1	356	2020-09-09
11	Nala	https://sitio.com/nala.jpg	\N	11	3	2	6	14	1	1	8	1	1	FDX-B45375G453	1	t	f	2	429	2021-06-18
14	Moly	https://sitio.com/moly.jpg	\N	14	4	2	7	10	1	1	1	1	1	\N	\N	f	f	2	467	2019-02-22
15	Waffles	https://sitio.com/waffles.jpg	\N	15	4	2	4	18	1	1	7	1	1	LTE-M64387387G	3	f	t	2	467	2023-05-05
16	Sara	https://sitio.com/sara.jpg	\N	16	3	2	5	2	1	1	2	1	4	\N	\N	f	t	2	430	2018-10-31
17	Spock	https://sitio.com/spock.jpg	\N	17	4	1	2	18	1	1	1	1	1	RFID-6510098530	2	f	f	1	467	2022-01-15
19	Viper	\N	\N	19	3	1	2	9	1	1	7	1	2	\N	\N	f	f	1	431	2021-11-11
20	Yoshi	https://sitio.com/yoshi.jpg	GAXCA32193	20	2	2	15	7	1	1	1	1	1	\N	5	t	f	1	357	2020-04-01
21	Joselito	static/uploads/pet_21_IMG_20180426_180756366.jpg	\N	21	1	7	10	9	1	1	2	1	\N	\N	\N	t	t	1	206	2016-04-10
22	Sassy	static/uploads/pet_22_20260110_1912_Image_Generation_simple_compose_01ken9rnm4fzd9fvz53rrpqh98.png	\N	22	2	2	15	15	1	1	2	1	\N	\N	\N	f	f	1	418	2015-01-01
\.


--
-- Data for Name: mascota_alergia; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.mascota_alergia (id_mascota_alergia, reaccion_observada, mascotaid_mascotamasc, alergenosid_alergeno, severidadid_severidad) FROM stdin;
1	Estornudos persistentes	1	1	2
2	Picazón en piel y se rasca	2	2	1
3	Dificultad para respirar y jadeo	3	3	3
4	Enrojecimiento en piel	4	4	2
5	Estornudos persistentes	5	5	1
6	Diarrea y malestar estomacal	6	6	3
7	Ojos llorosos y estornudos	7	7	1
8	Ronchas	21	50	1
\.


--
-- Data for Name: mascota_chips; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.mascota_chips (id_chip, frecuencia_khz, rango_lectura_cm, descripcion_chip, estandares_isoid_estandar, tipo_chipid_tipo_chip, grupo_animalid_grupo_animal) FROM stdin;
1	134.2	15	Estándar global para mascotas	1	1	1
2	128	50	Mayor alcance para animales de granja	2	2	2
3	125	15	Común en América para ganado	3	3	2
4	134.2	10	Para aves de compañía y silvestres	1	1	3
5	134.2	8	Para reptiles en cautiverio	1	1	4
\.


--
-- Data for Name: mascota_enfermedad; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.mascota_enfermedad (id_mascota_enfermedad, cronica, fecha_diagnostico, tratamiento_actual, mascotaid_mascotamasc, enfermedadid_enfermedadenf) FROM stdin;
1000	t	2025-11-10	Dieta especial suplementación	11	55
1001	t	2024-06-18	Dieta especial suplementación	12	55
1002	t	2025-10-02	Dieta especial suplementación	13	55
1003	t	2025-09-15	Dieta especial suplementación	14	55
1004	t	2025-08-20	Dieta especial suplementación	15	55
1005	t	2025-07-05	Dieta especial suplementación	16	55
1006	t	2025-09-28	Dieta especial suplementación	17	55
1007	t	2024-12-03	Dieta especial suplementación	18	55
1008	t	2022-11-11	Balsamo	21	66
\.


--
-- Data for Name: mascota_funcion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.mascota_funcion (id_mascota_funcion, nombre_mascota_funcion) FROM stdin;
1	Animal de Compañia
2	Apoyo
3	Asistencia
4	Condicion de calle
5	Deportivo
6	Detectores
7	Exhibicion
8	Guardia y Proteccion
9	Guia de ciegos
10	Rastreo
\.


--
-- Data for Name: mascota_identificador; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.mascota_identificador (id_mascota_identificador, nombre_mascota_identificador) FROM stdin;
1	Chip
2	Placa
3	Collar
4	Tatuaje
\.


--
-- Data for Name: mascota_llego; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.mascota_llego (id_mascota_llego, nombre_mascota_llego) FROM stdin;
1	Adopcion
2	Compra
3	Lo rescate de la calle
4	Nacio en casa
5	Nacio en la calle
6	Regalo
7	Vive en la calle
\.


--
-- Data for Name: mascota_patron_pelaje; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.mascota_patron_pelaje (id_mascota_patron, nombre_mascota_patron) FROM stdin;
1	Alambre
2	Corto
3	Doble capa
4	Duro
5	Lanoso
6	Largo
7	Pelaje nuevo
8	Sin pelo
9	Escamas
10	Criptismo
11	Aposematismo
12	Exhibición
13	Gris ceniza - cola roja
14	Predominante verda y cabeza amarillo azul o rojo
15	Cuerpo verde. Cabeza amarilla y hombros rojizos.
16	Verde y amarillo con marcas onduladas negras en nuca espalda y alas .
17	Gris predominantemente con mejillas naranjas y cresta eréctil.   
18	Colores base muy saturados a menudo con escamas negras en la parte superior.
19	Cuerpo marrón cocoa cabeza negra brillante pico y patas amarillo intenso .
\.


--
-- Data for Name: mascota_tipo; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.mascota_tipo (id_mascota_tipo, nombre_mascota_tipo) FROM stdin;
1	Mascota
2	Trabajo
3	Deportivo
4	Terapia
5	Exhibicion
\.


--
-- Data for Name: medicamento; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.medicamento (id_medicamento, numero_registro_medicamento, laboratorioid_laboratorio, productomid_productom, compuestoid_compuesto) FROM stdin;
1	Q-9059-004	1	1	1
2	Q-7692-103	4	2	2
3	Q-7692-104	4	3	3
4	Q-7692-112	4	4	4
5	Q-7692-135	4	5	5
6	Q-7692-136	4	6	5
7	Q-7692-137	4	7	5
8	Q-7692-140	4	8	9999999
9	Q-7692-141	4	9	9999999
10	Q-7692-145	4	10	6
11	Q-7542-015	10	11	7
12	Q-0454-075	15	12	124
13	Q-0454-096	15	13	11
14	Q-10230-001	20	14	122
15	Q-0131-008	21	15	14
16	Q-0131-094	21	16	14
17	Q-7048-013	23	17	15
18	Q-7701-097	25	18	139
19	Q-7701-133	25	19	18
20	Q-7701-138	25	20	19
21	Q-0425-005	28	21	106
22	Q-0036-262	31	22	141
23	Q-10155-002	32	23	114
24	Q-10279-018	34	24	133
25	Q-8006- 017 	36	25	30
26	Q-4196-228	50	26	31
27	Q-0666-016	54	27	32
28	Q-0666-042	54	28	33
29	Q-0666-065	54	29	9999999
30	Q-0666-073	54	30	34
31	Q-0666-088	54	31	35
32	Q-0666-139	54	32	119
33	Q-0666-143	54	33	38
34	Q-0666-054	55	34	39
35	Q-0180-021	56	35	40
36	Q-0180-034	56	36	8
37	Q-0180-090	56	37	41
38	Q-0180-099	56	38	42
39	Q-0666-074	56	39	43
40	Q-0790-113	81	40	9999999
41	Q-7821-026	86	41	44
42	Q-7827-224	86	42	45
43	Q-7827-326	86	43	45
44	Q-7827-475	86	44	112
45	Q-7827-478	86	45	47
46	Q-7827-486	86	46	48
47	Q-7827-537	86	47	49
48	Q-7827-540	86	48	49
49	Q-7827-594	86	49	50
50	Q-7827-112	86	50	51
51	Q-0895-082	86	51	52
52	Q-7827-556	86	52	53
53	Q-7827-563	86	53	12
54	Q-7827-565	86	54	128
55	Q-7827-567	86	55	132
56	Q-7827-114	86	56	113
57	Q-7025-014	91	57	60
58	Q-7025-027	91	58	61
59	Q-1069-191	93	59	9999999
60	Q-1069-220	93	60	63
61	Q-6642-036	95	61	64
62	Q-6642-064	95	62	65
63	Q-1190-029	102	63	66
64	Q-1190-030	102	64	67
65	Q-1190-035	102	65	68
66	Q-10345-003	106	66	60
67	Q-10345-004	106	67	69
68	Q-7405-002	106	68	70
69	Q-7405-004	106	67	69
70	Q-0296-062	112	69	71
71	Q-7833-202	118	70	4
72	Q-0895-092	121	71	72
73	Q-1317-005	122	72	15
74	Q-7405-013	128	73	73
75	Q-7090-032	141	74	74
76	Q-7090-087	141	75	75
77	Q-7090-099	141	76	131
78	Q-7090-109	141	77	109
79	Q-7090-126	141	78	80
80	Q-7090-071	141	79	115
81	Q-0580-029	147	80	60
82	Q-0040-026	149	81	84
83	Q-0040-037	149	82	126
84	Q-0040-053	149	83	71
85	Q-0040-063	149	84	88
86	Q-0040-064	149	85	89
87	Q-1196-104	152	86	12
88	Q-1196-110	152	589	90
89	Q-9059-004	1	821	9999999
90	Q-0970-002	2	88	9999999
91	Q-0970-011	2	89	9999999
92	Q-0970-014	2	90	9999999
93	Q-0970-019	2	91	9999999
94	Q-0970-025	2	92	9999999
95	Q-0970-084	2	93	9999999
96	Q-0970-085	2	94	9999999
97	Q-0970-088	2	95	9999999
98	Q-0970-106	2	96	9999999
99	Q-0024-044	3	97	9999999
100	Q-0024-045	3	98	9999999
101	Q-7692-103	4	2	9999999
102	Q-7692-104	4	3	9999999
103	Q-7692-112	4	4	9999999
104	Q-7692-113	4	99	9999999
105	Q-7692-135	4	5	9999999
106	Q-7692-136	4	6	9999999
107	Q-7692-137	4	7	9999999
108	Q-7692-140	4	8	9999999
109	Q-7692-141	4	9	9999999
110	Q-7692-145	4	10	9999999
111	Q-7692-116	4	100	9999999
112	Q-2792-021	4	101	9999999
113	Q-6089-016	5	102	9999999
114	Q-7679-011	6	100	9999999
115	Q-7679-037	6	104	9999999
116	Q-7679-066	6	105	9999999
117	Q-7330-046	7	106	9999999
118	Q-7654-098	8	107	9999999
119	Q-7654-103	8	108	9999999
120	Q-7654-106	8	109	9999999
121	Q-7654-107	8	110	9999999
122	Q-7654-108	8	111	9999999
123	Q-7654-109	8	112	9999999
124	Q-7654-110	8	113	9999999
125	Q-7654-111	8	114	9999999
126	Q-7654-062	9	115	9999999
127	Q-7542-015	10	11	9999999
128	Q-0615-083	11	116	9999999
129	Q-7425-070	12	117	9999999
130	Q-1181-014	13	118	9999999
131	Q-0104-121	14	119	9999999
132	Q-0104-122	14	120	9999999
133	Q-0104--123	14	121	9999999
134	Q-0104-124	14	122	9999999
135	Q-0104-128	14	123	9999999
136	Q-0104-130	14	124	9999999
137	Q-0104-135	14	125	9999999
138	Q-0104-144	14	126	9999999
139	Q-0104-146	14	127	9999999
140	Q-0104-148	14	128	9999999
141	Q-0104-150	14	129	9999999
142	Q-0104-151	14	130	9999999
143	Q-0104-152	14	131	9999999
144	Q-0104-156	14	132	9999999
145	Q-0104-171	14	133	9999999
146	Q-0104-172	14	134	9999999
147	Q-0104-181	14	135	9999999
148	Q-0104-190	14	136	9999999
149	Q-0104-193	14	137	9999999
150	Q-0104-123	14	664	9999999
151	Q-0104-134	14	138	9999999
152	Q-0104-147	14	139	9999999
153	Q-0104-149	14	140	9999999
154	Q-0104-162	14	141	9999999
155	Q-0104-163	14	142	9999999
156	Q-0104-174	14	143	9999999
157	Q-0454-103	15	144	9999999
158	Q-0454-120	15	145	9999999
159	Q-0454-099	15	146	9999999
160	Q-0454-109	15	147	9999999
161	Q-0454-033	15	148	9999999
162	Q-0454-056	15	149	9999999
163	Q-0454-073	15	150	9999999
164	Q-0454-074	15	151	9999999
165	Q-0454-075	15	12	9999999
166	Q-0454-085	15	152	9999999
167	Q-0454-096	15	13	9999999
168	Q-0454-116	15	153	9999999
169	Q-0454-94	15	154	9999999
170	Q-6407-191	16	155	9999999
171	Q-6497-206	17	156	9999999
172	Q-0803-005	18	157	9999999
173	Q-0171-105	19	158	9999999
174	Q-10230-001	20	14	9999999
175	Q-0131-143	21	159	9999999
176	Q-0131-006	21	160	9999999
177	Q-0131-008	21	15	9999999
178	Q-0131-039	21	161	9999999
179	Q-0131-064	21	162	9999999
180	Q-0131-066	21	163	9999999
181	Q-0131-067	21	164	9999999
182	Q-0131-069	21	165	9999999
183	Q-0131-092	21	166	9999999
184	Q-0131-094	21	16	9999999
185	Q-0131-095	21	167	9999999
186	Q-0131-142	21	168	9999999
187	Q-6407-133	22	169	9999999
188	Q-7048-013	23	17	9999999
189	Q-7048-011	23	170	9999999
190	Q-7048-043	23	171	9999999
191	Q-1069-222	23	172	9999999
192	Q-7048-021	23	173	9999999
193	Q-7048-054	23	174	9999999
194	Q-7048-063	23	175	9999999
195	Q-7048-068	23	176	9999999
196	Q-7048-084	23	177	9999999
197	Q-0800-001	24	178	9999999
198	Q-0800-002	24	179	9999999
199	Q-7701-084	25	180	9999999
200	Q-7701-097	25	18	9999999
201	Q-7701-133	25	19	9999999
202	Q-7701-138	25	181	9999999
203	Q-7425-007	26	182	9999999
204	Q-0694-030	27	183	9999999
205	Q-0425-005	28	21	9999999
206	Q-0425-040	28	661	9999999
207	Q-0036-237	29	184	9999999
208	Q-0036-241	30	185	9999999
209	Q-0036-006	30	186	9999999
210	Q-0036-126	30	187	9999999
211	Q-0036-175	30	188	9999999
212	Q-0036-187	30	189	9999999
213	Q-0036-245	30	190	9999999
214	Q-0036-320	30	191	9999999
215	Q-0036-003	31	192	9999999
216	Q-0036-040	31	193	9999999
217	Q-0036-100	31	194	9999999
218	Q-0036-184	31	195	9999999
219	Q-0036-251	31	196	9999999
220	Q-0036-258	31	197	9999999
221	Q-0036-262	31	22	9999999
222	Q-0036-352	31	198	9999999
223	Q-0036-033	31	199	9999999
224	Q-10155-001	32	200	9999999
225	Q-10155-002	32	23	9999999
226	Q-6759-041	33	201	9999999
227	Q-6759-055	33	202	9999999
228	Q-6759-057	33	203	9999999
229	Q-6759-059	33	204	9999999
230	Q-6759-074	33	205	9999999
231	Q-6759-078	33	206	9999999
232	Q-6759-079	33	207	9999999
233	Q-6759-080	33	208	9999999
234	Q-6759-086	33	209	9999999
235	Q-10279-018	34	24	9999999
236	Q-0508-076	35	210	9999999
237	Q-8006- 017 	36	25	9999999
238	Q-8006-014  	36	211	9999999
239	Q-8006-048	36	212	9999999
240	Q-0715-181	37	213	9999999
241	Q-0715-195	37	214	9999999
242	Q-0715-166	37	215	9999999
243	Q-0715-203	37	216	9999999
244	Q-0715-243	37	217	9999999
245	Q-0790-034	38	218	9999999
246	Q-7792-007	39	219	9999999
247	Q-7792-024	39	220	9999999
248	Q-7792-031	39	221	9999999
249	Q-7792-034	39	222	9999999
250	Q-7792-057	39	223	9999999
251	Q-7792-061	39	224	9999999
252	Q-7792-062	39	225	9999999
253	Q-7792-065	39	226	9999999
254	Q-7792-066	39	227	9999999
255	Q-7792-067	39	228	9999999
256	Q-7795-063	39	229	9999999
257	Q-0953-069	42	230	9999999
258	Q-9503-066	42	231	9999999
259	Q-0953-016	42	232	9999999
260	Q-0953-014	42	233	9999999
261	Q-0953-021	42	234	9999999
262	Q-0953-022	42	235	9999999
263	Q-0953-058	42	236	9999999
264	Q-0953-059	42	237	9999999
265	Q-0060-027	43	238	9999999
266	Q-0060-032	43	239	9999999
267	Q-0060-0037	43	240	9999999
268	Q-0060-0052	43	241	9999999
269	Q-0060-031	43	242	9999999
270	Q-0060-044	43	243	9999999
271	Q-0060-095	43	244	9999999
272	Q-0060-052	43	241	9999999
273	Q-0060-059	43	245	9999999
274	Q-0060-051	43	246	9999999
275	Q-0060-106	43	247	9999999
276	Q-0835-141	44	248	9999999
277	Q-0835-142	44	249	9999999
278	Q-0835-143	44	250	9999999
279	Q-0835-144	44	251	9999999
280	Q-0835-145	44	252	9999999
281	Q-0835-146	44	253	9999999
282	Q-0835-147	44	254	9999999
283	Q-0835-148	44	255	9999999
284	Q-0835-152	44	256	9999999
285	Q-0835-153	44	257	9999999
286	Q-0835-154	44	258	9999999
287	Q-0835-155	44	259	9999999
288	Q-0835-008	45	260	9999999
289	Q-0835-034	45	261	9999999
290	Q-0835-064	45	262	9999999
291	Q-0835-099	45	263	9999999
292	Q-0835-100	45	264	9999999
293	Q-0835-128	45	265	9999999
294	Q-0835-129	45	266	9999999
295	Q-0835-130	45	267	9999999
296	Q-0835-131 	45	268	9999999
297	Q-0835-132	45	269	9999999
298	Q-0835-136	45	270	9999999
299	Q-0835-137	45	271	9999999
300	Q-0835-139	45	272	9999999
301	Q-0835-140	45	273	9999999
302	Q-0835-151	45	274	9999999
303	Q-3574-050	46	275	9999999
304	Q-1167-004	47	276	9999999
305	Q-1167-060	47	277	9999999
306	Q-1167-063	47	278	9999999
307	Q-1167-068	47	279	9999999
308	Q-1167-078	47	280	9999999
309	Q-1167-2020	47	281	9999999
310	Q-7290-042	48	282	9999999
311	Q-7290-044	48	283	9999999
312	Q-7290-048	48	284	9999999
313	Q-10832-027	49	285	9999999
314	Q-10832-030	49	286	9999999
315	Q-4196-017	50	287	9999999
316	Q-4196-134	50	288	9999999
317	Q-4196-159	50	289	9999999
318	Q-4196-239	50	290	9999999
319	Q-4196-052	50	291	9999999
320	Q-4196-144	50	292	9999999
321	Q-4196-164	50	293	9999999
322	Q-4196-193	50	294	9999999
323	Q-4196-212	50	295	9999999
324	Q-4196-215	50	296	9999999
325	Q-4196-229	50	297	9999999
326	Q-4196-265	50	298	9999999
327	Q-4196-268	50	299	9999999
328	Q-4196-224	50	300	9999999
329	Q-4196-269	50	301	9999999
330	Q-4196-207	50	302	9999999
331	Q-4196-220	50	303	9999999
332	Q-4196-228	50	26	9999999
333	Q-4196-248	50	304	9999999
334	Q-4196-281	50	305	9999999
335	Q-1085-021	51	306	9999999
336	Q-1085-061	51	307	9999999
337	Q-1085-066	51	308	9999999
338	Q-1085-068	51	309	9999999
339	Q-1085-001	52	310	9999999
340	Q-1085-003	52	311	9999999
341	Q-1085-008	52	312	9999999
342	Q-1085-010	52	313	9999999
343	Q-1085-013	52	314	9999999
344	Q-1085-026	52	315	9999999
345	Q-1085-028	52	316	9999999
346	Q-1085-031	52	317	9999999
347	Q-1085-037	52	318	9999999
348	Q-1085-040	52	319	9999999
349	Q-1085-041	52	320	9999999
350	Q-1085-052	52	321	9999999
351	Q-1085-053	52	322	9999999
352	Q-1085-054	52	323	9999999
353	Q-1085-055	52	324	9999999
354	Q-1085-056	52	325	9999999
355	Q-1085-038	53	326	9999999
356	Q-1085-057	53	327	9999999
357	Q-0666-016	54	27	9999999
358	Q-0666-084	54	35	9999999
359	Q-0666-024	54	328	9999999
360	Q-0666-027	54	329	9999999
361	Q-0666-035	54	330	9999999
362	Q-0666-025	54	331	9999999
363	Q-0666-028	54	332	9999999
364	Q-0666-038	54	333	9999999
365	Q-0666-039	54	334	9999999
366	Q-0666-042	54	28	9999999
367	Q-0666-050	54	335	9999999
368	Q-0666-065	54	29	9999999
369	Q-0666-071	54	541	9999999
370	Q-0666-073	54	30	9999999
371	Q-0666-088	54	31	9999999
372	Q-0666-138	54	336	9999999
373	Q-0666-139	54	32	9999999
374	Q-0666-143	54	33	9999999
375	Q-0666-054	55	337	9999999
376	Q-0180-011	56	338	9999999
377	Q-0180-021	56	35	9999999
378	Q-0180-034	56	36	9999999
379	Q-0180-041	56	31	9999999
380	Q-0180-052	56	339	9999999
381	Q-0180-090	56	37	9999999
382	Q-0180-099	56	38	9999999
383	Q-0666-074	56	39	9999999
384	Q-0666-090	56	37	9999999
385	Q-0666-099	56	38	9999999
386	Q-0666-116	56	340	9999999
387	Q-7497-009	57	341	9999999
388	Q-7124-063	58	342	9999999
389	Q-0273-012	59	343	9999999
390	Q-0273-013	59	344	9999999
391	Q-0273-138	59	345	9999999
392	Q-0273-166	59	346	9999999
393	Q-0273-216	59	347	9999999
394	Q-0694-035	59	348	9999999
395	Q-0273-069	59	349	9999999
396	Q-0273-077	59	350	9999999
397	Q-0273-104	59	351	9999999
398	Q-0273-105	59	352	9999999
399	Q-0273-149	59	353	9999999
400	Q-0480-032	60	354	9999999
401	Q-0480-033	60	355	9999999
402	Q-0480-034	60	356	9999999
403	Q-0480-044	60	198	9999999
404	Q-1206-013	61	357	9999999
405	Q-0789-024	62	358	9999999
406	Q-0992-004	63	359	9999999
407	Q-0820-008	64	360	9999999
408	Q-0820-018	64	361	9999999
409	Q-0820-020	64	362	9999999
410	Q-0820-030	64	363	9999999
411	Q-0820-068	64	364	9999999
412	Q-0820-069	64	365	9999999
413	Q-0820-056	64	366	9999999
414	Q-0820-046	64	367	9999999
415	Q-0820-001	64	368	9999999
416	Q-0964-033	67	662	9999999
417	Q-0964-043	67	369	9999999
418	Q-0964-048	67	370	9999999
419	Q-0964-067	67	662	9999999
420	Q-0964-016	68	371	9999999
421	Q-0964-026	68	372	9999999
422	Q-0209-001	69	373	9999999
423	Q-0209-020	69	374	9999999
424	Q-0209-119	69	375	9999999
425	Q-0449-0024	70	376	9999999
426	Q-0449-025	70	377	9999999
427	Q-0449-042	70	378	9999999
428	Q-0449-075	70	379	9999999
429	Q-0449-085	70	380	9999999
430	Q-0449-153	70	381	9999999
431	Q-0449-163	70	382	9999999
432	Q-0449-175	70	383	9999999
433	Q-0449-176	70	384	9999999
434	Q-0449-178	70	385	9999999
435	Q-0449-179	70	386	9999999
436	Q-0449-181	70	387	9999999
437	Q-0449-198	70	388	9999999
438	Q-0449-214	70	389	9999999
439	Q-0449-243	70	390	9999999
440	Q-0449-284	70	391	9999999
441	Q-0449-287	70	392	9999999
442	Q-0449-297	70	393	9999999
443	Q-0449-298	70	394	9999999
444	Q-0449-307	70	395	9999999
445	Q-0449-312	70	396	9999999
446	Q-0449-313	70	397	9999999
447	Q-0449-314	70	398	9999999
448	Q-0449-316	70	399	9999999
449	Q-0449-324	70	400	9999999
450	Q-0449-328	70	401	9999999
451	Q-0835-177	70	402	9999999
452	Q-0835-182	70	403	9999999
453	Q-0449-138	70	404	9999999
454	Q-0449-146	70	405	9999999
455	Q-0449-329	70	406	9999999
456	Q-0519-013	71	407	9999999
457	Q-0519-039	71	408	9999999
458	Q-0519-064	71	409	9999999
459	Q+6792-016	72	410	9999999
460	Q-6792-044	72	411	9999999
461	Q-0666-033	72	412	9999999
462	Q-7935-055	74	413	9999999
463	Q-1003-003	74	414	9999999
464	Q-1003-010	74	415	9999999
465	Q-1003-006	75	416	9999999
466	Q-1003-018	75	417	9999999
467	Q-1003-021	76	418	9999999
468	Q-7965-095	77	419	9999999
469	Q-0508-001	78	420	9999999
470	Q-0508-004	78	421	9999999
471	Q-0508-025	78	422	9999999
472	Q-0060-033	80	423	9999999
473	Q-7827-024	80	424	9999999
474	Q-0790-002	81	425	9999999
475	Q-0790-027	81	426	9999999
476	Q-0790-028	81	427	9999999
477	Q-0790-038	81	428	9999999
478	Q-0790-049	81	429	9999999
479	Q-0790-064	81	430	9999999
480	Q-0790-065	81	431	9999999
481	Q-0790-072	81	432	9999999
482	Q-0790-078	81	433	9999999
483	Q-0790-079	81	434	9999999
484	Q-0790-101	81	435	9999999
485	Q-0790-103	81	436	9999999
486	Q-0790-107	81	437	9999999
487	Q-0790-108	81	438	9999999
488	Q-0790-109	81	439	9999999
489	Q-0790-110	81	440	9999999
490	Q-0790-111	81	441	9999999
491	Q-0790-113	81	40	9999999
492	Q-0790-118	81	443	9999999
493	Q-0790-125	81	444	9999999
494	Q-0790-135	81	445	9999999
495	Q-0790-165	81	446	9999999
496	Q-0790-144	81	447	9999999
497	Q-0790-023	82	448	9999999
498	Q-0790-146	82	446	9999999
499	Q-0790-148	82	449	9999999
500	Q-0790-151	82	450	9999999
501	Q-0790-153	82	451	9999999
502	Q-0709-001	82	452	9999999
503	Q-0790-004	82	453	9999999
504	Q-0790-006	82	454	9999999
505	Q-0790-007	82	455	9999999
506	Q-0790-009	82	456	9999999
507	Q-0790-010	82	457	9999999
508	Q-0790-014	82	458	9999999
509	Q-0790-015	82	459	9999999
510	Q-0790-021	82	460	9999999
511	Q-0790-067	82	461	9999999
512	Q-0790-086	82	462	9999999
513	Q-0790-089	82	463	9999999
514	Q-0790-091	82	464	9999999
515	Q-0790-112	82	465	9999999
516	Q-0790-114	82	466	9999999
517	Q-0790-121	82	467	9999999
518	Q-0790-124	82	468	9999999
519	Q-0572-033	83	469	9999999
520	Q-0666-040	83	470	9999999
521	Q-0572-003	83	471	9999999
522	Q-0070-018	84	472	9999999
523	Q-0070-055	84	473	9999999
524	Q-0666-036	84	847	9999999
525	Q-0070-075	84	675	9999999
526	Q-0070-088	84	689	9999999
527	Q-7827-617	85	845	9999999
528	Q-7827-618	85	844	9999999
529	Q-7827-619	85	843	9999999
530	Q-7827-620	85	846	9999999
531	Q-1069-122	85	597	9999999
532	Q-1069-008	85	840	9999999
533	Q-0104-173	85	543	9999999
534	Q-7833-185	85	688	9999999
535	Q-7827-074	85	794	9999999
536	Q-7827-135	85	613	9999999
537	Q-7827-173	85	572	9999999
538	Q-7827-184	85	714	9999999
539	Q-0104-189	86	553	9999999
540	Q-7821-026	86	41	9999999
541	Q-7827-100	86	748	9999999
542	Q-7827-131	86	900	9999999
543	Q-7827-149	86	900	9999999
544	Q-7827-176	86	630	9999999
545	Q-7827-211	86	702	9999999
546	Q-7827-224	86	42	9999999
547	Q-7827-233	86	698	9999999
548	Q-7827-326	86	43	9999999
549	Q-7827-337	86	566	9999999
550	Q-7827-339	86	586	9999999
551	Q-7827-340	86	587	9999999
552	Q-7827-353	86	789	9999999
553	Q-7827-355	86	790	9999999
554	Q-7827-358	86	919	9999999
555	Q-7827-364	86	791	9999999
556	Q-7827-376	86	687	9999999
557	Q-7827-429	86	716	9999999
558	Q-7827-436	86	515	9999999
559	Q-7827-454	86	723	9999999
560	Q-7827-458	86	723	9999999
561	Q-7827-459	86	723	9999999
562	Q-7827-460	86	723	9999999
563	Q-7827-461	86	527	9999999
564	Q-7827-462	86	615	9999999
565	Q-7827-463	86	614	9999999
566	Q-7827-468	86	837	9999999
567	Q-7827-469	86	834	9999999
568	Q-7827-470	86	726	9999999
569	Q-7827-471	86	725	9999999
570	Q-7827-472	86	727	9999999
571	Q-7827-473	86	728	9999999
572	Q-7827-475	86	44	9999999
573	Q-7827-478	86	45	9999999
574	Q-7827-483	86	628	9999999
575	Q-7827-486	86	46	9999999
576	Q-7827-487	86	629	9999999
577	Q-7827-537	86	47	9999999
578	Q-7827-538	86	47	9999999
579	Q-7827-540	86	48	9999999
580	Q7827-573	86	514	9999999
581	Q-7827-591	86	750	9999999
582	Q-7827-592	86	749	9999999
583	Q-7827-594	86	49	9999999
584	Q-7827-597	86	894	9999999
585	Q-7827-112	86	50	9999999
586	Q-0895-082	86	51	9999999
587	Q-7827-003	86	550	9999999
588	Q-7827-031	86	747	9999999
589	Q-7827-183	86	570	9999999
590	Q-7827-276	86	858	9999999
591	Q-7827-556	86	52	9999999
592	Q-7827-563	86	53	9999999
593	Q-7827-565	86	54	9999999
594	Q-7827-567	86	55	9999999
595	Q-7827-626	86	533	9999999
596	Q-7827-627	86	532	9999999
597	Q-7827-114	86	56	9999999
598	Q-7827-111	86	901	9999999
599	Q-7827-110	86	612	9999999
600	Q-7827-155	86	927	9999999
601	Q-7827-165	86	793	9999999
602	Q-7827-447	86	682	9999999
603	Q-7827-455	86	632	9999999
604	Q-7827-285	86	780	9999999
605	Q-7827-286	86	889	9999999
606	Q-7827-144	86	833	9999999
607	Q-7827-360	86	819	9999999
608	Q-7827-018	86	669	9999999
609	Q-7827-200	86	565	9999999
610	Q-7827-389	86	599	9999999
611	Q-7827-385	86	896	9999999
612	Q-7827-502	86	534	9999999
613	Q-7827-523	86	563	9999999
614	Q-7827-498	86	717	9999999
615	Q-7827-063	86	706	9999999
616	Q-7827-036	86	825	9999999
617	Q-7827-073	86	769	9999999
618	Q-7827-193	86	574	9999999
619	Q-7827-096	86	778	9999999
620	Q-7827-452	86	722	9999999
621	Q-7827-156	86	670	9999999
622	Q-7827-149	86	900	9999999
623	Q-7827-217	86	42	9999999
624	Q-7827-176	86	630	9999999
625	Q-7827-684	86	528	9999999
626	Q-7827-685	86	529	9999999
627	Q-0012-001	87	909	9999999
628	Q-0029-001	88	525	9999999
629	Q-7558-029	89	744	9999999
630	Q-7558-032	89	905	9999999
631	Q-6066-014	90	497	9999999
632	Q-6066-045	90	856	9999999
633	Q-6066-046	90	857	9999999
634	Q-6066-003	90	655	9999999
635	Q-6066-005	90	863	9999999
636	Q-6066-007	90	655	9999999
637	Q-6066-012	90	497	9999999
638	Q-6066-034	90	865	9999999
639	Q-7025-014	91	57	9999999
640	Q-7025-027	91	58	9999999
641	Q-7025-079	91	643	9999999
642	Q-1069-064	92	584	9999999
643	Q-1069-016	93	708	9999999
644	Q-1069-022	93	892	9999999
645	Q-1069-092	93	539	9999999
646	Q-1069-191	93	59	9999999
647	Q-1069-220	93	60	9999999
648	Q-1069-006	92	814	9999999
649	Q-1069-012	92	763	9999999
650	Q-1069-023	92	815	9999999
651	Q-1069-115	92	606	9999999
652	Q-1069-137	92	647	9999999
653	Q-1069-136	92	648	9999999
654	Q-1069-161	92	746	9999999
655	Q-1069-010	92	738	9999999
656	Q-1069-015	92	521	9999999
657	Q-6642-074	95	782	9999999
658	 Q-6642-097	95	611	9999999
659	Q-6642-013	95	652	9999999
660	Q-6642-014	95	864	9999999
661	Q-6642-015	95	862	9999999
662	Q-6642-028	95	690	9999999
663	Q-6642-036	95	61	9999999
664	Q-6642-037	95	650	9999999
665	Q-6642-040	95	703	9999999
666	Q-6642-046	95	640	9999999
667	Q-6642-048	95	641	9999999
668	Q-6642-050	95	764	9999999
669	Q-6642-054	95	660	9999999
670	Q-6642-055	95	592	9999999
671	Q-6642-056	95	593	9999999
672	Q-6642-060	95	659	9999999
673	Q-6642-061	95	594	9999999
674	Q-6642-062	95	671	9999999
675	Q-6642-063	95	765	9999999
676	Q-6642-064	95	62	9999999
677	Q-6642-068	95	743	9999999
678	Q-6642-077	95	935	9999999
679	Q-6642-086	95	611	9999999
680	Q-6642-087	95	651	9999999
681	Q-6642-093	95	542	9999999
682	Q-6642-096	95	658	9999999
683	Q-6642-097	95	839	9999999
684	Q-6642-101	95	783	9999999
685	Q-6642-102	95	784	9999999
686	Q-6642-O74	95	782	9999999
687	Q-6642-067	95	807	9999999
688	Q-1163-012	96	697	9999999
689	Q-1163-001	96	736	9999999
690	Q-2083-039	97	739	9999999
691	Q-2083-154	97	547	9999999
692	Q-2083-101	97	686	9999999
693	Q-6930-003	98	745	9999999
694	Q-6930-004	98	638	9999999
695	Q-6930-005	98	500	9999999
696	Q-7300-017	99	772	9999999
697	Q-7300-018	99	766	9999999
698	Q-7300-026	100	774	9999999
699	Q-0656-009	101	931	9999999
700	Q-1190- 041	102	223	9999999
701	Q-1190-010	102	877	9999999
702	Q-1190-014	102	571	9999999
703	Q-1190-024	102	786	9999999
704	Q-1190-025	102	899	9999999
705	Q-1190-029	102	63	9999999
706	Q-1190-030	102	64	9999999
707	Q-1190-033	102	578	9999999
708	Q-1190-034	102	788	9999999
709	Q-1190-035	102	65	9999999
710	Q-1190-036	102	694	9999999
711	Q-1190-056	102	740	9999999
712	Q-1190-057	102	741	9999999
713	Q-1190-092	102	603	9999999
714	Q-1190-094	102	567	9999999
715	Q-1190-94	102	569	9999999
716	Q-1190-026	102	602	9999999
717	Q-1190-022	103	907	9999999
718	Q-1190-005	104	796	9999999
719	Q-1190-008	104	496	9999999
720	Q-1190-009	104	568	9999999
721	Q-1190-039	104	576	9999999
722	Q-10345-003	106	66	9999999
723	Q-10345-004	106	67	9999999
724	Q-7405-002	106	68	9999999
725	Q-7405-003	106	564	9999999
726	Q-7405-004	106	67	9999999
727	Q-10958-005	107	824	9999999
728	Q-2132-010	108	817	9999999
729	Q-2132-011	108	816	9999999
730	Q-2132-025	108	779	9999999
731	Q-2132-029	108	511	9999999
732	Q-2132-033	108	666	9999999
733	Q-2132-035	108	665	9999999
734	Q-2132-024	108	498	9999999
735	Q-2132-026	108	490	9999999
736	Q-7750-070	109	940	9999999
737	Q-7750-031	110	756	9999999
738	Q-7750-096	110	852	9999999
739	Q-7750-105	110	757	9999999
740	Q-7750-106	110	588	9999999
741	Q-7750-049	110	558	9999999
742	Q-0296-001	111	918	9999999
743	Q-0296-053	111	678	9999999
744	Q-0296-065	111	512	9999999
745	Q-0296-077	111	695	9999999
746	Q-0296-062	112	69	9999999
747	Q-0296-089	112	679	9999999
748	Q-0021-123	113	804	9999999
749	Q-0021-005	113	831	9999999
750	Q-0021-007	113	805	9999999
751	Q-0021-119	114	775	9999999
752	Q-2782-021	115	810	9999999
753	Q-2782-019	115	808	9999999
754	Q-2782-122	115	809	9999999
755	Q-7972-171	116	634	9999999
756	Q-7972-174	117	785	9999999
757	Q-0972-187	117	898	9999999
758	Q-7972-050	117	616	9999999
759	Q-7972-137	117	518	9999999
760	Q-7972-138	117	674	9999999
761	Q-7972-166	117	535	9999999
762	 Q-7972-045	117	524	9999999
763	 Q-7972-079	117	760	9999999
764	 Q-7972-08	117	758	9999999
765	 Q-7972-080	117	759	9999999
766	 Q-7972-088	117	762	9999999
767	 Q-7972-107	117	696	9999999
768	 Q-7972-109	117	604	9999999
769	 Q-7972-115	117	853	9999999
770	 Q-7972-125	117	822	9999999
771	Q-7935-013	117	759	9999999
772	Q-7935-079	117	760	9999999
773	Q-7935-081	117	758	9999999
774	Q-7972-004	117	870	9999999
775	Q-7972-005	117	903	9999999
776	Q-7972-011	117	823	9999999
777	Q-7972-017	117	637	9999999
778	Q-7972018	117	575	9999999
779	Q-7972-024	117	885	9999999
780	Q-7972-032	117	830	9999999
781	Q-7972-033	117	548	9999999
782	Q-7972-035	117	618	9999999
783	Q-7972-037	117	617	9999999
784	Q-7972-059	117	554	9999999
785	Q-7972-060	117	546	9999999
786	Q-7972-070	117	555	9999999
787	Q-7972-071	117	771	9999999
788	Q-7972-073	117	770	9999999
789	Q-7972-074	117	601	9999999
790	Q-7972-084	117	556	9999999
791	Q-7972-086	117	890	9999999
792	Q-7972-089	117	761	9999999
793	Q-7972-104	117	734	9999999
794	Q-7972-105	117	842	9999999
795	Q-7972-110	117	841	9999999
796	Q-7972-118	117	854	9999999
797	Q-7972-119	117	600	9999999
798	Q-7972-120	117	557	9999999
799	Q-7972-153	117	699	9999999
800	Q-7972-170	117	633	9999999
801	Q-7972-189	117	619	9999999
802	Q-7972-193	117	598	9999999
803	Q-7972-210	117	700	9999999
804	Q-7972-211	117	724	9999999
805	Q-7972-100	117	719	9999999
806	Q-7972-229	117	562	9999999
807	Q-7292-021	117	923	9999999
808	Q-7972-046	117	523	9999999
809	Q-7833-009	118	882	9999999
810	Q-7833-013	118	510	9999999
811	Q-7833-016	118	883	9999999
812	Q-7833-039	118	672	9999999
813	Q-7833-047	118	691	9999999
814	Q-7833-099	118	838	9999999
815	Q-7833-126	118	591	9999999
816	Q-7833-148	118	826	9999999
817	Q-7833-165	118	880	9999999
818	Q-7833-181	118	683	9999999
819	Q-7833-202	118	70	9999999
820	Q-7833-208	118	812	9999999
821	Q-7833-211	118	859	9999999
822	Q-7833-216	118	516	9999999
823	Q-7833-217	118	516	9999999
824	Q-7833-225	118	924	9999999
825	Q-7833-251	118	683	9999999
826	Q-7833-265	118	811	9999999
827	Q-7833-266	118	827	9999999
828	Q-7833-337	118	925	9999999
829	Q-7833-364	118	869	9999999
830	Q-7833-377	118	861	9999999
831	Q-7833-304	118	755	9999999
832	Q-7833-284	118	707	9999999
833	Q-7833-267	118	828	9999999
834	Q-7833-144	118	832	9999999
835	Q-7833-116	118	813	9999999
836	Q-7833-256	118	879	9999999
837	Q-7833-341	118	580	9999999
838	Q-7833-342	118	684	9999999
839	Q-7833-354	118	729	9999999
840	Q-7833-355	118	730	9999999
841	Q-7833-356	118	731	9999999
842	Q-7833-360	118	673	9999999
843	Q-7833-302	118	754	9999999
844	Q-7833-291	118	545	9999999
845	Q-7833-299	118	579	9999999
846	Q-7833-292	118	860	9999999
847	Q-0895-087	119	836	9999999
848	Q-0895-088	119	938	9999999
849	Q-0895-068	120	639	9999999
850	Q-0895-019	121	507	9999999
851	Q-0895-046	121	872	9999999
852	Q-0895-053	121	636	9999999
853	Q-0895-064	121	875	9999999
854	Q-0895-083	121	803	9999999
855	Q-0895-084	121	709	9999999
856	Q-0895-086	121	508	9999999
857	Q-0895-091	121	635	9999999
858	Q-0895-092	121	71	9999999
859	Q-0895-111	121	938	9999999
860	Q-1317-017	122	538	9999999
861	Q-1317-005	122	72	9999999
862	Q-1317-030	122	799	9999999
863	Q-1317-031	122	540	9999999
864	Q-1317-033	122	583	9999999
865	Q-7607-003	123	709	9999999
866	Q-7607-019	123	531	9999999
867	Q-7607-022	123	938	9999999
868	Q-5918-022	124	851	9999999
869	Q-5918-025	124	848	9999999
870	Q-5918-027	124	850	9999999
871	Q-5918-034	124	849	9999999
872	Q-5918-041	124	506	9999999
873	Q-5918-053	124	878	9999999
874	Q-5918-063	124	624	9999999
875	Q-5918-071	124	573	9999999
876	Q-5918-098	124	797	9999999
877	Q-5918-108	124	522	9999999
878	Q-5918-036	124	499	9999999
879	Q-5918-010	124	549	9999999
880	Q-5918-060	124	705	9999999
881	Q-7890-017	125	502	9999999
882	Q-7890-019	125	681	9999999
883	Q-7890-021	125	544	9999999
884	Q-7890-022	125	544	9999999
885	Q-7890-028	125	653	9999999
886	Q-7890-030	125	906	9999999
887	Q-7890-034	125	781	9999999
888	Q-7890-036	125	781	9999999
889	Q-7890-040	125	781	9999999
890	Q-7890-041	125	595	9999999
891	Q-7890-042	125	692	9999999
892	Q-7890-044	125	625	9999999
893	Q-7890-045	125	519	9999999
894	Q-7890-047	125	752	9999999
895	Q-0524-020	126	621	9999999
896	Q-0524-004	126	623	9999999
897	Q-0524-074	126	646	9999999
898	Q-0524-081	126	645	9999999
899	Q-0524-084	126	644	9999999
900	Q-0524-099	126	712	9999999
901	Q-0524-106	126	768	9999999
902	Q-1185-054	127	536	9999999
903	Q-1185-060	127	505	9999999
904	Q-1185-059	127	504	9999999
905	Q-1185-016	127	620	9999999
906	Q-7405-013	128	73	9999999
907	Q-0146-005	129	868	9999999
908	Q-7503-003	130	871	9999999
909	Q-7503-010	130	888	9999999
910	Q-7503-030	130	887	9999999
911	Q-7503-034	130	537	9999999
912	Q-7503-045	130	501	9999999
913	Q-7503-074	130	855	9999999
914	Q-7503-083	130	720	9999999
915	Q-10575-009	131	517	9999999
916	Q-10575-014	131	649	9999999
917	Q-10575-015	131	798	9999999
918	Q-10169-033	132	801	9999999
919	Q-10688-011	133	928	9999999
920	Q-10688-010	133	776	9999999
921	Q-10688-001	133	513	9999999
922	Q-0088-131	134	513	9999999
923	Q-0088-097	134	912	9999999
924	Q-0088-120	134	753	9999999
925	Q-0088-121	134	914	9999999
926	Q-0088-123	134	710	9999999
927	Q-0088-127	134	910	9999999
928	Q-0088-019	134	605	9999999
929	Q-0088-023	134	751	9999999
930	Q-0088-056	134	917	9999999
931	Q-0088-002	134	911	9999999
932	Q-0088-088	134	914	9999999
933	Q-0088-096	134	913	9999999
934	Q-10125-002	135	800	9999999
935	Q-10125-005	135	800	9999999
936	Q-10125-006	135	930	9999999
937	Q-10125-020	136	800	9999999
938	Q-10125-028	136	800	9999999
939	Q-0616-046	137	800	9999999
940	Q-0616-009	138	704	9999999
941	Q-0616-013	138	713	9999999
942	Q-0616-022	138	818	9999999
943	Q-0616-078	138	654	9999999
944	Q-0616-081	138	934	9999999
945	Q-0616-091	138	915	9999999
946	Q-0616-090	138	916	9999999
947	Q-0616/047	139	626	9999999
948	Q-0016-004	140	685	9999999
949	Q-0016-039	140	718	9999999
950	Q-7090-018	141	590	9999999
951	Q-7090-022	141	893	9999999
952	Q-7090-032	141	74	9999999
953	Q-7090-087	141	75	9999999
954	Q-7090-099	141	76	9999999
955	Q-7090-109	141	77	9999999
956	Q-7090-126	141	78	9999999
957	Q-7090-039	141	590	9999999
958	Q-7090-094	141	677	9999999
959	Q-7090-071	141	79	9999999
960	Q-11001-013	142	904	9999999
961	Q-1149-011	143	802	9999999
962	Q-0042-061	144	876	9999999
963	Q-0042-394	144	742	9999999
964	Q-0042-434	144	551	9999999
965	Q-0042-437	144	721	9999999
966	Q-0042-496	144	582	9999999
967	Q-0042-499	144	582	9999999
968	Q-0042-024	145	509	9999999
969	Q-0042-306	145	937	9999999
970	Q-0042-333	145	866	9999999
971	Q-0042-424	145	676	9999999
972	Q-0042-432	145	552	9999999
973	Q-0042-185	145	897	9999999
974	Q-042-059	145	920	9999999
975	Q-10086-010	146	926	9999999
976	Q-10086-023	146	922	9999999
977	Q-0580-029	147	80	9999999
978	Q-0040-057	148	609	9999999
979	Q-0040-029	148	581	9999999
980	Q-0040-008	149	908	9999999
981	Q-0040-026	149	773	9999999
982	Q-0040-037	149	82	9999999
983	Q-0040-053	149	83	9999999
984	Q-0040-063	149	84	9999999
985	Q-0040-064	149	85	9999999
986	Q-10854-018	150	932	9999999
987	Q-10854-019	150	933	9999999
988	Q-10854-024	150	680	9999999
989	Q-0056-013	151	608	9999999
990	Q-0056-018	151	526	9999999
991	Q-0056-047	151	921	9999999
992	Q-0056-055	151	886	9999999
993	Q-0056-060	151	657	9999999
994	Q-1196-104	152	86	9999999
995	Q-1196-110	152	589	9999999
996	Q-0273-066	152	560	9999999
997	Q-1177-004	153	806	9999999
998	Q-1177-012	153	939	9999999
999	Q-0223-006	154	474	136
1000	Q-0223-003	154	475	92
1001	Q-0104-191	14	476	121
1002	Q-7378-056	22	477	93
1003	Q-9642-010	155	478	47
1004	Q-7792-010	40	479	12
1005	Q-0666-063	54	480	130
1006	Q-0449-104	70	481	94
1007	Q-0449-166	70	482	95
1008	Q-0706-032	79	483	63
1009	Q-0706-033	79	484	96
1010	Q-0706-034	79	485	97
1011	Q-0706-035	79	486	98
1012	Q-0790-040	79	487	121
1013	Q-1069-154	93	488	89
1014	Q-1069-154	92	489	118
1015	Q-2132-026	108	490	107
1016	Q-7972-111	116	491	12
1017	Q-7833-310	118	492	103
1018	Q-7833-222	118	493	104
1019	Q-0666-063	54	480	130
1020	Q-0449-286	70	494	12
1021	Q-1182-003	157	495	105
\.


--
-- Data for Name: metodo_pago; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.metodo_pago (id_metodo_pago, nombre_metodo_pago, visible_para_cliente) FROM stdin;
2	Tarjeta de Débito	t
3	Tarjeta de Crédito	t
1	Efectivo	t
\.


--
-- Data for Name: municipio; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.municipio (id_municipio, municipio) FROM stdin;
15106	Toluca
15001	Acambay De Ruiz Castaneda
15003	Aculco
15085	Temascalcingo
15014	Atlacomulco
15102	Timilpan
15056	Morelos
15064	El Oro
15074	San Felipe Del Progreso
15124	San Jose Del Rincon
15048	Jocotitlan
15042	Ixtlahuaca
15047	Jiquipilco
15087	Temoaya
15005	Almoloya De Juarez
15114	Villa Victoria
15111	Villa De Allende
15032	Donato Guerra
15041	Ixtapan Del Oro
15078	Santo Tomas
15066	Otzoloapan
15116	Zacazonapan
15110	Valle De Bravo
15007	Amanalco
15086	Temascaltepec
15118	Zinacantepec
15082	Tejupilco
15123	Luvianos
15077	San Simon De Guerrero
15008	Amatepec
15105	Tlatlaya
15080	Sultepec
15097	Texcaltitlan
15021	Coatepec Harinas
15113	Villa Guerrero
15117	Zacualpan
15004	Almoloya De Alquisiras
15040	Ixtapan De La Sal
15107	Tonatico
15119	Zumpahuacan
15051	Lerma
15115	Xonacatlan
15067	Otzolotepec
15076	San Mateo Atenco
15054	Metepec
15055	Mexicaltzingo
15018	Calimaya
15027	Chapultepec
15073	San Antonio La Isla
15090	Tenango Del Valle
15072	Rayon
15049	Joquicingo
15088	Tenancingo
15052	Malinalco
15063	Ocuilan
15012	Atizapan
15006	Almoloya Del Rio
15098	Texcalyacac
15101	Tianguistenco
15043	Xalatlaco
15019	Capulhuac
15062	Ocoyoacac
15037	Huixquilucan
15013	Atizapan De Zaragoza
15057	Naucalpan De Juarez
15104	Tlalnepantla De Baz
15071	Polotitlan
15045	Jilotepec
15079	Soyaniquilpan De Juarez
15112	Villa Del Carbon
15026	Chapa De Mota
15060	Nicolas Romero
15038	Isidro Fabela
15046	Jilotzingo
15095	Tepotzotlan
15023	Coyotepec
15035	Huehuetoca
15121	Cuautitlan Izcalli
15091	Teoloyucan
15024	Cuautitlan
15053	Melchor Ocampo
15109	Tultitlan
15108	Tultepec
15033	Ecatepec De Morelos
15120	Zumpango
15096	Tequixquiac
15010	Apaxco
15036	Hueypoxtla
15020	Coacalco De Berriozabal
15081	Tecamac
15044	Jaltenco
15125	Tonanitla
15059	Nextlalpan
15092	Teotihuacan
15075	San Martin De Las Piramides
15002	Acolman
15065	Otumba
15016	Axapusco
15061	Nopaltepec
15084	Temascalapa
15100	Tezoyuca
15028	Chiautla
15069	Papalotla
15093	Tepetlaoxtoc
15099	Texcoco
15030	Chiconcuac
15011	Atenco
15031	Chimalhuacan
15029	Chicoloapan
15070	La Paz
15039	Ixtapaluca
15025	Chalco
15122	Valle De Chalco Solidaridad
15083	Temamatla
15022	Cocotitlan
15103	Tlalmanalco
15017	Ayapango
15089	Tenango Del Aire
15068	Ozumba
15050	Juchitepec
15094	Tepetlixpa
15009	Amecameca
15015	Atlautla
15034	Ecatzingo
15058	Nezahualcoyotl
9010	Alvaro Obregon
9002	Azcapotzalco
9014	Benito Juarez
9003	Coyoacan
9004	Cuajimalpa De Morelos
9015	Cuauhtemoc
9005	Gustavo A. Madero
9006	Iztacalco
9007	Iztapalapa
9008	La Magdalena Contreras
9016	Miguel Hidalgo
9009	Milpa Alta
9011	Tlahuac
9012	Tlalpan
9017	Venustiano Carranza
9013	Xochimilco
\.


--
-- Data for Name: orden_servicio; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.orden_servicio (id_orden, fecha_hora_programada, fecha_hora_realizacion, precio_cobrado, estado_servicioid_estado_servicio, empleadoid_empleado, serviciosid_servicio, paquetesid_paquete, detalle_estanciaid_estancia, reservacionid_reservacion) FROM stdin;
1	2025-06-15 10:00:00	\N	3250.00	1	\N	\N	3	\N	1
2	2025-07-01 11:30:00	\N	1800.00	1	\N	\N	2	\N	2
3	2025-08-10 09:15:00	\N	700.00	1	\N	\N	1	\N	3
4	2025-06-10 14:00:00	\N	700.00	1	\N	\N	1	\N	4
6	2026-01-06 12:00:00	2026-01-06 12:00:00	0.00	3	3	1	3	5	5
7	2026-01-06 13:00:00	2026-01-06 13:00:00	0.00	3	8	21	3	5	5
8	2026-01-06 17:00:00	2026-01-06 17:00:00	0.00	3	8	21	3	5	5
9	2026-01-06 12:00:00	2026-01-06 12:00:00	0.00	3	\N	4	3	5	5
10	2026-01-06 12:30:00	2026-01-06 12:30:00	0.00	3	\N	31	3	5	5
11	2026-01-06 20:00:00	2026-01-06 20:00:00	0.00	3	\N	31	3	5	5
13	2026-01-06 15:00:00	2026-01-06 15:00:00	0.00	3	4	24	3	5	5
14	2026-01-06 16:00:00	2026-01-06 16:00:00	0.00	3	6	8	3	5	5
15	\N	\N	1750.00	4	\N	\N	1	\N	10
16	\N	\N	0.00	4	\N	1	\N	\N	10
17	\N	\N	0.00	4	\N	4	\N	\N	10
18	\N	\N	0.00	4	\N	29	\N	\N	10
19	\N	\N	0.00	4	\N	29	\N	\N	10
20	\N	\N	0.00	4	\N	22	\N	\N	10
21	\N	\N	0.00	4	\N	22	\N	\N	10
22	\N	\N	0.00	4	\N	8	\N	\N	10
23	\N	\N	0.00	4	\N	7	\N	\N	10
24	\N	\N	0.00	4	\N	11	\N	\N	10
25	\N	\N	150.00	4	\N	10	\N	\N	10
26	\N	\N	1750.00	1	\N	\N	1	\N	11
28	\N	\N	0.00	1	\N	4	\N	\N	11
29	\N	\N	0.00	1	\N	29	\N	\N	11
30	\N	\N	0.00	1	\N	29	\N	\N	11
33	\N	\N	0.00	1	\N	8	\N	\N	11
34	\N	\N	0.00	1	\N	7	\N	\N	11
35	\N	\N	0.00	1	\N	11	\N	\N	11
5	2026-01-06 10:00:00	\N	5850.00	3	\N	\N	3	5	5
12	2026-01-06 12:00:00	2026-01-06 12:00:00	0.00	3	8	32	3	5	5
37	2026-01-09 09:00:00	\N	0.00	1	\N	22	\N	\N	11
38	2026-01-09 16:00:00	\N	0.00	1	\N	22	\N	\N	11
39	2026-01-10 09:00:00	\N	0.00	1	\N	22	\N	\N	11
40	2026-01-10 16:00:00	\N	0.00	1	\N	22	\N	\N	11
41	2026-01-11 09:00:00	\N	0.00	1	\N	22	\N	\N	11
42	2026-01-11 16:00:00	\N	0.00	1	\N	22	\N	\N	11
43	2026-01-12 09:00:00	\N	0.00	1	\N	22	\N	\N	11
44	2026-01-12 16:00:00	\N	0.00	1	\N	22	\N	\N	11
27	2026-01-08 12:30:00	\N	0.00	2	3	1	\N	\N	11
36	2026-01-08 13:00:00	\N	150.00	2	3	3	\N	\N	11
31	2026-01-08 17:30:00	\N	0.00	2	8	22	\N	\N	11
32	2026-01-08 14:00:00	2026-01-10 22:14:16.904019	0.00	3	8	22	\N	\N	11
\.


--
-- Data for Name: paquetes; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.paquetes (id_paquete, nombre_paquete, precio_paquete, descripcion_paquete, tipos_habitacionid_tipo_habitacion) FROM stdin;
1	Basico Perro	350.00	Hospedaje en habitación compartida, monitoreo, alimentación con croqueta comercial, agua y 2 paseos grupales cortos diarios.  Revisión inicial por veterinario, baño, corte de pelo y limpieza de oidos.	2
2	Plus Perro	450.00	Hospedaje en habitación individual, monitoreo, alimentación intermedia, 2 paseos largos grupales o 2 paseos cortos individuales.  Revisión inicial por veterinario, baño, corte de pelo, limpieza de oidos, cepillado de pelaje, 1 sesion diaria de masaje relajante.	1
3	Premium Perro	650.00	Hospedaje en habitación tipo suite, monitoreo,  alimentación premium. 2 paseos largos individuales diarios. Revisión inicial por veterinario, Corte de cabello , Baño y secado, Corte de uñas , Limpieza de oídos,  Cepillado de pelaje. 1 sesión de masaje relajante y 1 sesión de masaje terapeutico. Recogida y Entrega a domicilio.	3
4	Basico Gato	350.00	Hospedaje en habitación compartida, monitoreo, alimentación con croqueta comercial, agua, 1 limpieza de patas y cera nasal, 1 sesion de cepillado de pelaje diario. Revisión inicial por veterinario.	5
5	Plus Gato	450.00	Hospedaje en habitación individual, monitoreo, alimentación intermedia, agua, 1 limpieza de patas y cera nasal diaria, 1 sesión de cepillado de pelaje diario. Revisión inicial por veterinario. Musicoterapia. 1 Sesion de masaje relajante diaria. 	4
6	Premium Gato	650.00	Hospedaje en habitación tipo suite, monitoreo,  alimentación premium, agua. 1 Limpieza de patas y cera nasal diaria, 1 sesión de de cepillado de pelaje diario. Revisión inicial por veterinario. Musicoterapia, 1 sesión de masaje relajante y 1 terapeutico diario. Recogida y entrega a domicilo. 	6
7	Basico Ave	200.00	Hospedaje en jaula individual, alimento economico, monitoreo. Revisión veterinaria inicial.	7
8	Plus Ave	350.00	Hospedaje en jaula individual, alimento intermedio, limpieza y recorte de pico, limpieza de patas y cera nasal diaria, monitoreo.  Revisión veterinaria inicial.	7
9	Premium Ave	650.00	Hospedaje en habitación tipo aviario, alimento premium, recorte de plumas de vuelo, desparasitación preventiva, musicoterapia y aromaterapia, monitoreo, limpieza de patas y cera nasal diaria, recorte de pico. Recogida y entrega a domicilio. Revisión veterinaria inicial.	8
10	Basico Reptil	200.00	Hospedaje en terrario básico o proporcionado por el dueño. Alimentación economica, monitereo. Revisión veterinaria al ingreso.	9
11	Premium  Reptil	650.00	Hospedaje en terrario premium. Alimentación premium. Asistencia en cambio y limpieza de piel. Limpieza de uñas y garras o caparazón, baños térmicos. Recogida y Entrega a domicilio. Revisión veterinaria al ingreso. 	10
\.


--
-- Data for Name: productom; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.productom (id_productom, nombre_productom) FROM stdin;
1	PET BEAUTY SPRAY ANTIPULGAS
2	EMETRON
3	CYCLOSUPRIM
4	COCCIPLANT PE
5	CRONVAL HD 1.25
6	CRONVAL HD 2.5
7	CRONVAL HD 5
8	TORFAN 4 MG
9	TORFAN 6 MG
10	KARBAMOL 100
11	ENROFLOXACIN 5%
12	AURIPET
13	BIFLOX
14	IACFLOX 10%
15	NEW COMPLEX
16	COMPLEJO B FORTE
17	PROGESTERONA INYECTABLE CHEMINOVA
18	FLUTYL AP
19	PENICOLL 30
20	CUTICLIN
21	GALGOCAL 6000
22	VITAMINA B12 CON B15 5000
23	BIOHEX SHAMPOO
24	VITA-STRONG 3
25	FLUNIXIN-MEG
26	RX TRAMAPLEX
27	INNOPRAMID
28	KALMAX
29	ANIMAL FRESH
30	KANEOTIM
31	SULFATO DE ATROPINA
32	INNOHEART
33	HEMOFINN
34	MARBIN
35	GONADOTROPINA CORIONICA
36	BENCIPENESTREB
37	SULFAMIN-P
38	HISTAFFLER
39	DIURIFFLER
40	TOALLITAS LIMPIADORAS DE DIENTES Y ENCIAS
41	KETO JET NRV*
42	MEBENDA PET'S NRV
43	METRONIDA JET NRV INYECTABLE
44	DERMATOPE NOW 70
45	FENBENDA PET'S NRV L
46	CLINDA PET'S NRV M SOLUCION ORAL
47	MICO PET'S NRV
48	MICO PET'S XL NRV
49	TACROLIMUS UNGÜENTO
50	PREDNI PET´S NRV
51	SEVERIN INYECTABLE
52	PEROXIBEN PLUS NRV
53	FLOXI PET´S 10 NRV
54	CIKEX OTIC NRV*
55	MICO PET´S PLUS NRV SHAMPOO
56	OSO-PET´S NRV
57	BIOSUSPEND RETARD
58	BENZATARD
59	FANAOX QV
60	TETRADOX C
61	AMINOX TABLETAS
62	ENROL 5
63	GASTRYL
64	CARTIMED
65	CLORHEXIDEN GEL
66	AMOXICAN
67	SULTRICAN
68	MELOXICAN
69	MULTIVIT-B
70	COCCITRAK 5%
71	GRINOLON
72	PROGES
73	YAIL-SPRAY
74	DOLETHAL
75	ORINPURAL
76	ORIBIOTIC
77	CLAVASEPTIN 50 MG
78	PRIFINIAL SOLUCION
79	UNIVERSAL MEDICATED SHAMPOO
80	AMOXI LA.A.
81	MICOFIN
82	C.M.F.
83	ADEVITE +B
84	VITAMINA B COMPLEJO
85	OXITOCIL DOBLE
86	AQUINACE INYECTABLE 10%
87	CONVENIA
88	ADQUIN 15%
89	OSTEO-PET TABLETAS
90	ADMICIN 5%
91	NEODIP 50
92	ESTREPTO LER FORTE DEX 6 MUI
93	DEXAMETTAZONE
94	VITALER COMPLEX B
95	ESTREPTO LEF FP
96	CEFALINE 150 TABLETAS
97	TAVET
98	PRINCIPIO OXITOCICO
99	MELOXICAM 1 MG
100	DOXICICLINA 50 MG
101	HEMO TRAT
102	NITROZIL
103	DIVE-PROCAINE G
104	ENRO ATV
105	DIVE- DEXAL
106	ANGLO-MOX INY L.A
107	ACP ENBIOTIC LA
108	KORADEX
109	CEFAXIN TABS
110	DARTAMOX-CLAV TABS
111	BENROL-TABS
112	DERMAPHYNA
113	LT4PETS*
114	ACTIVE MIX
115	SULFATTAK
116	OXITODIN
117	DEXAMOX L.A.
118	ENROMAX 5%
119	ESTREPTO BIO-BENZIPÉN REFORZADO
120	ESTREPTO BIO-BENZIPÉN D REFORZADO
121	ESTREPTO BIO-BENZIPEN PLUS REFORZADO
122	AMINOTONIC
123	GENESIS TABLETAS
124	BIOXIL 7%
125	ENRO T
126	AMOX
127	CEFAMAX
128	ESPIROCARD
129	MELOXIMAX 1
130	MELOXIMAX 3
131	GORBAZOO
132	MICOTIC
133	PREDNIMAX 5
134	PREDNIMAX 20
135	BIOQUIM XPECT
136	GORBAZOO SUSPENSIÓN
137	AMOX C SUSPENSION
138	AMOX T
139	ESPIROCAD 10
140	ESPIROCARD 80
141	PETSKIN MICOTIC
142	LOPERMIX
143	ESTREPTO LPU
144	CARE MAX PUPPY
145	PARAPET'S PASTA
146	TREMAX
147	PRIME MAX
148	ZEEFOBET
149	GENT-MAX
150	BIOMOX AC
151	CEFOGARD
152	K-PECTIN
153	PET MAX GRAND
154	ZOLCIN
155	BISOLVON
156	AMINO-LITE 34X CONCENTRADO
157	METACAM 0.5 MG/ML
158	AMINOLITE 34X CONCENTRADO
159	PENTRIVET ENZIMATICO
160	PARA PARTO XX
161	KNOCK OUT
162	CASAL'S PET PERFUME PARA MASCOTAS
163	SUPERFLOX INYECTABLE 5%
164	SUPERFLOX INYECTABLE AL 10%
165	PRO-G-BENZ
166	GENTA - 100
167	FLOXIMICINA INYECTABLE 10%
168	FLUXIVET
169	KETOFEN 1%
170	ATROPINA CHEMINOVA
171	DIPIRONA CHEMINOVA
172	ENROFLOXACINO 10% CHEMINOVA
173	DIURETICO CHEMINOVA
174	CLINDAMICINA CHEMINOVA
175	XILAZINA AL 2% CHEMINOVA
176	BUTORFANOL-DOLO
177	TEAR FUNCTION CHEMINOVA
178	KUDOL 500
179	GENTAMIN
180	COLLIPEN LA
181	COLLXICLIN
182	COMAGEN 50
183	SOLDEX 50% MDKR
184	AMOXI VET PUPPY
185	DIRULÁN TABLETAS 15 MG
186	BROSÍN
187	AVERDÁN
188	OTI-SEPTIC
189	BROTROPÍN SUSPENSIÓN
190	METOPRAMID ORAL
191	CICLO
192	ADRENALINA
193	ANGESIN
194	LICOR DE FORGE
195	RANITIN VET INYECTABLE
196	PROFEN PET 20 MG
197	PROFEN
198	GRISEOFUL-PET
199	AGUA OXIGENADA
200	HEXADERM MAX SHAMPOO
201	SULFA BROM T BIOSINTESIS
202	AMPICILINA BIOMEDICA
203	COMPLEJO B BIOMEDICA
204	ESTREPTOMICINA BIOMEDICA
205	GENTAMICINA BIOMEDICA
206	MEBENDAZOL BIOMEDICA
207	OXITOCINA BIOMEDICA
208	AZUL CICATRIZANTE BIOMEDICA
209	LICUAPEN RTU BIOMEDICA
210	IXODES
211	SULFA/TRIMETOPRIM
212	TOLTRAZURIL 2.5%
213	CATOSAL CON VITAMINA B12
214	BAYTRIL SOLUCION INYECTABLE AL 5%
215	PENIMOX L.A.
216	SULFABAC
217	CATOSAL
218	KIROPRED 5
219	ENROTRYL 5%
220	TETRACOM
221	FOSFOGAN
222	ENROTRYL B
223	OFTALDIC
224	MYCODERM SPRAY
225	CEFALMED-10
226	CLINDACIN-10
227	CLINDACIN-30
228	OFTALGEN
229	CEFALMED-30
230	DEXAMETAZONA
231	STREP-PENN
232	KAOFERM
233	BROMHEXINA
234	DEXTROFERM
235	SUERO FISIOLÓGICO
236	POMADA YODADA FERMALAB
237	POMADA YODOFORMADA FERMALAB
238	HIDROCILINA
239	BRONQUIFUR
240	EXTRACTO FIORI ANTERIOR
241	GENTAM-F
242	ESTREPTOENZIMA
243	PARASITO-FIN
244	CIANO 1000
245	FIOVIT-12
246	YODESAN
247	FURAX
248	CEPHABAC 300 GV
249	CEPHABAC 600 GV
250	CEPHABAC 250 GV
251	MELOXIBAC 1 GV
252	MELOXIBAC 2.5 GV
253	MELOXIBAC 4 GV
254	CLOPRAMED GV
255	OTIBAC GV
256	CLOPRAMED INY GV
257	SULTRIPET GV
258	APPETITI TABS GV
259	PETXICAM GV
260	CEFTIOFUR GV INY
261	FLUNIXIN GV
262	COMPLEJO B GV
263	CATAPHOS GV
264	PETBAC ALLERBAC GV
265	ENDOPET PUPPY GV
266	RANITBAC GV
267	OFTALBAC G
268	OFTALBAC D
269	ENROTRYL 50 GV
270	MOXICLAV 50 GV
271	MOXICLAV 250 GV
272	MOXICLAV SP GV
273	CEPHABAC 150 GV
274	GASTROBAC 20 MG
275	PROSULFIM
276	AZUL-TIE
277	METOX
278	RANITOL
279	STREPTOGORT F
280	UTERPARTO
281	TRIMEGORT B
282	SKINCARE SHAMPOO ANTIBACTERIANO
283	VERMANTEL DESPARASITANTE PARA CACHORROS
284	FANCY PETS MEDICAL SOLUTIONS PASTA DENTAL
285	EMETIN SOLUCION INYECTABLE
286	NEUTRAC SOLUCIÓN INYECTABLE
287	HEMATOPLEX PLUS
288	RX SPECTRUM SULFAMETOXAZOL-TRIMETOPRIM
289	PRAMOXINE SHAMPOO
290	PROMOXINE MAX
291	EAR CLEAN
292	RX SPECTRUM AMOXICILINA-ACIDO CLAVULANICO
293	RX RELAXICAM
294	VERMIPLEX MAX
295	FLAGYPLEX-212
296	CLOREXIDERM
297	LASSY OATMEAL
298	PRODNI-CARE-265
299	RX HIDRODERMAL HOLLAND
300	FOLIPLEX
301	CLOREXIDERM MAX
302	OMEGADERM
303	DIARREAMICYN
304	VERMIPLEX PLUS 5
305	RX CANOPLEX CALCIO
306	PREDNISOLONA BASE 20 MG
307	ESTROMBOL
308	SHONPRO
309	CEFOXIDIN
310	ATRIBEN
311	CEFALEXINA 500 MG
312	CLORHEXIDINA GEL ANTIPLACA
313	CLORHEXIDINA SPRAY
314	GRISEOFULVINA 250 COMPRIMIDORS
315	ACEDAN GOTAS
316	VIVIRAM-V
317	RELAY-C
318	TONIPET
319	ANAVIMIN COAT
320	TOTAL FULCG PERROS Y GATOS
321	CLORHEXIDINA GOTAS OTICAS
322	DERMOXIL
323	PIRELAN INYECTABLE
324	PREDNISOLONA HOLLIDAY
325	COLIRAMA VIRAL
326	POTEN PET
327	EPITELIZANTE OCULAR HOLLIDAY
328	TERBIGERM SHAMPOO
329	RESVEFLEX-P
330	CLINDAFUR-S
331	TERBIGEM
332	ULCETRAT
333	CLINDAFUR
334	ONDENTON
335	CIS A PRID
336	MARBOREN-FLU
337	MARBEN
338	CAFEINA
339	CALCIO SUPER REFORZADO
340	LEXIFFLER-150
341	EMICHEM
342	SULFA-TRIMETOPRIM
343	IBAFLIN 3% GEL
344	IBAFLIN 7.5% GEL
345	HIPOFISINA
346	PANACUR SUSPENSION AL 2.5%
347	PANACUR PLUS TABLETAS
348	TONOFOSFAN
349	LAURABOLIN
350	COVINAN
351	CEFA-CURE
352	CEFA-CURE TABS 200 MG
353	SALIX
354	REVIMIN
355	CEFALEXINA 200
356	DEXAMETAZONA OVER
357	ANTIPULGAS
358	BONUX OTICO
359	GENTASOL-80
360	INDOVET PREED
361	DEMECAN OFTENO
362	PARACAINA
363	DORZOLAVET COMPUESTO
364	FUROSANT 50 MG
365	NUTRA-LUB VET ADVANCE
366	BUBBLE KET
367	ADRENOSTAN 10 MG
368	OTIKLIN
369	DIPIRO VET
370	SULFATRIM VET
371	ENRO-VET 5
372	OXI-VET 10
373	CANVITAL
374	VERMICELL
375	VERMICELL PLUS
376	PENICILINA G PROCAINA
377	PENICILINA G SODICA CRISTALINA
378	PENICILINA ESTREPTOMICINA
379	POMADA VERDE
380	KEOSUL
381	PIRODEX PETS
382	LAS K VIT
383	PENICILINA OLEOSA 800,000 U.I.
384	ESTREPTOMICINA 9 MILLONES
385	PENICILINA ACUOSA 800,000 U.I.
386	ESTREPTOMICINA 6 MILLONES
387	ESTREPTOMICINA 3 MILLONES
388	PARAFEN TABS
389	GENTEX
390	IVERFULL TABS FOR PETS
391	CLAVOXIVET SUSPENSIÓN
392	SHAMPOO SUPER ESPUMANTE PARA ANIMALES
393	SHAMPOO DE SABILA PARA CABALLO
394	FLUVIOTIC
395	ALVEUM
396	DIRO PETS PUPPY
397	DIRO PETS REFORMULADO
398	DIRO PETS INYECTABLE
399	ETI PETS
400	HEPATOPETS
401	ONSEC
402	PROPEN ACUOSO 2 MILLONES
403	PENTAMICIN OLEOSO 4 MILLONES
404	HIDROBIOTIC
405	PARAFEN SUSPENSIÓN AL 3%
406	CEFALOX PETS
407	ASTROXI 20 UI
408	NOVA-VIT B
409	ASTROQUINOL COMPUESTO
410	ULTRA OXITOCINA
411	COBAPHOS
412	CEFALAX
413	BIOPEN FORTE
414	DOLORVET
415	HIPOXITOCINA
416	VETCECLIN
417	SUERO GLUCOSADO B12
418	VITAMINA NEGRA
419	YODIMASPEN
420	MELTRA SUSPENSION CACHORROS
421	ARTRIN
422	ENRODES 10% INY
423	DEXAFIORIN
424	NORALBEN NRV 2.5%
425	COMPLEJO B K.M.
426	AZITROKIR M SUSPENSIÓN
427	AZITROKIR M 100
428	KIROGARD
429	DEXAMETHAZONE
430	KIR-ANTHEL PUPPIES
431	QUIROFLOX 5%
432	COX II MG
433	LAGRIVET
434	CALFOMAX-D
435	PEROXIBEN SHAMPOO
436	PRAMOXIDERM
437	JABON DERMATOLOGICO
438	SHAMPOO DERMATOLOGICO
439	SHAMPOO ANTISEPTICO Y DESINFECTANTE
440	SHAMPOO ANTISEPTICO Y ANTIMICOTICO
441	SOLUCIÓN DESINFECTANTE
442	TOALLITAS LIMPIADORAS DE DIENTES Y ENCIAS
443	JABON MEDICADO
444	KIRODRYL EASE
445	LAGRIVET SC
446	KETOXIN PLUS
447	KIROFTAL CICLOSPORIN
448	KIROXILINA 400
449	KIRONAZOL
450	KIL ANTHELM MAX 2.5
451	KIR-ANTHELMAX 30
452	BIOEST 3V
453	KIROSULF - T
454	COX II 2.5 MG
455	COX II 4 MG
456	KIRODERMAL JABON
457	KIRODERMAL SHAMPOO
458	KIROTIC 4L
459	N-EMESIS
460	COX II INYECTABLE
461	EYE STAIN REMOVER WIPES
462	PERFECT PET
463	REPUL '7 PIPETTES
464	KIROSEPTIC SPRAY
465	KIRANTHEL 10 GOLD
466	TOALLITAS LIMPIADORAS DE LAGRIMAS
467	KIRANTHEL 30 GOLD
468	KIRO SEPTIC COMPLETE
469	VITAMED 6500
470	TERBIGERM OTICO
471	PENBIOTIC
472	ESTREPTOPENICILINA MICROSULES
473	CREMA DE ORDOÑE
474	PRIMAXOL
475	BIOPARACIT TOPICO
476	ENRO SUSPENSIÓN
477	NORFLOX
478	IVERFULL PETS PASTA
479	ENROTRYL 10
480	MELOXIN
481	OXIBIOTIC INYECTABLE
482	ASCORBOL INYECTABLE VITAMINA B12-5000
483	TABERNIL DOXICICLINA
484	TABERNIL SULFA
485	TABERNIL CANTO
486	TABERNIL POMADA
487	QUIROFLOX
488	PLACENTANIER
489	DAWES BLUE
490	NEO BALSAMO BLANCO
491	MICROFLOX 2.5%
492	COMPLENAY ELIXIR NF
493	SOFLORAN VET
494	ENROXOL PETS 5%
495	MICROVET ANTISEPTICO
496	ABEN PUPPY SUSPENSION
497	ACTUOL
498	A.D.E. FUERTE
499	ADE Farvet
500	ADE VIT MV
501	ADEPHORTE
502	AGUAPEN D
503	AGUA OXIGENADA
504	ALBENDAROD PET
505	ALBENDAROD PET'S
506	ALBOVINO 10%
507	ALIN DEPOT
508	ALIN OFTALMICO
509	ALLERGROOM
510	ALNEX
511	AMBIBIOTICO
512	AMINO-VIT
513	AMOXI PEEK
514	AMOXI PET´S PLUS S NRV*
515	AMOXI-PETS 250 NRV
516	AMOXICLAV VET
517	AMOXIDEX
518	AMOXIN 250
519	AMPIVET
520	ANGLO-MOX INY L.A
521	ANTI-STAMIN
522	ANTIALERGOLD
523	APETIKAN SOLUCION ORAL
524	APETIKAN TABS
525	APODERM
526	ARSENO CALCIO
527	ARTROPINA 10.1 NRV OFTALMICA
528	ATENO PET'S S NRV 2.0 MG
529	ATENO PET'S S NRV 5.0 MG
530	ASTROXI 20 UI
531	AXIL-200
532	AZITROMI PET´S PLUS M NRV
533	AZITROMI PET´S PLUS S NRV*
534	AZITROMI PET´S NRV "M" TABLETAS
535	AZITROPETS M 100
536	BALSAMO BLANCO RODRUILAB
537	BALSAMO JADE
538	BALSAMO VETERINARIO DEL TIGRE / LINIMENTO
539	B-PLEX 909
540	BEDOVIT 12
541	BENCIPENESTREP
542	BENDAVAL PLUS SUSPENSION
543	BIOARSENOL VITAMINADO
544	BIO PET
545	BOPLATEX VET
546	BROMHEXIN
547	BROMUCOL
548	BROTHOL
549	CALCIOVET VITAMINADO
550	CAL-PRIME NRV
551	C.E.T.
552	C.E.T. KIT
553	CEFAMAX SUSPENSIÓN
554	CEPHAPET 250
555	CEPHAPET 600
556	CEPHATABS 300
557	CEPHATABS 600
558	CELESPORIN COMPRIMIDOS 150 MG
559	CEFTRIA PET'S NRV INYECTABLE
560	CHORULON
561	CICLO
562	CICLOTIL GOTAS
563	CISA PET´S NRV "L"
564	CLAMOXICAN
565	CLAMOXIL 20 NRV
566	CLAMOXIL 40 NRV
567	CLAXIM
568	CLAXIN
569	CLAXIN-10
570	CLEAN OTIC NRV*
571	CLINDACIN 10
572	CLINDA PET´S NRV* SOLUCIÓN ORAL
573	CLINDAMAX
574	CLORANFENI PET'S NR
575	CLOREXIVET SHAMPOO
576	CLORHEXIDIN JABON
577	CLORHEXIDINA GOTAS OTICAS
578	CLORHEXIN SPRAY
579	CLOZEPAXEL 100
580	COCCIMAX M
581	COMBICILIN
582	COMFORTIS
583	COMPLE B FORTE
584	COMPLE B SUPER
585	COMPLEJO B VETERINARIO
586	COMPLET PLUS M NRV SUSPENSION
587	COMPLET PLUS SP NRV SUSPENSION
588	CONDROMAX PET
589	convenia®
590	COTHIVET
591	CRIVOSIN VET
592	DAMAX
593	DAMAX 11
594	DAMAX INYECTABLE
595	DELTAMEC
596	DEMECAN OFTENO
597	DENKAVIT FÓSFORO + B12
598	DERMAFLAM
599	DERMASOL NRV
600	DERMATYL JABON
601	DERMATYL SHAMPOO
602	DERMISAN SHAMPOO
603	DERMISAN-10
604	DEXAFLAM
605	DEXALONG FORTE
606	DEXAN-2
607	DEXHAAL 2
608	DEXTRIN
609	DEXTROSA L.A.
610	DIARREAMICYN
611	DICLOFEN HALVET
612	DICLO PET´S NRV
613	DICLO PET´S NRV* TABLETAS
614	DICLO PET'S NRV L TABLETAS
615	DICLO PET'S NRV M TABLETAS
616	DICLOVET OFTALMICO
617	DICLOVET PETS
618	DICLOVET TABS
619	DIHIDROVEST G 500
620	DIPIRONAROD
621	DISOFEN 3.75%
622	DIVE-PROCAINE G
623	DOLO-VET TABLETAS
624	DOLOSAN
625	DOLO PET TABS
626	DORMI-XYL2
627	DORZOLAVET COMPUESTO
628	DOXI JET NRV 100
629	DOXI JET NRV 200
630	DOXI JET NRV SOLUCION INYECTABLE
631	DOXI JET NRV* SOLUCION INYECTABLE
632	DOXI PET´S "M" NRV
633	DOXIPETS 100
634	DOXIPETS 400
635	DURALAGRIMA
636	DYSCURAL PVE
637	ELECTROPET
638	ELECTROVITA
639	ELITOVIT
640	EMETIN INYECTABLE
641	EMETIN ORAL
642	EMICHEM
643	ENERGON ADE
644	ENDOVET CES TABLETAS
645	ENDOVET TABLETAS
646	ENROCILINA
647	ENRODAW PET 150 MG
648	ENRODAW PET 50 MG
649	ENROFLOXACINA SANFER 10%
650	ENROL 150
651	ENROL CON DIPIRONA
652	ENROL TABLETAS
653	ENRO PET 5%
654	ENRO-TABS SOFT
655	ENROXIL
656	EPITELIZANTE OCULAR HOLLIDAY
657	EQUI PEN, S.S.
658	ESCUDERM JABON
659	ESCUDERM SHAMPOO
660	ESCUDERM TABLETAS
661	ES MODIFICACIÓN
662	ESTA MAL INGRESADOS, SON ACTUALIZACIONES
663	ESTOMACYN
664	ESTREPTO BIO-BENZIPÉN PLUS REFORZADO
665	ESTREPTO DEXABENCIL 1.25+1.25
666	ESTREPTO DEXABENCIL 5+5
667	ESTREPTO LER FORTE DEX 6 MUI
668	ESTROMBOL
669	EXPUL-JET 20 NRV
670	FENBENDA PET'S NRV
671	FENIBAC
672	FERRITON
673	FILPROX
674	FIPROPETS
675	FIPROSULES SPRAY
676	FISIO ANTI OLOR
677	FLEXADIN
678	FLOXAPANA
679	FLOXAPANA 10%
680	FLOXIBREM 10%
681	FLODEX PET
682	FLUCONA PET´S "M" NRV
683	FLUCOFEX
684	FLUCOFEX 125
685	FLUMIVET - 80
686	FLUPEN
687	FOSFO JET TONIC NRV
688	FURACINE NF
689	GANAMIC
690	GENTALEN 100
691	GENTALEX FUERTE 100
692	GENTAMAX 50
693	GENTAMICINA BIOMEDICA
694	GENTADEX
695	GENTOFTAL OFTALMICO
696	GENTANAZOL SPRAY
697	GERIOOX
698	GIARDICOX NRV
699	GIARDI PETS PLUS AMARILLO
700	GIARDI PET'S PLUS SUSPENSIÓN
701	GLOBUSTYL
702	GLUCONDRO PET'S NRV
703	GOTIKAS
704	HEMATOFOS B12
705	Hemoflor plus
706	HEXIDIN PET'S NRV
707	HIALUVISC VET
708	HIDRO-PEN
709	HIDRO-PROST
710	HISTAVET
711	IBAFLIN 7.5% GEL
712	IMIDOFIN TABLETAS
713	IMIDOX 120
714	INMUNI PET´S NRV* TABLETAS
715	INDOVET PREED
716	ITRACONA PETS 20 NRV
717	ITRACONA PET'S "M" NRV
718	IVERLAB DOG
719	KAOFIN
720	KAOPHORTE
721	KETOCHLOR
722	KETOCONA PET´S L NRV*
723	KETOCONA PETS XXL NRV
724	KETOXIDERM
725	KETO PET'S NRV L
726	KETO PET'S NRV M
727	KETO PET'S NRV XL
728	KETO PET'S NRV XXL
729	KEXINE 140
730	KEXINE 270
731	KEXINE 560
732	KIROFTAL CICLOSPORIN
733	KIROSULF - T
734	KONAVET
735	K-PECTIN
736	LABYDERM BIOFORCE
737	LAGRIVET
738	L-ETICINA
739	LEPIPEN SP
740	LEVIVET
741	LEVIVET ORAL
742	LIDOCAINA
743	LIMPER
744	LOPATOL POUR ON
745	MACRO CAL
746	MAMIDAW
747	MAMI-JET NRV
748	MANIZZANT UNGÜENTO NRV
749	MARBO PET'S M NRV
750	MARBO PET'S NRV
751	MEBENDAVEDI 2 %
752	MEDICICLINA 50
753	MEGLUXYN-V
754	MELOCAXYL IV
755	MELOCAXYL TABLETAS
756	MELOXIFIN 0.5 MG
757	MELOXIFIN PREMIUM 0.5 MG
758	MELOXIVET 1 mg
759	MELOXIVET 2.5 mg
760	MELOXIVET 4 mg
761	MELOXIVET PET
762	MELOXIVET SUSPENSIÓN
763	META-FUSOL
764	METRONID
765	METRONID IV
766	METROXAL SUSPENSION XL
767	MICOFIN
768	MICOFIN TABLETAS
769	MICODERM NRV*
770	MICROFLOX 150
771	MICROFLOX 50
772	MIDOXAL SUSPENSION
773	MIOCEM
774	MIXODAL INYECTABLE
775	MUCODILAT
776	MUCO-PEEK
777	MYCODERM SPRAY
778	NEO-KAOLIN NRV
779	NEOGEN FUERTE
780	NEOPOLI PET´S NRV
781	NEOPIRONA
782	NEUTRAC
783	NEUTRAC INYECTABLE
784	NEUTRAC TABLETAS
785	NIDAZOL 250
786	NIDAZOL IV
787	OFTALDIC
788	OMEPRA
789	ONDRA JET 1 NRV
790	ONDRA JET 4 NRV
791	ONRITI JET NRV
792	OSO-PET´S NRV
793	OTIC NRV*
794	OTI-PET´S NRV
795	OTI-SEPTIC
796	OTISAN
797	OXI 100
798	OXITETRACICLINA SANFER
799	OXITOCINA HESS
800	OXITOCIN INY 40
801	OXITOFARM 200
802	PANAMICINA L.A.
803	PARASTIN PUPPY
804	PARFAVIT B12 5500
805	PARMIKACINA
806	PARTO UP
807	PATROX
808	PECAMPLIN
809	PECFLOXIN 20%
810	PECCILIN
811	PENBACORT
812	PENBALEX AQUA
813	PENDIBEN L-A 20 MUI
814	PENICILINA G PROCAINA OLEOSA
815	PENICILINA G PROCAINA OLEOSA 4 MILLONES
816	PENICILINA PROCAINA
817	PENOL ENZIMATICO
818	PENTA-HYPNOL
819	PEROXIBEN PET´S NRV
820	PEROXIBEN PLUS NRV
821	PET BEAUTY SPRAY ANTIPULGAS (ES ACTUALIZACION)
822	PETZURIL SUSPENSIÓN
823	PHARMOTIL
824	PHOS B12 MAX
825	PIROXIGEL NRV*
826	PISACAINA 2% CON EPINEFRINA VET
827	PISADOL 20
828	PISADOL 50
829	PLACENTANIER
830	POMADA YODOFORMADA
831	POXINA FORTE
832	PRAMOTIL VET
833	PREDNI PET´S NRV TABPLETAS
834	PREDNI PET'S NRV TABLETAS XL
835	PREDNISOLONA HOLLIDAY
836	PREDOFTAL
837	PRENDI PET'S NRV
838	PROCIN
839	PROFURAN SHAMPOO
840	PROGESTYN A-E
841	PROMAZIN GOTAS
842	PROMAZIN TABS
843	PROTECTO L NRV
844	PROTECTO M NRV
845	PROTECTO S NRV
846	PROTECTO XL NRV
847	PROTOZOL-S
848	QUIMIGEN
849	QUIMIGEN 100
850	QUIMIGEN F
851	QUIMIPIRONA
852	QUINOTRAT TABS (25 MG)
853	RANIPETS ORAL
854	RANIPETS TABS
855	RANIPHORTE
856	RANISEN PET
857	RANISEN PET SOLUCION ORAL
858	RANITI PET'S NRV SOLUCION ORAL
859	RANULIN VET
860	REDDY JARABE VET
861	RELACUM VET
862	RESPAIRE TABLETAS
863	RESPIVET
864	RESULVET TABLETAS
865	REUGOL GEL
866	RILEXINE 300 PALATABLE
867	RX SPECTRUM SULFAMETOXAZOL-TRIMETOPRIM
868	SAFE-CURE SUSPENSION AL 12.5%
869	SECREDIAR
870	SEDALPHARMA
871	SEDALPHORTE
872	SENTOPRIM-S
873	SEPTAMOX T 200
874	SEVERIN INYECTABLE
875	SEVERIN NF S
876	SHOTAPEN L.A.
877	SILKY
878	SILVERMEC
879	SOLDRIN CLEAR
880	SOLDRIN OFTALMICO VET
881	SOLUCION CS 7.5%
882	SOLUCION CS PISA
883	SOLUCION HT PISA
884	SOLUCION DE VITAMINA COMPLEJO B
885	SOSTÉN CG ORAL
886	STAMIN-ATOM
887	SUERO GLUCOSADO AL 50%
888	SULFATRIMPHORTE
889	SULFATRIM PET´S 40
890	SULFAVET TABS
891	SULFA/TRIMETOPRIM
892	SUPER FLUMI-STREP AAA REFORZADO
893	SUPPRESTARAL INYECTABLE
894	TACROLIMUS TOPIC NRV
895	TAVET
896	TERBINAFIN PET´S NRV "M"
897	TETRABIOCIL
898	TIROXIN
899	TISURI-D
900	TOBRA OTIC NRV
901	TOBRA PET´S DEXA OFTÁLMICO NRV*
902	TOALLITAS LIMPIADORAS DE DIENTES Y ENCÍAS
903	TOLTRAZOL
904	TOLTRAVEY
905	TOPIVET
906	TRATADEX
907	TRISUL-C
908	UNGÜENTO PONIVITT
909	UNGÜENTO VETERINARIO DE LA TIA
910	VEDICAÍNA 2%
911	VEDICICLINA
912	VEDIPEN
913	VEDIPEN PLUS
914	VERMIPET-EX
915	VETPRO DERMACARE MICONAZOLE + CLORHEXIDINE
916	VETPRO DERMACARE OTIC CLEANSER
917	VEZOOPRIM
918	VIOGEL
919	VITA JET B1 NRV
920	VITAMINTHE REFORZADO
921	VITAMINA B-12 300
922	VITAMINVOLT ADE
923	VITAMIN B1
924	VODEXAT
925	VODEXAT FLUT
926	VOLTIGENT
927	VOMI PET´S NRV*
928	VOMI-PEEK
929	VOT B12 CIANOCOBALAMINA INYECCION 5000mcg/ml
930	VIT B12 CIANOCOBALAMINA INYECCION 3000mcg/mg
931	WELLCAP #2
932	WYLY FLOXACINA 10%
933	WYLYTETRA
934	XELAMEC SPOT ON
935	XILOCAM
936	YODIMASPEN
937	ZOLETIL 100
938	ZOPOL GRIN
939	ZULCICLINA 5%
940	Zitrocox-2 50 mg
\.


--
-- Data for Name: raza; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.raza (id_raza, nombre_raza, especieid_especie, grupoid_grupo) FROM stdin;
1	Pointer Inglés	1	1
2	Kerry Blue Terrier	1	2
3	Cairn Terrier	1	2
4	Cocker Spaniel Inglés	1	3
5	Gordon Setter	1	1
6	Airedale Terrier	1	2
7	Australian Terrier	1	2
8	Bedlington Terrier	1	2
9	Border Terrier	1	2
10	Bull Terrier	1	2
11	Fox Terrier De Pelo Liso	1	2
12	Terrier De Juguete Inglés	1	2
13	Spitz De Los Visigodos - Vallhund Sueco	1	4
14	Perro De Pastor Belga	1	5
15	Antiguo Perro De Pastor Inglés	1	5
16	Grifón Del Nivernais	1	6
17	Briquet Grifon Vendeano	1	6
18	Sabueso Del Ariege	1	6
19	Gascon Saintongeois	1	6
20	Gran Sabueso Azul De Gascuña	1	6
21	Sabueso Poitevin	1	6
22	Billy	1	6
23	Sabueso Artesiano	1	6
24	Porcelaine	1	6
25	Pequeño Sabueso Azul De Gascuña	1	6
26	Grifón Azul De Gascuña	1	6
27	Gran Basset Grifón Vendeano	1	6
28	Basset Artesiano De Normandía	1	6
29	Basset Azul De Gascuña	1	6
30	Basset Leonado De Bretaña	1	6
31	Perro De Agua Portugués	1	3
32	Welsh Corgi (Cardigan)	1	5
33	Welsh Corgi (Pembroke)	1	5
34	Soft  Coated  Wheaten  Terrier Irlandés	1	2
35	Perro De Pastor Yugoslavo De Charplanina	1	7
36	Perro Cazador De Alces Sueco	1	4
37	Basenji	1	4
38	Pastor De Beauce	1	5
39	Boyero De Montana Bernes	1	7
40	Perro Boyero De Appenzell	1	7
41	Perro Boyero De Entlebuch	1	7
42	Perro De Osos De Carelia	1	4
43	Spitz Finlandés	1	4
44	Terranova	1	7
45	Sabueso Finlandés	1	6
46	Sabueso Polaco	1	6
47	Komondor	1	5
48	Kuvasz	1	5
49	Puli	1	5
50	Pumi	1	5
51	Braco Húngaro De Pelo Corto	1	1
52	Gran Boyero Suizo	1	7
53	Sabueso Suizo	1	6
54	Sabueso Suizo Pequeño	1	6
55	San Bernardo	1	7
56	Sabueso Estirio De Pelo Áspero	1	6
57	Sabueso Austriaco Negro Y Fuego	1	6
58	Pinscher Austriaco	1	7
59	Maltese	1	8
60	Grifón Leonado De Bretaña	1	6
61	Pequeño Basset Grifón Vendeano	1	6
62	Sabueso Del Tirol	1	6
63	Lakeland Terrier	1	2
64	Manchester Terrier	1	2
65	Norwich Terrier	1	2
66	Scottish Terrier	1	2
67	Sealyham Terrier	1	2
68	Skye Terrier	1	2
69	Staffordshire Bull Terrier	1	2
70	Spaniel Continental Enano De Compañía	1	8
71	Welsh Terrier	1	2
72	Griffon Bruxellois	1	8
73	Griffon Belge	1	8
74	Petit Brabançon	1	8
75	Schipperke	1	5
76	Chien De Saint Hubert	1	6
77	West Highland White Terrier	1	2
78	Yorkshire Terrier	1	2
79	Perro De Pastor Catalán	1	5
80	Perro Pastor De Shetland	1	5
81	Podenco Ibicenco	1	4
82	Perdiguero De Burgos	1	1
83	Mastín Español	1	7
84	Mastín Del Pirineo	1	7
85	Perro De Pastor Portugués	1	5
86	Podenco Portugués	1	4
87	Spaniel Bretón	1	1
88	Rafeiro Del Alentejo	1	7
89	Spitz Alemán	1	4
90	Perro De Muestra Alemán De Pelo Duro	1	1
91	Weimaraner	1	1
92	Perro Tejonero De Westfalia	1	6
93	Bulldog Francés	1	8
94	Pequeño Munsterlander	1	1
95	Terrier Cazador Alemán	1	2
96	Perdiguero Alemán	1	3
97	Perro De Agua Francés	1	3
98	Spaniel Azul De Picardia	1	1
99	Grifón De Muestra De Pelo Duro	1	1
100	Spaniel Picardo	1	1
101	Clumber Spaniel	1	3
102	Cobrador De Pelo Rizado	1	3
103	Cobrador Dorado	1	3
104	Pastor De Brie	1	5
105	Spaniel De Pont-Audemer	1	1
106	Braco Saint-Germain	1	1
107	Dogo De Burdeos	1	7
108	Deutsch Langhaar	1	1
109	Gran Munsterlander	1	1
110	Braco Alemán De Pelo Corto	1	1
111	Setter Irlandés Rojo	1	1
112	Cobrador De Pelo Liso	1	3
113	Labrador Retriever	1	3
114	Field Spaniel	1	3
115	Perro De Agua Irlandés	1	3
116	Springer Spaniel Inglés	1	3
117	Springer Spaniel Galés	1	3
118	Sussex Spaniel	1	3
119	King Charles Spaniel	1	8
120	Sabueso De Smaland	1	6
121	Perro Tejonero Sueco	1	6
122	Sabueso Schiller	1	6
123	Sabueso Hamilton	1	6
124	Braco Francés - Tipo Gascuña	1	1
125	Braco Francés - Tipo Pirineos	1	1
126	Perro Sueco De Laponia	1	4
127	Cavalier King Charles Spaniel	1	8
128	Perro De Montaña De Los Pirineos	1	7
129	Pastor De Los Pirineos De Cara Rasa	1	5
130	Terrier Irlandés	1	2
131	Boston Terrier	1	8
132	Perro Pastor De Los Pirineos De Pelo Largo	1	5
133	Tchuvatch Eslovaco	1	5
134	Dobermann	1	7
135	Boxer	1	7
136	Leonberger	1	7
137	Perro Crestado Rodesiano	1	6
138	Rottweiler	1	7
139	Teckel	1	9
140	Bulldog	1	7
141	Sabueso Serbio	1	6
142	Sabueso De Istria De Pelo Corto	1	6
143	Sabueso De Istria De Pelo Duro	1	6
144	Dálmata	1	6
145	Sabueso Del Valle De Save	1	6
146	Sabueso Bosnio De Pelo Cerdoso - Llamado Barak	1	6
147	Collie De Pelo Largo	1	5
148	Bullmastiff	1	7
149	Greyhound	1	10
150	Foxhound Inglés	1	6
151	Lebrel Irlandés	1	10
152	Beagle	1	6
153	Whippet	1	10
154	Basset Hound	1	6
155	Lebrel Escocés	1	10
156	Espinone	1	1
157	Pastor Alemán	1	5
158	Cocker Spaniel Americano	1	3
159	Dandie Dinmont Terrier	1	2
160	Fox Terrier De Pelo Alambre	1	2
161	Perro De Castro Laboreiro	1	7
162	Boyero De Las Ardenas	1	5
163	Caniche	1	8
164	Perro De La Sierra De La Estrela	1	7
165	Spaniel Francés	1	1
166	Pastor De Picardía	1	5
167	Braco Del Ariege	1	1
168	Braco Del Borbonesado	1	1
169	Braco De Auvernia	1	1
170	Schnauzer Gigante	1	7
171	Schnauzer	1	7
172	Schnauzer Miniatura	1	7
173	Pinscher Alemán	1	7
174	Pinscher Miniatura	1	7
175	Affenpinscher	1	7
176	Perdiguero Portugués	1	1
177	Sloughi	1	10
178	Perro Finlandés De Laponia	1	4
179	Hovawart	1	7
180	Boyero De Flandes	1	5
181	Kromfohrlander	1	8
182	Borzoi - Lebrel Ruso Para La Caza	1	10
183	Perro De Pastor Bergamasco	1	5
184	Volpino Italiano	1	4
185	Bolognese	1	8
186	Mastín Napolitano	1	7
187	Sabueso Italiano De Pelo Duro	1	6
188	Cirneco Del Etna	1	4
189	Pequeño Lebrel Italiano	1	10
190	Perro De Pastor De La Maremma Y De Los Abruzos	1	5
191	Braco Italiano	1	1
192	Sabueso Noruego	1	6
193	Sabueso Español	1	6
194	Chow Chow	1	4
195	Spaniel Japonés	1	8
196	Pekinés	1	8
197	Shih Tzu	1	8
198	Terrier Tibetano	1	8
199	Perro Esquimal Canadiense	1	4
200	Samoyedo	1	4
201	Rastreador De Hannover	1	6
202	Sabueso Helénico	1	6
203	Bichon De Pelo Rizado	1	8
204	Pudelpointer	1	1
205	Rastreador Montañes De Baviera	1	6
206	Chihuahueño	1	8
207	Sabueso Francés Tricolor	1	6
208	Sabueso Francés Blanco Y Negro	1	6
209	Perro De Agua Frison	1	3
210	Perdiguero Frisón	1	1
211	Pastor Holandés	1	5
212	Perdiguero De Drente	1	1
213	Fila Brasileño	1	7
214	Landseer (Tipo Europeo Continental)	1	7
215	Lhasa Apso	1	8
216	Lebrel Afgano	1	10
217	Sabueso Tricolor Serbio	1	6
218	Dogo Del Tibet	1	7
219	Spaniel Tibetano	1	8
220	Perro De Muestra Alemán De Pelo Cerdoso	1	1
221	Pequeño Perro León	1	8
222	Xoloitzcuintle	1	4
223	Gran Danés	1	7
224	Terrier Sedoso Australiano	1	2
225	Buhund Noruego	1	4
226	Mudi	1	5
227	Braco Húngaro De Pelo Duro	1	1
228	Lebrel Húngaro	1	10
229	Sabueso Húngaro - Sabueso De Transilvania	1	6
230	Cazador De Alces Noruego Gris	1	4
231	Malamute De Alaska	1	4
232	Sabueso Eslovaco	1	6
233	Grifón De Muestra Bohemio De Pelo Duro	1	1
234	Terrier Checo	1	2
235	Perro De Montaña Del Atlas 	1	7
236	Perro Del Faraón	1	4
237	Ca De Bou	1	7
238	Bichon Habanero	1	8
239	Perro De Pastor Polaco De Las Llanuras	1	5
240	Pastor Polaco De Tatra	1	5
241	Pug	1	8
242	Dachsbracke De Los Alpes	1	6
243	Akita	1	4
244	Shiba	1	4
245	Terrier Japonés	1	2
246	Tosa	1	7
247	Hokkaido	1	4
248	Spitz Japonés	1	4
249	Chesapeake Bay Retriever	1	3
250	Mastiff	1	7
251	Lundehund Noruego	1	4
252	Sabueso De Hygen	1	6
253	Sabueso Halden	1	6
254	Cazador De Alces Noruego Negro	1	4
255	Saluki	1	10
256	Husky Siberiano	1	4
257	Collie Barbudo	1	5
258	Norfolk Terrier	1	2
259	Canaan Dog	1	4
260	Perro De Groenlandia	1	4
261	Rastreador Brasileño	1	6
262	Spitz De Norrbotten	1	4
263	Perro Pastor Croata	1	5
264	Pastor De Karst	1	7
265	Sabueso De Montaña Del Montenegro	1	6
266	Antiguo Perro De Muestra Danés	1	1
267	Gran Grifon Vendeano	1	6
268	Coton De Tulear	1	8
269	Pastor Finlandés De Laponia	1	4
270	Galgo Español	1	10
271	American Staffordshire Terrier	1	2
272	Boyero Australiano	1	5
273	Perro Crestado Chino	1	8
274	Perro De Pastor Islandés	1	4
275	Beagle-Harrier	1	6
276	Eurásico	1	4
277	Dogo Argentino	1	7
278	Australian Kelpie	1	5
279	Perro De Nutria	1	6
280	Harrier	1	6
281	Collie De Pelo Corto	1	5
282	Border Collie	1	5
283	Perro De Agua De Romagna	1	3
284	Sabueso Alemán	1	6
285	Perro Negro Y Fuego Para La Caza Del Mapache	1	6
286	Perro De Agua Americano	1	3
287	Terrier Glen De Imaal Irlandés	1	2
288	American Foxhound	1	6
289	Laika Ruso-Europeo	1	4
290	Laika De Siberia Oriental	1	4
291	Laika De Siberia Occidental	1	4
292	Azawakh	1	10
293	Perro Smous Holandés	1	7
294	Shar Pei	1	7
295	Perro Sin Pelo Del Perú	1	4
296	Perro Lobo De Saarloos	1	5
297	Perro Cobrador De Nueva Escocia	1	3
298	Schapendoes Neerlandés	1	5
299	Nederlandse Kooikerhondje	1	3
300	Broholmer	1	7
301	Sabueso Francés Blanco Y Naranja	1	6
302	Kai	1	4
303	Kishu	1	4
304	Shikoku	1	4
305	Braco Eslovaco De Pelo Duro	1	1
306	Perro De Pastor Mallorquín	1	5
307	Gran Sabueso Anglo-Francés Tricolor	1	6
308	Gran Sabueso Anglo-Francés Blanco Y Negro	1	6
309	Gran Sabueso Anglo-Francés Blanco Y Naranja	1	6
310	Sabueso Anglo-Francés De Tamaño Mediano	1	6
311	Perro De Pastor De Rusia Meridional	1	5
312	Terrier Ruso Negro	1	7
313	Perro Pastor Del Cáucaso	1	7
314	Podenco Canario	1	4
315	Setter Irlandés Rojo Y Blanco	1	1
316	Perro Pastor Kangal	1	7
317	Perro Lobo Checoslovaco	1	5
318	Lebrel Polaco	1	10
319	Korea Jindo Dog	1	4
320	Perro Pastor De Asia Central	1	7
321	Perro De Agua Español	1	3
322	Sabueso Italiano De Pelo Raso	1	6
323	Thai Ridgeback Dog	1	4
324	Parson Russell Terrier	1	2
325	Fila De San Miguel	1	7
326	Terrier Brasileño	1	2
327	Perro Pastor Australiano	1	5
328	Cane Corso	1	7
329	Akita Americano	1	4
330	Terrier Jack Russell	1	2
331	Presa Canario	1	7
332	Pastor Blanco Suizo	1	5
333	Perro De Taiwan	1	4
334	Perro Pastor Rumano De Mioritza	1	5
335	Perro De Pastor Rumano De Los Cárpatos "Carpatin"	1	5
336	Pastor Australiano Stumpy Tail	1	5
337	Pequeño Perro Ruso	1	8
338	Cimarrón Uruguayo	1	7
339	Gonczy Polski	1	6
340	Pastor De Bosnia Y Herzegovina - Croacia	1	7
341	Perro De Granja Danés Y Sueco	1	7
342	Perro De Pastor Rumano De Bucovina	1	7
343	Thai Bangkaew Dog	1	4
344	Bull Terrier Miniatura	1	2
345	Lancashire Heeler	1	5
346	Segugio Maremmano	1	6
347	Perro Kintamani-Bali	1	4
348	Ratonero De Praga	1	8
349	Perro Pastor Bohemio	1	5
350	Laika De Yakutia	1	4
351	Sabueso De Estonia	1	6
352	Pastor Miniatura Americano	1	5
353	Mastín Transmontano	1	7
354	Bulldog Continental	1	7
355	Ratonero Valenciano	1	2
356	Ratonero Bodeguero Andaluz	1	2
357	Kazakh Tazy	1	10
358	Perro Pastor Cuervo Rumano	1	7
359	Absinio	2	11
360	American shorthair	2	12
361	American wirehair	2	18
362	Angora turco	2	11
363	Australian Mist	2	12
364	Azul Británico	2	11
365	Azul ruso	2	11
366	Balines	2	23
367	Bengala	2	16
368	Bobtail Americano	2	15
369	Bobtail japonés	2	15
370	Bombay	2	12
371	Bosque de Noruega	2	11
372	Brazilian Shorthair	2	12
373	Burmes	2	17
374	Burmilla	2	23
375	California Spangled	2	16
376	Ceilan (Ceylon / nombre regional)	2	11
377	Chartreux	2	11
378	Colorpoint Shorthair	2	12
379	Cornish rex	2	18
380	Criolla	2	19
381	Curl Americano	2	11
382	Cymric	2	20
383	Devon Rex	2	18
384	Domestico europeo	2	19
385	Dorado africano	2	20
386	Dragón Li	2	20
387	Exótico	2	21
388	Fold japonés	2	20
389	German Rex	2	18
390	Habana Brown	2	11
391	Himalayo	2	23
392	Javanés	2	23
393	Khao Manee	2	22
394	Korat	2	11
395	LaPerm	2	11
396	Lykoi	2	11
397	Maine Coon	2	23
398	Manx	2	15
399	Mau Egipcio	2	26
400	Munchkin	2	25
401	Nebelung	2	23
402	Ocicat	2	12
403	Ojos Azules (Blue-Eyed White / Various breeds with blue eyes)	2	22
404	Oriental	2	13
405	Oriental de Pelo largo	2	13
406	Pelo corto Britanico	2	20
407	Persa 	2	23
408	Pixie Bob	2	15
409	Rabón Japonés	2	15
410	Ragamuffin	2	11
411	Ragdoll	2	11
412	Sagrado de Birmania	2	11
413	Savannah	2	24
414	Scottish Fold	2	11
415	Selkirk rex	2	18
416	Seregeti	2	16
417	Seychellois	2	11
418	Siames	2	17
419	Siamés Moderno	2	13
420	Siberiano	2	11
421	Singapura	2	22
422	Snowshoe	2	12
423	Somali	2	11
424	Sphynx	2	27
425	Tonkines	2	13
426	Van Turco	2	11
427	Peterbald	2	11
428	Loros del Amazonas	3	28
429	Periquitos brotogeris	3	28
430	Periquitos (pericos)	3	28
431	Caiques	3	28
432	Canarios	3	31
433	Ninfas	3	29
434	Cacatúas	3	29
435	Cotorras pequeñas	3	28
436	Cotorras más grandes 	3	28
437	Palomas	3	32
438	Loros Eclectus	3	28
439	Pinzones (Fringillidae)	3	31
440	Periquitos australianos	3	28
441	Loros grises africanos	3	28
442	Loros y loritos	3	30
443	Agapornis	3	28
444	Guacamayos	3	28
445	Minás	3	33
446	Forpus	3	28
447	Loro cabeciazul	3	28
448	Loros de frente amarilla	3	28
449	Pichones	3	34
450	Cotorra de Kramer	3	28
451	Periquitos cuáqueros (monje)	3	28
452	Rosellas	3	28
453	Tucanes y tucán esmeralda	3	35
454	Periquitos de Bourke	3	28
455	Loro arcoíris 	3	30
456	Cotorras de Kramer 	3	28
457	Jilgueros 	3	31
458	Diamante mandarín	3	31
459	Ruiseñor del Japón	3	31
460	Gallina doméstica 	3	36
461	Faisán dorado	3	36
462	Codorniz japonesa	3	36
463	Tucán toco 	3	35
464	Aracaris	3	35
465	Tórtola diamante	3	32
466	Tórtola turca 	3	32
467	Gecko Leopardo 	4	37
468	Gecko Crestado 	4	37
469	Dragón Barbudo 	4	37
470	Iguana Verde 	4	37
471	Camaleón de Velo 	4	37
472	Serpiente del Maíz 	4	38
473	Pitón Bola 	4	38
474	Boa Constrictor 	4	38
475	Tortuga Rusa	4	39
476	Galápago de Florida	4	39
477	Iguana Negra	4	37
478	Falso Camaleon	4	37
479	Varano de la sabana	4	37
480	Escinco de lengua azul	4	37
481	Falsa Coral	4	38
482	Serpiente Rey (California)	4	38
483	Boa Imperator	4	38
484	Toruga Japonesa	4	39
485	Tortuga Casquito	4	39
486	Tortuga Sulcata	4	39
487	Mestizo	1	11
\.


--
-- Data for Name: regimen_fiscal; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.regimen_fiscal (clave_sat_regimen, descripcion_regimen) FROM stdin;
601	Régimen general de ley personas morales 
602	Régimen simplificado de ley personas morales 
603	Personas morales con fines no lucrativos 
604	Régimen de pequeños contribuyentes 
605	Régimen de sueldos y salarios e ingresos asimilados a salarios 
606	Régimen de arrendamiento 
607	Régimen de enajenación o adquisición de bienes 
608	Régimen de los demás ingresos 
609	Régimen de consolidación 
610	Régimen residentes en el extranjero sin establecimiento permanente en México 
611	Régimen de ingresos por dividendos( socios y accionistas)
612	Régimen de las personas físicas con actividades empresariales y profesionales 
613	Régimen intermedio de las personas físicas con actividades empresariales 
614	Régimen de los ingresos por interés 
615	Régimen de los ingresos por obtención de premios 
616	Sin obligaciones fiscales 
617	PEMEX
618	Régimen simplificado de ley personas físicas 
619	Ingresos por obtención de préstamos 
620	Sociedades cooperativas de producción que optan por diferir sus ingresos 
621	Régimen de incorporación fiscal 
622	Régimen de actividades agrícolas, ganaderas, silvicolas y pesqueras PM
623	Régimen de opcional para grupos de sociedades 
624	Régimen de los coordinados 
625	Régimen de las actividades empresariales con ingresos a través de plataformas tecnológicas 
626	Régimen simplificado de confianza 
\.


--
-- Data for Name: regimen_fiscal_uso_cfdi; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.regimen_fiscal_uso_cfdi (regimen_fiscalclave_sat_regimen, uso_cfdiclave_sat_cfdi) FROM stdin;
601	G01
603	G01
606	G01
612	G01
620	G01
621	G01
622	G01
623	G01
624	G01
625	G01
626	G01
601	G02
603	G02
606	G02
612	G02
616	G02
620	G02
621	G02
622	G02
623	G02
624	G02
625	G02
626	G02
601	G03
603	G03
606	G03
612	G03
620	G03
621	G03
622	G03
623	G03
624	G03
625	G03
626	G03
601	I01
603	I01
606	I01
612	I01
620	I01
621	I01
622	I01
623	I01
624	I01
625	I01
626	I01
601	I02
603	I02
606	I02
612	I02
620	I02
621	I02
622	I02
623	I02
624	I02
625	I02
626	I02
601	I03
603	I03
606	I03
612	I03
620	I03
621	I03
622	I03
623	I03
624	I03
625	I03
626	I03
601	I04
603	I04
606	I04
612	I04
620	I04
621	I04
622	I04
623	I04
624	I04
625	I04
626	I04
601	I05
603	I05
606	I05
612	I05
620	I05
621	I05
622	I05
623	I05
624	I05
625	I05
626	I05
601	I06
603	I06
606	I06
612	I06
620	I06
621	I06
622	I06
623	I06
624	I06
625	I06
626	I06
601	I07
603	I07
606	I07
612	I07
620	I07
621	I07
622	I07
623	I07
624	I07
625	I07
626	I07
601	I08
603	I08
606	I08
612	I08
620	I08
621	I08
622	I08
623	I08
624	I08
625	I08
626	I08
605	D01
606	D01
608	D01
611	D01
612	D01
614	D01
607	D01
615	D01
625	D01
605	D02
606	D02
608	D02
611	D02
612	D02
614	D02
607	D02
615	D02
625	D02
605	D03
606	D03
608	D03
611	D03
612	D03
614	D03
607	D03
615	D03
625	D03
605	D04
606	D04
608	D04
611	D04
612	D04
614	D04
607	D04
615	D04
625	D04
605	D05
606	D05
608	D05
611	D05
612	D05
614	D05
607	D05
615	D05
625	D05
605	D06
606	D06
608	D06
611	D06
612	D06
614	D06
607	D06
615	D06
625	D06
605	D07
606	D07
608	D07
611	D07
612	D07
614	D07
607	D07
615	D07
625	D07
605	D08
606	D08
608	D08
611	D08
612	D08
614	D08
607	D08
615	D08
625	D08
605	D09
606	D09
608	D09
611	D09
612	D09
614	D09
607	D09
615	D09
625	D09
605	D10
606	D10
608	D10
611	D10
612	D10
614	D10
607	D10
615	D10
625	D10
601	S01
603	S01
605	S01
606	S01
608	S01
610	S01
611	S01
612	S01
614	S01
616	S01
620	S01
621	S01
622	S01
623	S01
624	S01
607	S01
615	S01
625	S01
626	S01
601	CP01
603	CP01
605	CP01
606	CP01
608	CP01
610	CP01
611	CP01
612	CP01
614	CP01
616	CP01
620	CP01
621	CP01
622	CP01
623	CP01
624	CP01
607	CP01
615	CP01
625	CP01
626	CP01
605	CN01
\.


--
-- Data for Name: registro_alimentacion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.registro_alimentacion (id_alimentacion, fecha_hora_alimentacion, observaciones_alimentacion, detalle_estanciaid_estancia, empleadoid_empleado, tipo_alimentoid_tipo_alimento) FROM stdin;
1	2026-01-06 12:30:00	COMIO BIEN	5	3	6
2	2026-01-06 20:00:00	PREFIERE EL ALIMENTO HUMEDO	5	3	7
3	2026-01-10 21:58:27.399313	Se comió todo 	7	1	2
\.


--
-- Data for Name: registro_limpieza; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.registro_limpieza (id_limpieza, fecha_hora_limpieza, observaciones_limpieza, habitacionid_habitacion, empleadoid_empleado) FROM stdin;
1	2026-01-06 17:00:00	SE REALIZA LIMPIEZA SIN NOVEDAD	11	3
2	2026-01-10 22:19:07.776754	Se realiza limpieza habitual. 	6	1
\.


--
-- Data for Name: registro_vacunacion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.registro_vacunacion (id_registro_vacunacion, fecha_aplicacion, mascotaid_mascotamasc, vacunaid_vacunavac, numero_dosis, es_primera_aplicacion) FROM stdin;
1	2025-01-10	1	1	3	t
2	2025-01-17	1	2	3	t
3	2025-01-24	1	3	3	t
4	2025-01-31	1	4	3	t
5	2025-02-07	6	1	3	t
6	2025-02-14	6	2	3	t
7	2025-02-21	6	3	3	t
8	2025-02-28	6	4	3	t
9	2025-03-07	12	1	3	t
10	2025-03-14	12	2	3	t
11	2025-03-21	12	3	3	t
12	2025-03-28	12	4	3	t
13	2025-04-04	13	1	3	t
14	2025-04-11	13	2	3	t
15	2025-04-18	13	3	3	t
16	2025-04-25	13	4	3	t
17	2025-05-02	18	1	3	t
18	2025-05-09	18	2	3	t
19	2025-05-16	18	3	3	t
20	2025-05-23	18	4	3	t
21	2025-01-01	21	11	1	f
\.


--
-- Data for Name: reservacion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.reservacion (id_reservacion, fecha_solicitud, fecha_checkin, fecha_checkout, estado_reservacionid_estado_reservacion, duenoid_dueno, monto_total, monto_pagado, metodo_pagoid_metodo_pago, estado_pagoid_estado_pago, sucursalid_sucursal) FROM stdin;
1	2025-01-06 10:00:00	2025-06-15	2025-06-20	1	1	3250.00	3250.00	2	2	1
2	2025-01-06 11:30:00	2025-07-01	2025-07-05	1	6	1800.00	1800.00	2	2	1
3	2025-01-06 09:15:00	2025-08-10	2025-08-12	1	12	700.00	0.00	1	1	1
4	2025-01-06 14:00:00	2025-06-10	2025-06-12	1	13	700.00	0.00	1	1	1
7	2026-01-03 00:00:00	2026-01-04	2026-01-10	7	12	2100.00	2100.00	2	2	1
8	2025-01-10 00:00:00	2025-01-15	2025-01-18	4	13	1050.00	1050.00	2	2	1
9	2025-02-10 00:00:00	2025-02-15	2025-02-18	4	1	1950.00	1950.00	2	2	1
10	2026-01-07 16:51:50.51151	2026-01-08	2026-01-13	5	21	1900.00	1900.00	2	2	1
5	2026-01-04 00:00:00	2026-01-06	2026-01-15	4	1	5850.00	5850.00	2	2	1
11	2026-01-07 21:03:31.770629	2026-01-08	2026-01-13	3	21	1900.00	1900.00	2	2	1
\.


--
-- Data for Name: revision_ingreso; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.revision_ingreso (id_revision, condicion_fisica, tiene_parasitos, vacunacion_completa, aprueba_ingreso, detalle_estanciaid_estancia, empleadoid_empleado) FROM stdin;
1	EL ANIMAL SE ENCUENTRA EN BUEN ESTADO	f	t	t	5	3
2	SIn observaciones generales.	t	t	t	7	1
\.


--
-- Data for Name: rol_empleado; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.rol_empleado (id_rol, nombre_rol) FROM stdin;
1	GERENTE GENERAL
2	VETERINARIO
3	RECEPCIONISTA
4	CUIDADOR EN SPA
5	ESTILISTA
6	PASEADOR
\.


--
-- Data for Name: rol_sistema; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.rol_sistema (id_rol_sistema, nombre_rol) FROM stdin;
1	SUPERADMIN
2	STAFF
3	CLIENTE
\.


--
-- Data for Name: servicios; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.servicios (id_servicio, nombre_servicio, precio_unitario, requiere_agenda, areaid_area) FROM stdin;
32	Recoger y Entregar a domicilio	400.00	t	\N
1	Revisión Inicial	250.00	t	1
2	Vacunación	300.00	t	1
3	Desparasitaciones	150.00	t	1
4	Monitores 	100.00	f	\N
5	Odontología	800.00	t	1
6	Terapias	600.00	t	2
7	Corte de cabello 	250.00	t	3
8	Baño y secado	200.00	t	3
9	Corte de uñas 	100.00	t	3
10	Cepillado de pelaje	150.00	t	3
11	Limpieza de oídos	100.00	t	3
12	Control de pulgas	250.00	t	3
13	Limpia y recorte de pico	200.00	t	3
14	Recorte de plumas de vuelo 	250.00	t	3
15	Limpieza de patas y cera nasal	150.00	t	2
16	Baños termicos	200.00	t	3
17	Cambio y limpieza de piel	500.00	t	2
18	Limpieza de uñas y garras	200.00	t	2
19	Limpieza de boca y ojos	250.00	t	4
20	Paseos individual corto	120.00	t	4
21	Paseos individual largo	80.00	t	4
22	Paseos grupal corto	70.00	t	4
23	Paseos grupal largo	120.00	t	2
24	Masaje relajante 	300.00	t	2
25	Masaje terapeútico	400.00	t	2
26	Aromaterapia	250.00	f	2
27	Musicoterapia	200.00	f	2
28	Cuidado del pelaje y piel	350.00	t	\N
29	Alimento economico	40.00	f	\N
30	Alimento intermedio	80.00	f	\N
31	Alimento premium	120.00	f	\N
\.


--
-- Data for Name: severidad; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.severidad (id_severidad, categoria_severidad) FROM stdin;
1	Leve
2	Moderada
3	Grave
4	Crítica / Urgente
\.


--
-- Data for Name: sexo; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.sexo (id_sexo, nombre_sexo) FROM stdin;
1	Masculino
2	Femenino
3	No Binario
\.


--
-- Data for Name: sexo_mascota; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.sexo_mascota (id_sexo_mascota, descripcion_sexo) FROM stdin;
1	Macho
2	Hembra
\.


--
-- Data for Name: sucursal; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.sucursal (id_sucursal, nombre_sucursal, direccion_sucursal, telefono_sucursal) FROM stdin;
1	Sede CDMX	Av. Paseo de la Reforma 123	555-0199
2	Sede Guadalajara	Av. Principal 123	555-0199
3	Sede Monterrey	Av. Linda 123	555-0199
\.


--
-- Data for Name: tamano; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.tamano (id_tamano, categoria_tamano) FROM stdin;
1	Gigante
2	Grande
3	Mediano
4	Pequeño
5	Toy
6	Mediano a grande
7	Pequeño a mediano
8	Extra Pequeño
9	Extra Ancho
10	Ancho
\.


--
-- Data for Name: tamano_raza; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.tamano_raza (tamanoid_tamano, razaid_raza) FROM stdin;
2	1
3	2
4	3
3	4
2	5
2	6
4	7
3	8
4	9
3	10
4	11
5	12
4	13
2	14
2	15
2	16
3	17
2	18
2	19
2	20
2	21
2	22
3	23
3	24
3	25
3	26
3	27
3	28
3	29
3	30
3	31
4	32
4	33
3	34
1	35
3	36
4	37
2	38
2	39
3	40
3	41
3	42
4	43
1	44
2	45
2	46
1	47
2	48
3	49
3	50
3	51
1	52
3	53
4	54
1	55
3	56
3	57
3	58
4	59
3	60
4	61
3	62
4	63
4	64
4	65
4	66
4	67
4	68
3	69
5	70
4	71
5	72
5	73
5	74
4	75
1	76
4	77
5	78
3	79
4	80
2	81
2	82
1	83
1	84
3	85
4	86
3	87
1	88
4	89
2	90
2	91
4	92
4	93
3	94
4	95
3	96
2	97
3	98
2	99
3	100
3	101
2	102
2	103
2	104
3	105
2	106
2	107
2	108
2	109
2	110
2	111
2	112
2	113
3	114
2	115
3	116
3	117
3	118
5	119
3	120
4	121
2	122
2	123
2	124
2	125
3	126
4	127
1	128
3	129
3	130
4	131
3	132
1	133
2	134
2	135
1	136
2	137
2	138
4	139
3	140
3	141
3	142
3	143
2	144
3	145
2	146
2	147
1	148
2	149
2	150
1	151
4	152
3	153
3	154
1	155
2	156
2	157
3	158
4	159
4	160
2	161
3	162
3	163
1	164
3	165
2	166
2	167
3	168
2	169
1	170
3	171
4	172
3	173
4	174
5	175
3	176
2	177
3	178
2	179
2	180
3	181
2	182
3	183
5	184
5	185
1	186
3	187
3	188
5	189
2	190
2	191
3	192
3	193
3	194
5	195
5	196
4	197
3	198
2	199
2	200
2	201
3	202
4	203
2	204
3	205
5	206
2	207
2	208
3	209
3	210
2	211
2	212
1	213
1	214
4	215
2	216
3	217
1	218
4	219
2	220
4	221
3	222
1	223
5	224
3	225
3	226
3	227
2	228
2	229
3	230
2	231
3	232
3	233
4	234
2	235
3	236
3	237
4	238
3	239
1	240
4	241
3	242
2	243
4	244
5	245
1	246
3	247
4	248
2	249
1	250
4	251
3	252
2	253
3	254
2	255
2	256
2	257
4	258
3	259
2	260
2	261
4	262
3	263
2	264
3	265
2	266
2	267
4	268
3	269
2	270
3	271
3	272
4	273
4	274
3	275
3	276
2	277
3	278
2	279
2	280
2	281
3	282
4	283
3	284
2	285
3	286
4	287
2	288
3	289
2	290
2	291
2	292
4	293
3	294
3	295
2	296
3	297
3	298
4	299
2	300
2	301
3	302
3	303
3	304
2	305
2	306
2	307
2	308
2	309
3	310
2	311
1	312
1	313
2	314
2	315
1	316
2	317
2	318
3	319
1	320
3	321
3	322
3	323
4	324
2	325
4	326
3	327
1	328
1	329
4	330
1	331
2	332
3	333
1	334
1	335
3	336
5	337
2	338
3	339
1	340
4	341
1	342
3	343
5	344
5	345
3	346
3	347
5	348
3	349
2	350
3	351
3	352
1	353
3	354
5	355
4	356
2	357
1	358
3	359
3	360
3	361
3	362
4	363
3	364
3	365
3	366
3	367
3	368
4	369
4	370
2	371
3	372
4	373
4	374
3	375
3	376
3	377
3	378
4	379
3	380
3	381
3	382
4	383
3	384
3	385
3	386
3	387
4	388
4	389
4	390
3	391
3	392
4	393
4	394
4	395
4	396
2	397
3	398
3	399
5	400
3	401
3	402
3	403
3	404
3	405
3	406
3	407
3	408
4	409
2	410
2	411
3	412
2	413
4	414
3	415
3	416
3	417
3	418
3	419
2	420
5	421
3	422
3	423
4	424
4	425
3	426
3	427
3	428
4	429
4	430
4	431
4	432
4	433
2	434
4	435
3	436
3	437
3	438
5	439
5	440
3	441
4	442
5	443
2	444
4	445
5	446
4	447
3	448
3	449
4	450
4	451
4	452
2	453
4	454
4	455
4	456
5	457
5	458
5	459
3	460
2	461
5	462
2	463
3	464
5	465
5	466
4	467
4	468
3	469
2	470
4	471
3	472
3	473
2	474
4	475
4	476
2	477
4	478
2	479
3	480
3	481
3	482
2	483
4	484
5	485
2	486
3	487
\.


--
-- Data for Name: telefono; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.telefono (id_telefono, num_telefono, duenoid_dueno) FROM stdin;
1	5585393363	1
2	5575004743	2
3	5595755131	2
4	5535379907	3
5	5551163726	3
6	5551676122	4
7	5502972997	5
8	5552882001	6
9	5526330434	7
10	5595486205	8
11	5598682828	9
12	5572902227	10
13	5518058887	11
14	5518033401	12
15	5580175989	13
16	5547887838	14
17	5548372616	15
18	5513613412	16
19	5552427316	17
20	5523268656	18
21	5551505877	19
22	5506589481	19
23	5531144024	20
24	5526462889	20
26	5620275735	22
25	5567784897	21
\.


--
-- Data for Name: tipo_alimento; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.tipo_alimento (id_tipo_alimento, nombre_tipo_alimento) FROM stdin;
1	Proporcionado por el Dueño
2	Croqueta Comercial - Perro (Económico)
3	Croqueta Comercial - Gato (Económico)
4	Croqueta Premium - Perro (Intermedio)
5	Croqueta Premium - Gato (Intermedio)
6	Alimento Húmedo (Lata/Sobre) - Estándar
7	Croqueta Super Premium/Holística - Perro
8	Croqueta Super Premium/Holística - Gato
9	Alimento Húmedo Gourmet (Paté/Filetes)
10	Dieta Natural / BARF (Cruda Congelada)
11	Dieta de Prescripción Médica (Veterinaria)
12	Dieta Blanda (Pollo y Arroz cocido)
13	Premios / Snacks Variados
14	Mezcla de Semillas Estándar (Aves Pequeñas)
15	Pellets / Croquetas para Aves (Nutrición Balanceada)
16	Mix de Frutas y Verduras Frescas (Aves)
17	Mezcla de Semillas Premium (Loros/Guacamayas)
18	Pasta de Cría / Suplemento Vitamínico (Aves)
19	Alimento Seco / Pellets para Tortuga/Iguana
20	Insectos Vivos (Grillos/Tenebrios) - Reptiles
21	Verduras Frescas / Ensalada para Reptiles
22	Roedores Congelados/Vivos (Alimento para Serpientes)
23	Suplemento de Calcio/Vitaminas (Reptiles)
\.


--
-- Data for Name: tipo_asentamiento; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.tipo_asentamiento (id_tipo_asentamiento, tipo_asentamiento) FROM stdin;
1	Aeropuerto
2	Barrio
3	Campamento
4	Colonia
5	Condominio
6	Conjunto Habitacional
7	Ejido
8	Equipamiento
9	Exhacienda
10	Fraccionamiento
11	Granja
12	Hacienda
13	Paraje
14	Pueblo
15	Rancheria
16	Rancho
17	Unidad Habitacional
18	Zona Comercial
19	Zona Federal
20	Zona Industrial
21	Zona Militar
\.


--
-- Data for Name: tipo_chip; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.tipo_chip (id_tipo_chip, nombre_tipo_chip) FROM stdin;
1	FDX-B
2	HDX
3	FDX-A
\.


--
-- Data for Name: tipo_patogeno; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.tipo_patogeno (id_patogeno, nombre_patogeno) FROM stdin;
1	Bacteria
2	Hongo
3	Parásito
4	Virus
5	Artrópodo
6	No infeccioso
7	Genético
8	Nutricional/Metabólico
9	Genético/Desarrollo
\.


--
-- Data for Name: tipo_vacuna; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.tipo_vacuna (id_tipotipo, tipo_vacunatipo) FROM stdin;
1	CAV-2
2	MLV
3	Inactivada
4	Bacteria muerta
5	Muerto con adyuvante
6	Proteína recombinante A2
7	Proteína excretadas de L. Infantum
8	Proteína Q recombinante
9	CHV-1
10	Muerto
11	CDV
12	CPV
13	CPiV
14	Vivo modificando 
15	Vivo antenuado
16	Canarypoxvirus-recombinante vectorizado
17	DOI inactivo
18	Inactivado adyuvado
19	No virulento
20	Vivo
21	Sin adyuvante
22	Atenuado
23	Herpesvirus del Pavo y cepa SB-1
24	Pollos de engorde 
\.


--
-- Data for Name: tipos_habitacion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.tipos_habitacion (id_tipo_habitacion, nombre_tipo_habitacion, precio_base_noche, capacidad_max, descripcion_tipo_habitacion, especieid_especie) FROM stdin;
1	Individual Perro	500.00	1	Espacio cómodo, limpio y ventilado, ideal para mascotas tranquilas. Incluye cama, agua y supervisión básica.	1
2	Compartida Perro	200.00	4	Habitación más amplia con cama acolchonada, mayor tiempo de convivencia y ambiente relajado. Recomendada para estancias medias.	1
3	Suit Perro	800.00	1	Habitación privada de lujo con mayor espacio, atención personalizada, enriquecimiento ambiental y monitoreo constante. Ideal para mascotas exigentes o estancias largas.	1
4	Individual Gato	200.00	1	Espacio cómodo, limpio y ventilado, ideal para mascotas tranquilas. Incluye cama, agua, caja de arena y supervisión básica.	2
5	Compartida Gato	500.00	4	Habitación más amplia con cama acolchonada, mayor tiempo de convivencia, caja de arena amplia y rascadores	2
6	Suit Gato	800.00	1	Habitación privada de lujo con mayor espacio, atención personalizada, enriquecimiento ambiental y monitoreo constante. Ideal para mascotas exigentes o estancias largas.	2
7	Jaula individual 	150.00	1	Jaula segura y ventilada con perchas, agua y alimento diario. Adecuada para aves pequeñas y estancias cortas.	3
8	Cuarto individual  tipo Aviario	400.00	1	Espacio más amplio con juguetes, perchas variadas y mayor tiempo de interacción. Ideal para estancias medias.	3
9	Terrario basico	150.00	1	Terrario individual con temperatura y humedad controladas, iluminación adecuada y supervisión diaria.	4
10	Terrario controlado	450.00	1	Incluye control preciso de temperatura, humedad y ciclos de luz, con enriquecimiento básico y monitoreo constante, decoración natural.	4
\.


--
-- Data for Name: tratamiento; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.tratamiento (id_tratamiento, dosis_tratamiento, frecuencia_tratamiento, fecha_inicio_tratamiento, fecha_fin_tratamiento, proporcionado_por_dueno, cantidad_recibida, cantidad_restante, mascotaid_mascotamasc, medicamentoid_medicamento) FROM stdin;
1	1 capa delgada 	Cada 12 hrs	2022-12-15	\N	t	\N	\N	21	911
\.


--
-- Data for Name: uso_cfdi; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.uso_cfdi (clave_sat_cfdi, descripcion_cfdi, aplica_fisica_cfdi, aplica_moral_cfdi) FROM stdin;
G01	Adquisición de mercancías.	t	t
G02	Devoluciones, descuentos o bonificaciones.	t	t
G03	Gastos en general.	t	t
I01	Construcciones.	t	t
I02	Mobiliario y equipo de oficina por inversiones.	t	t
I03	Equipo de transporte.	t	t
I04	Equipo de computo y accesorios.	t	t
I05	Dados, troqueles, moldes, matrices y herramental.	t	t
I06	Comunicaciones telefónicas.	t	t
I07	Comunicaciones satelitales.	t	t
I08	Otra maquinaria y equipo.	t	t
D01	Honorarios médicos, dentales y gastos hospitalarios.	t	f
D02	Gastos médicos por incapacidad o discapacidad.	t	f
D03	Gastos funerales.	t	f
D04	Donativos.	t	f
D05	Intereses reales efectivamente pagados por créditos hipotecarios (casa habitación).	t	f
D06	Aportaciones voluntarias al SAR.	t	f
D07	Primas por seguros de gastos médicos.	t	f
D08	Gastos de transportación escolar obligatoria.	t	f
D09	Depósitos en cuentas para el ahorro, primas que tengan como base planes de pensiones.	t	f
D10	Pagos por servicios educativos (colegiaturas).	t	f
S01	Sin efectos fiscales.	t	t
CP01	Pagos	t	t
CN01	Nómina	t	f
\.


--
-- Data for Name: usuario_sistema; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.usuario_sistema (id_usuario_sistema, correo_usuario, password, activo, rol_sistemaid_rol_sistema) FROM stdin;
1	admin@hotel.com	admin123	t	1
2	admin1@hotel.com	admin123	t	1
3	admin2@hotel.com	admin456	t	1
5	stf2@hotel.com	stf456	t	2
6	cliente@hotel.com	clien123	t	3
7	cliente2@gmail.com	clien456	t	3
8	laura.torres@gmail.com	123456	t	2
9	miguel.ruiz@hotmail.com	123456	t	2
10	jose.hernandez@yahoo.com	123456	t	2
11	ana.gonzalez@gmail.com	123456	t	2
12	ivan.hernandez@outlook.com	123456	t	2
13	luis.salgado@gmail.com	123456	t	2
14	julio.salgado@hotmail.com	123456	t	1
15	rodolfo.rosales@gmail.com	123456	t	2
16	isaac.hidalgo@medicos.com	123456	t	2
17	guadalupe.ibarra@gmail.com	123456	t	2
18	juan.roa@hotmail.com	123456	t	2
19	karen.hernandez@gmail.com	123456	t	2
20	paola.delgado@yahoo.com	123456	t	2
21	jose.rodriguez@outlook.com	123456	t	2
22	diego.quiros@gmail.com	123456	t	2
23	maricarmen.gonzalez@hotmail.com	123456	t	1
24	elizabeth.rosales@gmail.com	123456	t	2
25	pedro.brito@medicos.com	123456	t	2
26	julian.brito@gmail.com	123456	t	2
27	sarai.salgado@yahoo.com	123456	t	2
28	jaime.godinez@gmail.com	123456	t	2
29	concepcion.benito@hotmail.com	123456	t	2
30	marisa.nava@gmail.com	123456	t	2
31	juan.cuesta@outlook.com	123456	t	2
32	hector.navarro@example.com	123456	t	3
33	ricardo.ruiz@example.com	123456	t	3
34	javier.suarez@example.com	123456	t	3
35	isabel.ortiz@example.com	123456	t	3
36	sofia.vargas@example.com	123456	t	3
37	hector.salas@example.com	123456	t	3
38	carolina.chavez@example.com	123456	t	3
39	ricardo.castillo@example.com	123456	t	3
40	luisa.rivera@example.com	123456	t	3
41	jose.rojas@example.com	123456	t	3
42	isabel.rivera@example.com	123456	t	3
43	jose.reyes@example.com	123456	t	3
44	carlos.salas@example.com	123456	t	3
45	andrea.guerrero@example.com	123456	t	3
46	paola.ortega@example.com	123456	t	3
47	ana.mendoza@example.com	123456	t	3
48	diego.torres@example.com	123456	t	3
49	mariana.ortega@example.com	123456	t	3
50	monica.reyes@example.com	123456	t	3
51	monica.reyes2@example.com	123456	t	3
52	alejandro@prueba.com	12345	t	3
53	ingrid@prueba.com	123456	t	3
54	minerva.perez@hotel.com	12345	t	2
4	stf@hotel.com	12345	t	2
\.


--
-- Data for Name: vacuna; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.vacuna (id_vacunavac, nombrevac, escencialvac, recomendadavac, esquemacontinuovac, condicionespecialid_condicioncond) FROM stdin;
1	Parvovirus canino-2	t	t	t	\N
2	Virus del distemper canino	t	t	t	\N
3	Adenovirus canino-2	t	t	t	\N
4	Rabia	t	t	t	\N
5	Leptospira spp. 	t	t	t	\N
6	Virus de la influenza canina - H3N2	f	t	t	\N
7	Virus de la influenza canina - H3N8  	f	t	t	\N
8	CanL	f	t	t	\N
9	Herpesvirus canino-1	f	t	f	2
10	Parvovirus canino-2	f	f	f	\N
11	Coronavirus canino	f	f	f	\N
12	Giardia spp. Vacuna	f	f	f	\N
13	Microsporum canis vacunas	f	f	f	\N
14	CDV	t	t	f	3
15	CAV-2	t	t	f	3
16	CPV	t	t	f	3
17	CPiV	t	t	f	3
18	Bordetella bronchiseptica 	t	t	f	3
19	Parvovirus canino-2 +virus del distemper canino + adenovirus canino-2 	t	t	t	\N
20	Parvovirus canino-2+virus del distemper canino\ndistemper canino 	t	t	f	\N
21	Virus de la influenza canina - bivalente H3N8 + H3N2	f	t	t	\N
22	CDV+CAV-2+CPV+CPiV 	t	t	f	3
23	Bordetella bronchiseptica+CPiV\n	t	t	f	3
24	Bordetella bronchiseptica+CPiV+CAV-2 	t	t	f	3
25	B. bronchiseptica+CPiV 	t	t	f	3
26	Rabia	t	t	t	3
27	Virus de la panleucopenia felina (FPV)	t	t	t	\N
28	herpesvirus felino-1 (FHV	t	t	t	\N
29	calicivirus felino (FCV)	t	t	t	\N
30	Virus de la panleucopenia felina (FPV)+herpesvirus felino-1 (FHV)+calicivirus felino (FCV)	t	t	t	\N
31	Virus de la panleucopenia felina (FPV)+herpesvirus felino-1 (FHV)+calicivirus felino (FCV)	t	t	t	\N
32	FPV	t	t	t	\N
33	FCV	t	t	t	\N
34	FHV	t	t	t	\N
35	FPV+FHV+FCV 	t	t	t	\N
36	FHV+FCV	t	t	t	\N
37	Rabia	t	t	t	\N
38	Rabia	t	t	t	\N
39	FelV	t	t	t	\N
40	FelV	t	t	t	\N
41	Virus de la inmunodeficiencia felina - 	f	t	t	\N
42	Chlamydia felis  	f	t	t	\N
43	Chlamydia felis	f	t	t	\N
44	Bordetella bronchiseptica	f	t	t	\N
45	Virus de la peritonitis infecciosa felina (FIP)	f	f	\N	\N
46	Giardia spp. Vacunas	f	f	\N	\N
47	Microsporum canis, vacunas	f	f	\N	\N
48	FPV+FHV+FCV 	t	t	f	3
49	FPV 	f	f	\N	3
50	FHV+FCV 	f	f	\N	3
51	Rabia	t	t	t	3
52	Enfermedad de Marek	f	t	f	1
53	Enfermedad de Newcastle	f	t	f	1
54	Leishmaniosis canina 	f	t	t	\N
55	CanL	f	t	t	\N
\.


--
-- Data for Name: vacuna_administracion; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.vacuna_administracion (vacunaid_vacunavac, administracionid_administracionad) FROM stdin;
1	3
2	3
3	3
4	3
5	3
6	3
7	3
8	3
9	3
10	3
11	3
12	3
13	3
14	3
15	3
16	3
17	3
18	2
19	3
20	3
21	3
22	3
23	1
24	1
25	1
26	3
27	3
28	3
29	3
30	3
31	3
32	1
33	1
34	1
35	1
36	1
37	3
38	3
39	3
40	3
41	3
42	3
43	3
44	1
45	1
46	3
47	3
48	3
49	1
50	1
51	3
52	5
53	4
54	3
55	3
\.


--
-- Data for Name: vacuna_enfermedad; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.vacuna_enfermedad (vacunaid_vacunavac, enfermedadid_enfermedadenf) FROM stdin;
1	27
2	77
3	59
19	27
19	59
19	77
20	27
20	77
5	5
4	58
6	61
7	60
21	61
21	60
8	62
9	63
10	27
11	64
12	65
13	66
14	27
15	77
16	59
17	78
18	67
23	67
24	67
25	67
22	27
22	77
22	59
22	78
26	58
27	68
28	69
29	70
30	68
30	69
30	70
31	68
31	69
31	70
32	68
33	69
34	70
35	68
35	69
35	70
36	69
36	70
37	58
38	58
39	71
40	71
41	72
42	73
43	73
44	67
45	74
46	79
47	66
48	68
48	69
48	70
49	68
50	69
50	70
51	58
52	75
53	76
54	62
55	62
\.


--
-- Data for Name: vacuna_tipo_vacuna; Type: TABLE DATA; Schema: public; Owner: alex_ojitos
--

COPY public.vacuna_tipo_vacuna (vacunaid_vacunavac, tipo_vacunaid_tipotipo) FROM stdin;
1	2
2	2
3	1
19	1
19	2
4	3
5	4
7	5
6	5
21	5
54	6
8	7
54	8
9	9
10	10
11	2
11	10
12	3
13	3
14	11
15	1
16	12
17	13
18	14
20	2
22	11
22	1
22	12
22	13
23	14
24	14
25	14
26	3
27	15
28	15
29	15
30	15
31	3
32	15
33	15
34	15
35	15
36	15
37	16
37	21
38	17
39	18
40	18
41	5
42	19
42	20
42	21
43	5
44	19
44	20
44	21
45	20
45	21
45	22
46	3
47	3
48	2
49	2
50	2
51	3
52	23
53	24
\.


--
-- Name: administracion_id_administracionad_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.administracion_id_administracionad_seq', 5, true);


--
-- Name: alergenos_id_alergeno_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.alergenos_id_alergeno_seq', 68, true);


--
-- Name: asentamiento_id_asentamiento_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.asentamiento_id_asentamiento_seq', 9878, true);


--
-- Name: bitacora_paseo_id_paseo_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.bitacora_paseo_id_paseo_seq', 3, true);


--
-- Name: clasificacion_alergenos_id_clasificacion_alergia_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.clasificacion_alergenos_id_clasificacion_alergia_seq', 14, true);


--
-- Name: color_combinacion_id_color_combinacion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.color_combinacion_id_color_combinacion_seq', 18, true);


--
-- Name: color_ojos_id_color_ojos_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.color_ojos_id_color_ojos_seq', 8, true);


--
-- Name: color_principal_id_color_principal_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.color_principal_id_color_principal_seq', 18, true);


--
-- Name: compuesto_id_compuesto_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.compuesto_id_compuesto_seq', 9999999, true);


--
-- Name: condicionespecial_id_condicioncond_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.condicionespecial_id_condicioncond_seq', 3, true);


--
-- Name: contacto_emergencia_id_contemer_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.contacto_emergencia_id_contemer_seq', 22, true);


--
-- Name: contenido_paquete_id_contenido_paquete_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.contenido_paquete_id_contenido_paquete_seq', 76, true);


--
-- Name: datos_facturacion_id_datos_facturacion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.datos_facturacion_id_datos_facturacion_seq', 20, true);


--
-- Name: detalle_estancia_id_estancia_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.detalle_estancia_id_estancia_seq', 7, true);


--
-- Name: direccion_id_direccion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.direccion_id_direccion_seq', 22, true);


--
-- Name: dueno_id_dueno_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.dueno_id_dueno_seq', 22, true);


--
-- Name: empleado_id_empleado_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.empleado_id_empleado_seq', 28, true);


--
-- Name: enfermedad_id_enfermedadenf_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.enfermedad_id_enfermedadenf_seq', 79, true);


--
-- Name: entidad_federativa_id_entidad_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.entidad_federativa_id_entidad_seq', 15, true);


--
-- Name: especie_id_especie_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.especie_id_especie_seq', 4, true);


--
-- Name: esquema_id_esquemaesq_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.esquema_id_esquemaesq_seq', 55, true);


--
-- Name: estado_id_estadoestado_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.estado_id_estadoestado_seq', 2, true);


--
-- Name: estado_pago_id_estado_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.estado_pago_id_estado_pago_seq', 3, true);


--
-- Name: estado_reservacion_id_estado_reservacion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.estado_reservacion_id_estado_reservacion_seq', 7, true);


--
-- Name: estado_servicio_id_estado_servicio_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.estado_servicio_id_estado_servicio_seq', 6, true);


--
-- Name: estandares_iso_id_estandar_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.estandares_iso_id_estandar_seq', 3, true);


--
-- Name: grupo_animal_id_grupo_animal_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.grupo_animal_id_grupo_animal_seq', 4, true);


--
-- Name: grupo_id_grupo_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.grupo_id_grupo_seq', 39, true);


--
-- Name: habitacion_id_habitacion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.habitacion_id_habitacion_seq', 150, true);


--
-- Name: laboratorio_id_laboratorio_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.laboratorio_id_laboratorio_seq', 157, true);


--
-- Name: mascota_alergia_id_mascota_alergia_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.mascota_alergia_id_mascota_alergia_seq', 8, true);


--
-- Name: mascota_chips_id_chip_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.mascota_chips_id_chip_seq', 5, true);


--
-- Name: mascota_enfermedad_id_mascota_enfermedad_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.mascota_enfermedad_id_mascota_enfermedad_seq', 1008, true);


--
-- Name: mascota_funcion_id_mascota_funcion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.mascota_funcion_id_mascota_funcion_seq', 10, true);


--
-- Name: mascota_id_mascotamasc_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.mascota_id_mascotamasc_seq', 22, true);


--
-- Name: mascota_identificador_id_mascota_identificador_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.mascota_identificador_id_mascota_identificador_seq', 4, true);


--
-- Name: mascota_llego_id_mascota_llego_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.mascota_llego_id_mascota_llego_seq', 7, true);


--
-- Name: mascota_patron_pelaje_id_mascota_patron_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.mascota_patron_pelaje_id_mascota_patron_seq', 19, true);


--
-- Name: mascota_tipo_id_mascota_tipo_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.mascota_tipo_id_mascota_tipo_seq', 5, true);


--
-- Name: medicamento_id_medicamento_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.medicamento_id_medicamento_seq', 1021, true);


--
-- Name: metodo_pago_id_metodo_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.metodo_pago_id_metodo_pago_seq', 3, true);


--
-- Name: municipio_id_municipio_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.municipio_id_municipio_seq', 15125, true);


--
-- Name: orden_servicio_id_orden_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.orden_servicio_id_orden_seq', 44, true);


--
-- Name: paquetes_id_paquete_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.paquetes_id_paquete_seq', 11, true);


--
-- Name: productom_id_productom_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.productom_id_productom_seq', 940, true);


--
-- Name: raza_id_raza_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.raza_id_raza_seq', 487, true);


--
-- Name: registro_alimentacion_id_alimentacion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.registro_alimentacion_id_alimentacion_seq', 3, true);


--
-- Name: registro_limpieza_id_limpieza_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.registro_limpieza_id_limpieza_seq', 2, true);


--
-- Name: registro_vacunacion_id_registro_vacunacion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.registro_vacunacion_id_registro_vacunacion_seq', 21, true);


--
-- Name: reservacion_id_reservacion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.reservacion_id_reservacion_seq', 11, true);


--
-- Name: revision_ingreso_id_revision_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.revision_ingreso_id_revision_seq', 2, true);


--
-- Name: rol_empleado_id_rol_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.rol_empleado_id_rol_seq', 6, true);


--
-- Name: rol_sistema_id_rol_sistema_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.rol_sistema_id_rol_sistema_seq', 3, true);


--
-- Name: servicios_id_servicio_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.servicios_id_servicio_seq', 32, true);


--
-- Name: sucursal_id_sucursal_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.sucursal_id_sucursal_seq', 3, true);


--
-- Name: tamano_id_tamano_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.tamano_id_tamano_seq', 10, true);


--
-- Name: telefono_id_telefono_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.telefono_id_telefono_seq', 26, true);


--
-- Name: tipo_alimento_id_tipo_alimento_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.tipo_alimento_id_tipo_alimento_seq', 23, true);


--
-- Name: tipo_asentamiento_id_tipo_asentamiento_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.tipo_asentamiento_id_tipo_asentamiento_seq', 21, true);


--
-- Name: tipo_chip_id_tipo_chip_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.tipo_chip_id_tipo_chip_seq', 3, true);


--
-- Name: tipo_patogeno_id_patogeno_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.tipo_patogeno_id_patogeno_seq', 9, true);


--
-- Name: tipo_vacuna_id_tipotipo_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.tipo_vacuna_id_tipotipo_seq', 24, true);


--
-- Name: tipos_habitacion_id_tipo_habitacion_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.tipos_habitacion_id_tipo_habitacion_seq', 10, true);


--
-- Name: tratamiento_id_tratamiento_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.tratamiento_id_tratamiento_seq', 1, true);


--
-- Name: usuario_sistema_id_usuario_sistema_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.usuario_sistema_id_usuario_sistema_seq', 54, true);


--
-- Name: vacuna_id_vacunavac_seq; Type: SEQUENCE SET; Schema: public; Owner: alex_ojitos
--

SELECT pg_catalog.setval('public.vacuna_id_vacunavac_seq', 55, true);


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

\unrestrict dAEHWU7K9EyZeH9l079I9B4n7BsJW6zs00It28ipZUT9z2W823EnvAoBx5P7ccJ

