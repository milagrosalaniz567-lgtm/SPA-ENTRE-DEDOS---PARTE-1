-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 21-10-2025 a las 05:04:42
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
-- Base de datos: `spa_entrededos`
--
CREATE DATABASE IF NOT EXISTS `spa_entrededos` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `spa_entrededos`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `codCli` int(11) NOT NULL,
  `dni` int(11) NOT NULL,
  `nombreCompleto` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `edad` int(11) DEFAULT NULL,
  `afecciones` varchar(255) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`codCli`, `dni`, `nombreCompleto`, `telefono`, `edad`, `afecciones`, `estado`) VALUES
(1, 38123456, 'Juan Pérez García', '3572-999000', 35, 'Dolor lumbar', 1),
(2, 39234567, 'María González López', '3572-234567', 28, 'Estrés muscular', 1),
(3, 40345678, 'Carlos Martínez Rodríguez', '3572-345678', 45, 'Contracturas cervicales', 1),
(4, 41456789, 'Ana Silva Fernández', '3572-456789', 32, 'Ninguna', 1),
(5, 50123456, 'Lucas Fernández', '3572-555666', 40, 'Ninguna', 1),
(6, 51234567, 'Valentina Torres', '3572-666777', 29, 'Estrés', 1),
(7, 52345678, 'Roberto Sánchez', '3572-777888', 55, 'Contracturas', 1),
(26, 60123456, 'Lucas Fernández', '3572-555666', 40, 'Ninguna', 1),
(27, 61234567, 'Valentina Torres', '3572-666777', 29, 'Estrés', 1),
(28, 62345678, 'Roberto Sánchez', '3572-777888', 55, 'Contracturas', 1),
(32, 63345678, 'Pablo Mango', '3572-888999', 35, 'Ninguna', 1),
(33, 70123456, 'Cristian Rivero', '3572-555666', 40, 'Ninguna', 1),
(34, 71234567, 'Milagros Alaniz', '3572-666777', 29, 'Estrés', 1),
(35, 72345678, 'Alejo Mango', '3572-777888', 55, 'Contracturas', 1),
(36, 73345679, 'Pablo Mango', '3572-888999', 35, 'Ninguna', 1),
(41, 80123456, 'Cristian Rivero', '3572-555666', 40, 'Ninguna', 1),
(42, 81234567, 'Milagros Alaniz', '3572-666777', 29, 'Estrés', 1),
(43, 82345678, 'Alejo Mango', '3572-777888', 55, 'Contracturas', 1),
(44, 83345679, 'Pablo Mango', '3572-888999', 35, 'Ninguna', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `consultorio`
--

CREATE TABLE `consultorio` (
  `nroConsultorio` int(11) NOT NULL,
  `usos` varchar(100) DEFAULT NULL,
  `equipamiento` varchar(255) DEFAULT NULL,
  `apto` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `consultorio`
--

INSERT INTO `consultorio` (`nroConsultorio`, `usos`, `equipamiento`, `apto`) VALUES
(1, 'Masajes generales', 'Camilla, toallas, aceites aromáticos', 1),
(2, 'Tratamientos faciales', 'Camilla especial, máquinas de vapor', 1),
(3, 'Tratamientos corporales', 'Camilla grande, accesorios de exfoliación', 1),
(4, 'Relajación', 'Colchoneta, almohadas', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `dia_de_spa`
--

CREATE TABLE `dia_de_spa` (
  `codPack` int(11) NOT NULL,
  `codCli` int(11) NOT NULL,
  `fechaHora` datetime NOT NULL,
  `preferencias` varchar(255) DEFAULT NULL,
  `monto` decimal(10,2) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `instalacion`
--

CREATE TABLE `instalacion` (
  `codInstal` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `detalleUso` varchar(255) DEFAULT NULL,
  `precio30m` decimal(10,2) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `instalacion`
--

INSERT INTO `instalacion` (`codInstal`, `nombre`, `detalleUso`, `precio30m`, `estado`) VALUES
(1, 'Jacuzzi', 'Bañera con chorros de agua a presión', 1500.00, 1),
(2, 'Sauna', 'Habitación con vapor de agua caliente', 1200.00, 1),
(3, 'Piscina climatizada', 'Piscina con agua a temperatura agradable', 1800.00, 1),
(4, 'Zona Relax', 'Espacio tranquilo con tumbonas', 800.00, 1),
(5, 'Baño Turco', 'Ambiente con vapor controlado', 1300.00, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `masajista`
--

CREATE TABLE `masajista` (
  `matricula` int(11) NOT NULL,
  `nombreApe` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `especialidad` varchar(50) NOT NULL,
  `estado` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `masajista`
--

INSERT INTO `masajista` (`matricula`, `nombreApe`, `telefono`, `especialidad`, `estado`) VALUES
(1, 'Pedro López', '3572-111111', 'corporal', 1),
(2, 'Sofía Ramírez', '3572-222222', 'facial', 1),
(3, 'Martín Gómez', '3572-333333', 'relajación', 1),
(4, 'Lucía Díaz', '3572-444444', 'estético', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sesion`
--

CREATE TABLE `sesion` (
  `codSesion` int(11) NOT NULL,
  `codPack` int(11) NOT NULL,
  `codTratam` int(11) NOT NULL,
  `matricula` int(11) NOT NULL,
  `nroConsultorio` int(11) DEFAULT NULL,
  `fechaHoraInicio` datetime NOT NULL,
  `fechaHoraFin` datetime NOT NULL,
  `estado` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sesion_instalacion`
--

CREATE TABLE `sesion_instalacion` (
  `codSesion` int(11) NOT NULL,
  `codInstal` int(11) NOT NULL,
  `duracion` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tratamiento`
--

CREATE TABLE `tratamiento` (
  `codTratam` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `detalle` varchar(255) DEFAULT NULL,
  `duracion` int(11) DEFAULT NULL,
  `costo` decimal(10,2) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tratamiento`
--

INSERT INTO `tratamiento` (`codTratam`, `nombre`, `tipo`, `detalle`, `duracion`, `costo`, `activo`) VALUES
(1, 'Masaje Sueco', 'corporal', 'Terapia de relajación de cuerpo completo con presión ligera a media', 60, 2500.00, 1),
(2, 'Masaje de Tejido Profundo', 'corporal', 'Para aliviar tensión muscular crónica', 90, 3500.00, 1),
(3, 'Facial Básico', 'facial', 'Limpieza profunda, exfoliación y mascarilla', 60, 2000.00, 1),
(4, 'Facial Avanzado', 'facial', 'Tratamiento antienvejecimiento', 90, 3000.00, 1),
(5, 'Relajación Total', 'relajación', 'Masaje completo con aromaterapia', 120, 4000.00, 1),
(6, 'Manicura', 'estético', 'Manicura completa con esmaltado', 45, 1500.00, 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`codCli`),
  ADD UNIQUE KEY `dni` (`dni`);

--
-- Indices de la tabla `consultorio`
--
ALTER TABLE `consultorio`
  ADD PRIMARY KEY (`nroConsultorio`);

--
-- Indices de la tabla `dia_de_spa`
--
ALTER TABLE `dia_de_spa`
  ADD PRIMARY KEY (`codPack`),
  ADD KEY `codCli` (`codCli`);

--
-- Indices de la tabla `instalacion`
--
ALTER TABLE `instalacion`
  ADD PRIMARY KEY (`codInstal`);

--
-- Indices de la tabla `masajista`
--
ALTER TABLE `masajista`
  ADD PRIMARY KEY (`matricula`);

--
-- Indices de la tabla `sesion`
--
ALTER TABLE `sesion`
  ADD PRIMARY KEY (`codSesion`),
  ADD KEY `codPack` (`codPack`),
  ADD KEY `codTratam` (`codTratam`),
  ADD KEY `matricula` (`matricula`),
  ADD KEY `nroConsultorio` (`nroConsultorio`);

--
-- Indices de la tabla `sesion_instalacion`
--
ALTER TABLE `sesion_instalacion`
  ADD PRIMARY KEY (`codSesion`,`codInstal`),
  ADD KEY `codInstal` (`codInstal`);

--
-- Indices de la tabla `tratamiento`
--
ALTER TABLE `tratamiento`
  ADD PRIMARY KEY (`codTratam`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `codCli` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT de la tabla `consultorio`
--
ALTER TABLE `consultorio`
  MODIFY `nroConsultorio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `dia_de_spa`
--
ALTER TABLE `dia_de_spa`
  MODIFY `codPack` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `instalacion`
--
ALTER TABLE `instalacion`
  MODIFY `codInstal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `masajista`
--
ALTER TABLE `masajista`
  MODIFY `matricula` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `sesion`
--
ALTER TABLE `sesion`
  MODIFY `codSesion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `tratamiento`
--
ALTER TABLE `tratamiento`
  MODIFY `codTratam` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `dia_de_spa`
--
ALTER TABLE `dia_de_spa`
  ADD CONSTRAINT `dia_de_spa_ibfk_1` FOREIGN KEY (`codCli`) REFERENCES `cliente` (`codCli`);

--
-- Filtros para la tabla `sesion`
--
ALTER TABLE `sesion`
  ADD CONSTRAINT `sesion_ibfk_1` FOREIGN KEY (`codPack`) REFERENCES `dia_de_spa` (`codPack`),
  ADD CONSTRAINT `sesion_ibfk_2` FOREIGN KEY (`codTratam`) REFERENCES `tratamiento` (`codTratam`),
  ADD CONSTRAINT `sesion_ibfk_3` FOREIGN KEY (`matricula`) REFERENCES `masajista` (`matricula`),
  ADD CONSTRAINT `sesion_ibfk_4` FOREIGN KEY (`nroConsultorio`) REFERENCES `consultorio` (`nroConsultorio`);

--
-- Filtros para la tabla `sesion_instalacion`
--
ALTER TABLE `sesion_instalacion`
  ADD CONSTRAINT `sesion_instalacion_ibfk_1` FOREIGN KEY (`codSesion`) REFERENCES `sesion` (`codSesion`),
  ADD CONSTRAINT `sesion_instalacion_ibfk_2` FOREIGN KEY (`codInstal`) REFERENCES `instalacion` (`codInstal`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
