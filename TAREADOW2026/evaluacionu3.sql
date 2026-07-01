-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-07-2026 a las 08:57:29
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
-- Base de datos: `evaluacionu3`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento`
--

CREATE TABLE `evento` (
  `id` int(11) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `lugar` varchar(150) NOT NULL,
  `imagen` varchar(255) NOT NULL,
  `valor` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `evento`
--

INSERT INTO `evento` (`id`, `titulo`, `fecha`, `lugar`, `imagen`, `valor`) VALUES
(1, 'Conferencia de Desarrollo Web', '2026-07-01 04:14:35', 'Santiago Centro', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOQBPrTazdmMOt4XIJ0Bx6dXZnIG9OBaMudkvLmPc2RQ&s=10', 25000.00),
(2, 'Taller de Vue y Nuxt', '2026-07-01 04:14:15', 'Universidad Tecnológica', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWrMK3NLPK-1jSB5cFhNz_Nl2NazJVgGzE2AgJ2FUMsQ&s=10', 18000.00),
(3, 'Seminario de Inteligencia Artificial', '2026-07-01 04:13:25', 'Centro de Convenciones', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuCuB-A3sRFMdnmCFzLhzE-jdkfCop8v1cuKDx5D2Fxw&s=10', 35000.00),
(4, 'Curso de Bases de Datos', '2026-07-01 04:14:53', 'INACAP', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShqON_u1aNwh20O8pb6c0O036jAVyIvFZcXMK1JLIBJQ&s=10', 22000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inscrito`
--

CREATE TABLE `inscrito` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `eventoId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `inscrito`
--

INSERT INTO `inscrito` (`id`, `email`, `nombre`, `apellido`, `eventoId`) VALUES
(1, 'juan.perez@gmail.com', 'Juan', 'Pérez', 1),
(2, 'juan.perez@gmail.com', 'Juan', 'Pérez', 3),
(3, 'maria.gonzalez@gmail.com', 'María', 'González', 2),
(4, 'carlos.rojas@gmail.com', 'Carlos', 'Rojas', 1),
(6, 'ana.lopez@gmail.com', 'Ana', 'López', 4),
(7, 'ana.lopez@gmail.com', 'Ana', 'López', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `email` varchar(100) NOT NULL,
  `password` varchar(60) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `rol` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`email`, `password`, `nombre`, `apellido`, `rol`) VALUES
('ivan@smartevents.cl', '$2b$10$cC1VhRKYPXBvJnAIjVuT7e.B5VUJqtwA0azXudsLY3u8Sfq9jT1cq', 'Ivan', 'Hormazabal', 'Staff'),
('staff@smartevents.cl', '$2b$10$nymiht/zVKrz2M64im.cV.3pgrBcDoJl8cNOejcwF1eDutKq8JNZO', 'María', 'González', 'Staff');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `_prisma_migrations`
--

CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `_prisma_migrations`
--

INSERT INTO `_prisma_migrations` (`id`, `checksum`, `finished_at`, `migration_name`, `logs`, `rolled_back_at`, `started_at`, `applied_steps_count`) VALUES
('6f4f19ec-4340-4997-8a24-3a0be9b81a05', 'a3be79cb1345906a3d6c91677427fd16317f5d629ccecbe3ce34adb23422761c', '2026-07-01 03:51:20.605', '20260701035120_init', NULL, NULL, '2026-07-01 03:51:20.536', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `evento`
--
ALTER TABLE `evento`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `inscrito`
--
ALTER TABLE `inscrito`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Inscrito_eventoId_fkey` (`eventoId`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `_prisma_migrations`
--
ALTER TABLE `_prisma_migrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `evento`
--
ALTER TABLE `evento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `inscrito`
--
ALTER TABLE `inscrito`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `inscrito`
--
ALTER TABLE `inscrito`
  ADD CONSTRAINT `Inscrito_eventoId_fkey` FOREIGN KEY (`eventoId`) REFERENCES `evento` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
