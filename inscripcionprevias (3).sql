-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 22-11-2022 a las 19:55:45
-- Versión del servidor: 10.4.22-MariaDB
-- Versión de PHP: 8.1.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `inscripcionprevias`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumno`
--

CREATE TABLE `alumno` (
  `DNIalumno` int(11) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `apellido` varchar(55) NOT NULL,
  `fecha_nac` datetime NOT NULL,
  `legajo` int(15) NOT NULL,
  `IDcurso` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contiene`
--

CREATE TABLE `contiene` (
  `IDmateria` int(11) NOT NULL,
  `IDcurso` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `curso`
--

CREATE TABLE `curso` (
  `IDcurso` int(11) NOT NULL,
  `anio` int(11) NOT NULL,
  `division` varchar(15) NOT NULL,
  `turno` varchar(25) NOT NULL,
  `IDpe` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inscripcion`
--

CREATE TABLE `inscripcion` (
  `notas` int(11) NOT NULL,
  `acta` int(11) NOT NULL,
  `mail` int(11) NOT NULL,
  `DNIalumno` int(11) NOT NULL,
  `IDmesa` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `inscripcion`
--

INSERT INTO `inscripcion` (`notas`, `acta`, `mail`, `DNIalumno`, `IDmesa`) VALUES
(0, 0, 0, 0, 0),
(0, 0, 0, 0, 0),
(0, 0, 0, 0, 0),
(0, 0, 0, 0, 0),
(0, 0, 0, 0, 0),
(0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materia`
--

CREATE TABLE `materia` (
  `IDmateria` int(11) NOT NULL,
  `codigo` int(11) NOT NULL,
  `nombreMateria` varchar(65) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `materia`
--

INSERT INTO `materia` (`IDmateria`, `codigo`, `nombreMateria`) VALUES
(33354, 6253, 'Matemática');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mesas`
--

CREATE TABLE `mesas` (
  `IDmesa` int(11) NOT NULL,
  `folio` int(11) NOT NULL,
  `libro` int(11) NOT NULL,
  `horario` double NOT NULL,
  `fecha` int(11) NOT NULL,
  `anioPrevia` int(11) NOT NULL,
  `IDmateria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personaleducativo`
--

CREATE TABLE `personaleducativo` (
  `DNIpe` int(11) NOT NULL,
  `nombre` varchar(25) NOT NULL,
  `apellido` varchar(35) NOT NULL,
  `fecha_nac` date NOT NULL,
  `cargo` varchar(35) NOT NULL,
  `esSecretaria` tinyint(1) NOT NULL,
  `esPreceptora` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumno`
--
ALTER TABLE `alumno`
  ADD PRIMARY KEY (`DNIalumno`),
  ADD KEY `IDcurso` (`IDcurso`);

--
-- Indices de la tabla `contiene`
--
ALTER TABLE `contiene`
  ADD KEY `IDcurso` (`IDcurso`),
  ADD KEY `IDmateria` (`IDmateria`);

--
-- Indices de la tabla `curso`
--
ALTER TABLE `curso`
  ADD PRIMARY KEY (`IDcurso`),
  ADD KEY `IDpe` (`IDpe`);

--
-- Indices de la tabla `materia`
--
ALTER TABLE `materia`
  ADD PRIMARY KEY (`IDmateria`);

--
-- Indices de la tabla `mesas`
--
ALTER TABLE `mesas`
  ADD PRIMARY KEY (`IDmesa`),
  ADD KEY `IDmateria` (`IDmateria`);

--
-- Indices de la tabla `personaleducativo`
--
ALTER TABLE `personaleducativo`
  ADD PRIMARY KEY (`DNIpe`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alumno`
--
ALTER TABLE `alumno`
  MODIFY `DNIalumno` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `curso`
--
ALTER TABLE `curso`
  MODIFY `IDcurso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `materia`
--
ALTER TABLE `materia`
  MODIFY `IDmateria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33355;

--
-- AUTO_INCREMENT de la tabla `mesas`
--
ALTER TABLE `mesas`
  MODIFY `IDmesa` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `personaleducativo`
--
ALTER TABLE `personaleducativo`
  MODIFY `DNIpe` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alumno`
--
ALTER TABLE `alumno`
  ADD CONSTRAINT `alumno_ibfk_1` FOREIGN KEY (`IDcurso`) REFERENCES `curso` (`IDcurso`);

--
-- Filtros para la tabla `contiene`
--
ALTER TABLE `contiene`
  ADD CONSTRAINT `contiene_ibfk_1` FOREIGN KEY (`IDcurso`) REFERENCES `curso` (`IDcurso`),
  ADD CONSTRAINT `contiene_ibfk_2` FOREIGN KEY (`IDmateria`) REFERENCES `materia` (`IDmateria`);

--
-- Filtros para la tabla `curso`
--
ALTER TABLE `curso`
  ADD CONSTRAINT `curso_ibfk_1` FOREIGN KEY (`IDpe`) REFERENCES `personaleducativo` (`DNIpe`);

--
-- Filtros para la tabla `mesas`
--
ALTER TABLE `mesas`
  ADD CONSTRAINT `mesas_ibfk_1` FOREIGN KEY (`IDmateria`) REFERENCES `materia` (`IDmateria`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
