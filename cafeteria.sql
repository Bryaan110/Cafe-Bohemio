-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 15-07-2025 a las 21:40:33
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
-- Base de datos: `cafeteria`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservaciones`
--

CREATE TABLE `reservaciones` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `hora` time DEFAULT NULL,
  `personas` int(11) DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reservaciones`
--

INSERT INTO `reservaciones` (`id`, `nombre`, `correo`, `fecha`, `hora`, `personas`, `fecha_registro`) VALUES
(1, 'brian', 'correo@correo.com', '2025-06-10', '15:50:00', 1, '2025-06-10 21:50:49'),
(5, 'Max', 'max@gmail.com', '2025-06-17', '17:00:00', 4, '2025-06-17 19:48:33'),
(6, 'Carlos', 'Carlos@gmail.com', '2025-06-20', '20:00:00', 3, '2025-06-20 00:05:45'),
(7, 'brian', 'brian@gmail.com', '2025-07-14', '23:06:00', 2, '2025-07-15 05:07:08'),
(8, 'brian', 'correo@correo.com', '2025-07-14', '23:15:00', 5, '2025-07-15 05:15:55'),
(9, 'brian', 'correo@correo.com', '2025-07-14', '23:15:00', 5, '2025-07-15 05:16:11'),
(10, 'brian', 'correo@correo.com', '2025-07-14', '23:15:00', 5, '2025-07-15 05:16:15'),
(11, 'brian', 'correo@correo.com', '2025-07-14', '23:15:00', 5, '2025-07-15 05:16:17'),
(12, 'brian', 'correo@correo.com', '2025-07-14', '23:15:00', 5, '2025-07-15 05:16:20'),
(13, 'brian', 'correo@correo.com', '2025-07-14', '23:15:00', 5, '2025-07-15 05:16:22'),
(14, 'brian', 'correo@correo.com', '2025-07-14', '23:15:00', 5, '2025-07-15 05:16:25'),
(15, 'brian', 'correo@correo.com', '2025-07-14', '23:15:00', 5, '2025-07-15 05:16:27'),
(16, 'brian', 'correo@correo.com', '2025-07-14', '23:15:00', 5, '2025-07-15 05:16:30'),
(17, 'brian', 'max@gmail.com', '2025-07-15', '12:19:00', 2, '2025-07-15 05:18:57'),
(18, 'brian', 'correo@correo.com', '2025-07-15', '00:27:00', 5, '2025-07-15 05:27:41'),
(19, 'brian', 'correo@correo.com', '2025-07-15', '00:27:00', 5, '2025-07-15 05:28:58'),
(20, 'brian', 'correo@correo.com', '2025-07-15', '00:27:00', 5, '2025-07-15 05:32:17'),
(21, 'brian', 'correo@correo.com', '2025-07-15', '00:27:00', 5, '2025-07-15 05:34:22'),
(22, 'Usuario0000', 'correo@correo.com', '2025-07-15', '00:27:00', 5, '2025-07-15 05:34:46'),
(23, 'Usuario0000', 'correo@correo.com', '2025-07-15', '00:27:00', 5, '2025-07-15 05:36:39'),
(24, 'Usuario0000', 'correo@correo.com', '2025-07-15', '00:27:00', 5, '2025-07-15 05:36:55'),
(25, 'Usuario0000', 'correo@correo.com', '2025-07-15', '00:27:00', 5, '2025-07-15 05:43:39'),
(26, 'Usuario0000', 'correo@correo.com', '2025-07-15', '00:27:00', 5, '2025-07-15 05:47:06'),
(27, 'Max', 'max@gmail.com', '2025-07-17', '13:49:00', 5, '2025-07-15 05:48:01'),
(28, 'Najera', 'josejovani@gmail.com', '2025-07-19', '13:53:00', 2, '2025-07-15 05:51:54'),
(29, 'Najera', 'josejovani@gmail.com', '2025-07-19', '13:53:00', 2, '2025-07-15 05:53:13'),
(30, 'brian', 'correo@correo.com', '2025-07-26', '14:56:00', 1, '2025-07-15 06:05:02'),
(31, 'brian', 'max@gmail.com', '2025-07-25', '02:09:00', 1, '2025-07-15 06:09:08'),
(32, 'Jose Manuel H', 'JoseManuel@gmail.com', '2025-07-19', '15:15:00', 2, '2025-07-15 18:59:44');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `reservaciones`
--
ALTER TABLE `reservaciones`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `reservaciones`
--
ALTER TABLE `reservaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
