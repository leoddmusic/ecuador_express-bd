-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 13-08-2025 a las 23:16:13
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `ecuador_express`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL COMMENT 'PK de cliente',
  `cedula_ruc` varchar(13) NOT NULL COMMENT 'Identificación única del remitente',
  `nombres_completos` varchar(120) NOT NULL COMMENT 'Nombre y apellidos del remitente',
  `correo` varchar(100) DEFAULT NULL COMMENT 'Correo de contacto',
  `direccion` varchar(150) DEFAULT NULL COMMENT 'Dirección del remitente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Remitentes que generan envíos';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `conductor`
--

CREATE TABLE `conductor` (
  `id_conductor` int(11) NOT NULL COMMENT 'PK de conductor',
  `nombres` varchar(120) NOT NULL COMMENT 'Nombre completo',
  `licencia` varchar(20) NOT NULL COMMENT 'Número de licencia (único)',
  `telefono` varchar(20) DEFAULT NULL COMMENT 'Teléfono de contacto'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Conductores responsables de los despachos';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `despacho`
--

CREATE TABLE `despacho` (
  `id_despacho` int(11) NOT NULL COMMENT 'PK de despacho',
  `fecha_salida` datetime NOT NULL COMMENT 'Fecha/hora de salida',
  `fecha_llegada_prog` datetime DEFAULT NULL COMMENT 'Fecha/hora estimada de llegada',
  `estado` enum('Planificado','En ruta','Arribado','Cerrado','Cancelado') NOT NULL DEFAULT 'Planificado' COMMENT 'Estado del despacho',
  `origen_oficina_id` int(11) NOT NULL COMMENT 'FK → oficina.id_oficina (origen del tramo)',
  `destino_oficina_id` int(11) NOT NULL COMMENT 'FK → oficina.id_oficina (destino del tramo)',
  `vehiculo_id` int(11) NOT NULL COMMENT 'FK → vehiculo.id_vehiculo',
  `conductor_id` int(11) NOT NULL COMMENT 'FK → conductor.id_conductor'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Despachos/rutas que transportan envíos entre oficinas';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `despacho_envio`
--

CREATE TABLE `despacho_envio` (
  `id_despacho` int(11) NOT NULL COMMENT 'FK → despacho.id_despacho',
  `id_envio` int(11) NOT NULL COMMENT 'FK → envio.id_envio'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Relación M:N entre despachos y envíos';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `destinatario`
--

CREATE TABLE `destinatario` (
  `id_destinatario` int(11) NOT NULL COMMENT 'PK de destinatario',
  `cedula_ruc` varchar(13) NOT NULL COMMENT 'Identificación del receptor',
  `nombres_completos` varchar(120) NOT NULL COMMENT 'Nombre y apellidos del receptor',
  `telefono` varchar(20) DEFAULT NULL COMMENT 'Teléfono del receptor',
  `direccion` varchar(150) DEFAULT NULL COMMENT 'Dirección del receptor'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Personas que reciben los envíos';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `envio`
--

CREATE TABLE `envio` (
  `id_envio` int(11) NOT NULL COMMENT 'PK de envío',
  `numero_guia` varchar(30) NOT NULL COMMENT 'Número de guía único y visible',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp() COMMENT 'Fecha/hora de creación',
  `tipo_entrega` enum('Ocurre','Domicilio') NOT NULL COMMENT 'Modo de entrega',
  `observaciones` varchar(255) DEFAULT NULL COMMENT 'Notas: frágil, manejar con cuidado, etc.',
  `valor_declarado` decimal(10,2) DEFAULT NULL COMMENT 'Valor asegurado (si aplica)',
  `tiene_seguro` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1=con seguro, 0=sin seguro',
  `id_remitente` int(11) NOT NULL COMMENT 'FK → cliente.id_cliente',
  `id_destinatario` int(11) NOT NULL COMMENT 'FK → destinatario.id_destinatario',
  `origen_oficina_id` int(11) NOT NULL COMMENT 'FK → oficina.id_oficina (origen)',
  `destino_oficina_id` int(11) NOT NULL COMMENT 'FK → oficina.id_oficina (destino)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Envíos con guía, remitente/destinatario y oficinas de origen/destino';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `envio_item`
--

CREATE TABLE `envio_item` (
  `id_item` int(11) NOT NULL COMMENT 'PK del ítem',
  `id_envio` int(11) NOT NULL COMMENT 'FK → envio.id_envio',
  `descripcion` varchar(120) NOT NULL COMMENT 'Descripción del contenido (p.ej. Laptop)',
  `cantidad` int(10) UNSIGNED NOT NULL COMMENT 'Unidades (>0)',
  `peso_kg` decimal(8,3) NOT NULL COMMENT 'Peso en kilogramos',
  `volumen_cm3` int(10) UNSIGNED DEFAULT NULL COMMENT 'Volumen aproximado (cm³)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Detalle de contenido declarado por envío';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `oficina`
--

CREATE TABLE `oficina` (
  `id_oficina` int(11) NOT NULL COMMENT 'PK de oficina',
  `nombre` varchar(80) NOT NULL COMMENT 'Nombre de la oficina',
  `ciudad` varchar(80) NOT NULL COMMENT 'Ciudad donde opera',
  `direccion` varchar(150) NOT NULL COMMENT 'Dirección física'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Catálogo de oficinas: origen/destino y ubicación de eventos';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tracking_evento`
--

CREATE TABLE `tracking_evento` (
  `id_evento` int(11) NOT NULL COMMENT 'PK del evento de tracking',
  `id_envio` int(11) NOT NULL COMMENT 'FK → envio.id_envio',
  `fecha_hora` datetime NOT NULL COMMENT 'Marca de tiempo del evento',
  `estado` enum('Registrado','En oficina origen','En tránsito','En oficina intermedia','En oficina destino','Listo para retirar','En reparto','Entregado','Incidencia','Devuelto') NOT NULL COMMENT 'Estado del envío en este evento',
  `id_oficina` int(11) DEFAULT NULL COMMENT 'Oficina asociada (NULL si va en tránsito)',
  `notas` varchar(255) DEFAULT NULL COMMENT 'Observaciones del evento'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Línea de tiempo (tracking) del envío';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculo`
--

CREATE TABLE `vehiculo` (
  `id_vehiculo` int(11) NOT NULL COMMENT 'PK de vehículo',
  `placa` varchar(10) NOT NULL COMMENT 'Placa única del vehículo',
  `tipo` enum('Camion','Furgon','Moto','Otro') NOT NULL COMMENT 'Tipo de unidad',
  `capacidad_kg` int(10) UNSIGNED DEFAULT NULL COMMENT 'Capacidad de carga (kg)',
  `estado` enum('Activo','Mantenimiento','Baja') NOT NULL DEFAULT 'Activo' COMMENT 'Estado operativo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Vehículos asignados a despachos';

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD UNIQUE KEY `uq_cliente_ident` (`cedula_ruc`);

--
-- Indices de la tabla `conductor`
--
ALTER TABLE `conductor`
  ADD PRIMARY KEY (`id_conductor`),
  ADD UNIQUE KEY `uq_conductor_lic` (`licencia`);

--
-- Indices de la tabla `despacho`
--
ALTER TABLE `despacho`
  ADD PRIMARY KEY (`id_despacho`),
  ADD KEY `ix_des_origen` (`origen_oficina_id`),
  ADD KEY `ix_des_destino` (`destino_oficina_id`),
  ADD KEY `ix_des_vehiculo` (`vehiculo_id`),
  ADD KEY `ix_des_conductor` (`conductor_id`);

--
-- Indices de la tabla `despacho_envio`
--
ALTER TABLE `despacho_envio`
  ADD PRIMARY KEY (`id_despacho`,`id_envio`),
  ADD KEY `fk_de_envio` (`id_envio`);

--
-- Indices de la tabla `destinatario`
--
ALTER TABLE `destinatario`
  ADD PRIMARY KEY (`id_destinatario`),
  ADD UNIQUE KEY `uq_destinatario_ident` (`cedula_ruc`);

--
-- Indices de la tabla `envio`
--
ALTER TABLE `envio`
  ADD PRIMARY KEY (`id_envio`),
  ADD UNIQUE KEY `uq_envio_guia` (`numero_guia`),
  ADD KEY `ix_envio_remitente` (`id_remitente`),
  ADD KEY `ix_envio_destinatario` (`id_destinatario`),
  ADD KEY `ix_envio_origen` (`origen_oficina_id`),
  ADD KEY `ix_envio_destino` (`destino_oficina_id`);

--
-- Indices de la tabla `envio_item`
--
ALTER TABLE `envio_item`
  ADD PRIMARY KEY (`id_item`),
  ADD KEY `ix_item_envio` (`id_envio`);

--
-- Indices de la tabla `oficina`
--
ALTER TABLE `oficina`
  ADD PRIMARY KEY (`id_oficina`),
  ADD UNIQUE KEY `uq_oficina_nombre_ciudad` (`nombre`,`ciudad`);

--
-- Indices de la tabla `tracking_evento`
--
ALTER TABLE `tracking_evento`
  ADD PRIMARY KEY (`id_evento`),
  ADD KEY `ix_te_envio` (`id_envio`,`fecha_hora`),
  ADD KEY `ix_te_oficina` (`id_oficina`);

--
-- Indices de la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  ADD PRIMARY KEY (`id_vehiculo`),
  ADD UNIQUE KEY `uq_vehiculo_placa` (`placa`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK de cliente';

--
-- AUTO_INCREMENT de la tabla `conductor`
--
ALTER TABLE `conductor`
  MODIFY `id_conductor` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK de conductor';

--
-- AUTO_INCREMENT de la tabla `despacho`
--
ALTER TABLE `despacho`
  MODIFY `id_despacho` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK de despacho';

--
-- AUTO_INCREMENT de la tabla `destinatario`
--
ALTER TABLE `destinatario`
  MODIFY `id_destinatario` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK de destinatario';

--
-- AUTO_INCREMENT de la tabla `envio`
--
ALTER TABLE `envio`
  MODIFY `id_envio` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK de envío';

--
-- AUTO_INCREMENT de la tabla `envio_item`
--
ALTER TABLE `envio_item`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK del ítem';

--
-- AUTO_INCREMENT de la tabla `oficina`
--
ALTER TABLE `oficina`
  MODIFY `id_oficina` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK de oficina';

--
-- AUTO_INCREMENT de la tabla `tracking_evento`
--
ALTER TABLE `tracking_evento`
  MODIFY `id_evento` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK del evento de tracking';

--
-- AUTO_INCREMENT de la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  MODIFY `id_vehiculo` int(11) NOT NULL AUTO_INCREMENT COMMENT 'PK de vehículo';

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `despacho`
--
ALTER TABLE `despacho`
  ADD CONSTRAINT `fk_des_conductor` FOREIGN KEY (`conductor_id`) REFERENCES `conductor` (`id_conductor`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_des_destino` FOREIGN KEY (`destino_oficina_id`) REFERENCES `oficina` (`id_oficina`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_des_origen` FOREIGN KEY (`origen_oficina_id`) REFERENCES `oficina` (`id_oficina`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_des_vehiculo` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculo` (`id_vehiculo`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `despacho_envio`
--
ALTER TABLE `despacho_envio`
  ADD CONSTRAINT `fk_de_despacho` FOREIGN KEY (`id_despacho`) REFERENCES `despacho` (`id_despacho`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_de_envio` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `envio`
--
ALTER TABLE `envio`
  ADD CONSTRAINT `fk_envio_destinatario` FOREIGN KEY (`id_destinatario`) REFERENCES `destinatario` (`id_destinatario`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_envio_oficina_destino` FOREIGN KEY (`destino_oficina_id`) REFERENCES `oficina` (`id_oficina`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_envio_oficina_origen` FOREIGN KEY (`origen_oficina_id`) REFERENCES `oficina` (`id_oficina`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_envio_remitente` FOREIGN KEY (`id_remitente`) REFERENCES `cliente` (`id_cliente`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `envio_item`
--
ALTER TABLE `envio_item`
  ADD CONSTRAINT `fk_item_envio` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `tracking_evento`
--
ALTER TABLE `tracking_evento`
  ADD CONSTRAINT `fk_te_envio` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_te_oficina` FOREIGN KEY (`id_oficina`) REFERENCES `oficina` (`id_oficina`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
