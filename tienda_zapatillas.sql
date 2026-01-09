-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 09-01-2026 a las 12:57:46
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `tienda_zapatillas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:3:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:13:\"ver productos\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:19:\"gestionar productos\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:18:\"gestionar usuarios\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}}s:5:\"roles\";a:2:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:5:\"admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:4:\"user\";s:1:\"c\";s:3:\"web\";}}}', 1768003351);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carritos`
--

CREATE TABLE `carritos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `carritos`
--

INSERT INTO `carritos` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(2, 1, '2026-01-08 08:04:36', '2026-01-08 08:04:36'),
(3, 8, '2026-01-08 23:34:08', '2026-01-08 23:34:08'),
(4, 17, '2026-01-08 23:47:30', '2026-01-08 23:47:30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito_producto`
--

CREATE TABLE `carrito_producto` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `carrito_id` bigint(20) UNSIGNED NOT NULL,
  `producto_id` bigint(20) UNSIGNED NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedidos`
--

CREATE TABLE `detalle_pedidos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pedido_id` bigint(20) UNSIGNED NOT NULL,
  `producto_id` bigint(20) UNSIGNED NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_03_005024_create_productos_table', 1),
(5, '2026_01_03_010421_create_carritos_table', 1),
(6, '2026_01_03_010453_create_pedidos_table', 1),
(7, '2026_01_03_010525_create_detalle_pedidos_table', 1),
(8, '2026_01_03_234229_create_carrito_producto_table', 1),
(9, '2026_01_05_133039_add_imagen_to_productos_table', 2),
(10, '2026_01_06_112640_create_permission_tables', 3),
(11, '2026_01_07_122625_create_pedido_producto_table', 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 6),
(2, 'App\\Models\\User', 8),
(2, 'App\\Models\\User', 18);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `estado` varchar(255) NOT NULL DEFAULT 'pendiente',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id`, `user_id`, `total`, `estado`, `created_at`, `updated_at`) VALUES
(3, 1, 237.45, 'pendiente', '2026-01-08 11:45:10', '2026-01-08 11:45:10'),
(4, 1, 99.06, 'pendiente', '2026-01-08 12:39:35', '2026-01-08 12:39:35'),
(5, 1, 224.74, 'pendiente', '2026-01-08 12:40:08', '2026-01-08 12:40:08'),
(6, 8, 205.98, 'pendiente', '2026-01-09 00:00:44', '2026-01-09 00:00:44');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido_producto`
--

CREATE TABLE `pedido_producto` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pedido_id` bigint(20) UNSIGNED NOT NULL,
  `producto_id` bigint(20) UNSIGNED NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pedido_producto`
--

INSERT INTO `pedido_producto` (`id`, `pedido_id`, `producto_id`, `cantidad`, `precio_unitario`, `created_at`, `updated_at`) VALUES
(5, 3, 56, 1, 138.39, '2026-01-08 11:45:10', '2026-01-08 11:45:10'),
(7, 5, 56, 1, 138.39, '2026-01-08 12:40:08', '2026-01-08 12:40:08'),
(8, 5, 60, 1, 86.35, '2026-01-08 12:40:08', '2026-01-08 12:40:08'),
(9, 6, 56, 1, 150.00, '2026-01-09 00:00:44', '2026-01-09 00:00:44'),
(10, 6, 58, 1, 55.98, '2026-01-09 00:00:44', '2026-01-09 00:00:44');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'ver productos', 'web', '2026-01-06 10:42:34', '2026-01-06 10:42:34'),
(2, 'gestionar productos', 'web', '2026-01-06 10:42:34', '2026-01-06 10:42:34'),
(3, 'gestionar usuarios', 'web', '2026-01-06 10:42:34', '2026-01-06 10:42:34');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(8,2) NOT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `descripcion`, `precio`, `imagen`, `stock`, `created_at`, `updated_at`) VALUES
(56, 'Zapatilla Modelo nam', 'Et quidem cum eum harum molestiae et dolore ipsam.', 150.00, 'zapatilla3.jpg', 96, '2026-01-07 16:34:33', '2026-01-08 23:55:42'),
(57, 'Zapatilla Modelo nihil', 'Provident sed voluptatem ratione vero nostrum ut dolor voluptatibus sequi.', 89.40, 'zapatilla4.jpg', 73, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(58, 'Zapatilla Modelo deserunt', 'Earum rerum cupiditate provident saepe aperiam ex ratione temporibus quis hic fuga.', 55.98, 'zapatilla5.jpg', 52, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(59, 'Zapatilla Modelo omnis', 'Debitis eos laboriosam corporis consequatur molestias quae incidunt.', 102.16, 'zapatilla6.jpg', 94, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(60, 'Zapatilla Modelo dolor', 'Voluptates voluptas occaecati sint tempora omnis officia unde error magni deserunt.', 86.35, 'zapatilla7.jpg', 39, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(61, 'Zapatilla Modelo dolorum', 'Eos non mollitia non nisi quas molestiae et consequatur quos.', 91.43, 'zapatilla8.jpg', 17, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(62, 'Zapatilla Modelo pariatur', 'Iste iure laboriosam corrupti ipsum quos numquam in sequi voluptates cum vel dicta quaerat.', 132.88, 'zapatilla9.jpg', 91, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(63, 'Zapatilla Modelo rerum', 'Error autem aperiam eum qui voluptatem non dolorem accusantium sapiente.', 147.53, 'zapatilla10.jpg', 44, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(64, 'Zapatilla Modelo sint', 'Amet eos minus labore veritatis corporis repellendus deserunt quod.', 52.92, 'zapatilla1.jpg', 79, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(65, 'Zapatilla Modelo ea', 'Quia autem alias nihil necessitatibus doloribus sapiente.', 103.81, 'zapatilla2.jpg', 69, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(66, 'Zapatilla Modelo ad', 'Est sequi ut aliquid esse harum et sunt minima doloribus molestiae est expedita.', 144.55, 'zapatilla3.jpg', 99, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(67, 'Zapatilla Modelo ullam', 'Consectetur earum quis dolor sed voluptatem eius.', 136.65, 'zapatilla4.jpg', 99, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(68, 'Zapatilla Modelo rem', 'Quaerat temporibus sapiente temporibus molestiae autem voluptas et voluptas recusandae animi cupiditate ut vel.', 145.70, 'zapatilla5.jpg', 23, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(69, 'Zapatilla Modelo architecto', 'In voluptatibus ut dolorum voluptatibus provident dolores reprehenderit quaerat aut.', 124.17, 'zapatilla6.jpg', 33, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(70, 'Zapatilla Modelo veritatis', 'Fugit nesciunt consequatur inventore et et est.', 106.95, 'zapatilla7.jpg', 58, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(71, 'Zapatilla Modelo modi', 'Incidunt aut dicta blanditiis a necessitatibus voluptatum.', 104.47, 'zapatilla8.jpg', 99, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(72, 'Zapatilla Modelo nemo', 'Tenetur a asperiores labore commodi at recusandae et dolore numquam sunt mollitia quasi.', 56.64, 'zapatilla9.jpg', 21, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(73, 'Zapatilla Modelo mollitia', 'Et error sapiente perferendis ut nam ut.', 96.64, 'zapatilla10.jpg', 99, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(74, 'Zapatilla Modelo dolorem', 'Ex non sit temporibus molestiae repellendus et asperiores et autem perspiciatis magnam consequuntur aspernatur.', 93.75, 'zapatilla1.jpg', 53, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(75, 'Zapatilla Modelo qui', 'Veniam nihil suscipit eos cupiditate incidunt ratione excepturi et eius vitae illum.', 124.77, 'zapatilla2.jpg', 69, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(76, 'Zapatilla Modelo odio', 'Tempora harum quod dolorem vel est enim.', 143.91, 'zapatilla3.jpg', 70, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(77, 'Zapatilla Modelo praesentium', 'Nisi modi a ex magni ut sapiente autem cum et.', 82.63, 'zapatilla4.jpg', 91, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(78, 'Zapatilla Modelo a', 'Non cumque provident unde sit dolorem quaerat eos dolores accusantium et.', 86.02, 'zapatilla5.jpg', 27, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(79, 'Zapatilla Modelo beatae', 'Molestiae reprehenderit quia est sit quae sed voluptatibus voluptatem.', 106.91, 'zapatilla6.jpg', 53, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(80, 'Zapatilla Modelo voluptatibus', 'Enim rem velit fugiat et aut quibusdam ipsam aliquid adipisci quo ducimus.', 51.10, 'zapatilla7.jpg', 90, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(81, 'Zapatilla Modelo laudantium', 'Rem et praesentium quasi cupiditate similique hic est.', 58.45, 'zapatilla8.jpg', 34, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(82, 'Zapatilla Modelo molestias', 'Sunt sequi provident tempore est hic alias.', 123.07, 'zapatilla9.jpg', 76, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(83, 'Zapatilla Modelo autem', 'Facere mollitia dolorem nam asperiores aut repellendus nostrum accusantium atque soluta dolor tenetur et.', 53.25, 'zapatilla10.jpg', 13, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(84, 'Zapatilla Modelo fugiat', 'Quisquam et quisquam ipsum aspernatur voluptas quo vero fugiat pariatur quo.', 106.20, 'zapatilla1.jpg', 59, '2026-01-07 16:34:33', '2026-01-07 16:34:33'),
(86, 'zapatillas nova', 'este es un texto de prueba', 87.00, '1767920205_zapatilla11.jpg', 8, '2026-01-08 23:56:45', '2026-01-08 23:56:45');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'web', '2026-01-06 10:42:34', '2026-01-06 10:42:34'),
(2, 'user', 'web', '2026-01-06 10:42:34', '2026-01-06 10:42:34');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('ogpJJrNSjBRtuy4MgBXm8eFjMwVxnbUw1EnfZyah', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:146.0) Gecko/20100101 Firefox/146.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnZlT3lkZG00NGQzWmxKQ2dnV1ViVU1mRmFCeEdyYkFIWW5JcVB5ZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czoxMDoiYmllbnZlbmlkYSI7fX0=', 1767920538),
('ySBcB7ravVPkTBGkZ0oyvaS9pk4jannShS3MRKVQ', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:146.0) Gecko/20100101 Firefox/146.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGdjdTRIVnZabW5pWHNCTGpKd01GM0o5bGVOT0tzbHVnNXZkOVRoOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czoxMDoiYmllbnZlbmlkYSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1767959205);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` enum('admin','user','cliente','') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`) VALUES
(1, 'Admin', 'admin@admin.com', NULL, '$2y$12$F5tK0y7Wf6t2719ryFzzSOOL5QpTXQ.mA4pWl1hbY1x2P/lnhIX6S', 'c2Urih2fTBIRAwVf2ZXnN2AdwMykD13TeNTaa3BM7MC1V9RoytExyega6Frv', '2026-01-04 23:50:23', '2026-01-08 22:06:31', 'admin'),
(6, 'cliente1', 'cliente1@cliente.com', NULL, '$2y$12$lSYWkZcLgUNOSc5uJXNoo.J3NwyfThztMmpS5B5xOwD2cfLY57V/i', NULL, '2026-01-08 22:45:04', '2026-01-08 22:45:04', 'user'),
(8, 'Alicia Gutierrez', 'alicia@alicia.com', NULL, '$2y$12$1EDzGrLfUQrHCsnXieylo.BCkmnobl40yL0UdPGv6Lt6RNbWQIOPi', NULL, '2026-01-08 23:16:25', '2026-01-08 23:59:29', 'user'),
(9, 'Gustavo', 'gustavo@gustavo.com', NULL, '$2y$12$OjhebWwGHr7sm7XITKsgfes4blQ2seQPxZYhMh1IHXcvz6QbO4anC', NULL, '2026-01-08 23:19:58', '2026-01-08 23:19:58', 'user'),
(10, 'pedro', 'pedro@pedro.com', NULL, '$2y$12$XfKnBEk5xzrljCiZ/3i7Vu6w37tK68ShCzqOU4N5Fi3U.WingH9Q2', NULL, '2026-01-08 23:21:54', '2026-01-08 23:21:54', 'admin'),
(11, 'Juan', 'juan@juan.com', NULL, '$2y$12$yOyJFJ44qnP6P6kXtGAxTOYZI1a9pT1jUVrS1cEaEtnOGYNQap4au', NULL, '2026-01-08 23:25:05', '2026-01-08 23:25:05', 'admin'),
(12, 'Juanjo', 'juanjo@juanjo.com', NULL, '$2y$12$A0PjB0rnaHPEP8sgakEQB.G965cHZnwgP10ft5TmTVFGUXXk0k3Wu', NULL, '2026-01-08 23:27:23', '2026-01-08 23:27:23', 'admin'),
(13, 'juanpe', 'juanpe@juanpe.com', NULL, '$2y$12$Yp.ViLlvPbfHPSeF3HNinuw7pBbUHOk9MTovsktDPGZKstMN5KNNq', NULL, '2026-01-08 23:29:31', '2026-01-08 23:29:31', 'admin'),
(14, 'luis', 'luis@luis.com', NULL, '$2y$12$xIKFyHSwJEvtkFv3j.lTRuc8ASCL6nyeqgJedMyR0pIyoX.uKeXSe', NULL, '2026-01-08 23:36:13', '2026-01-08 23:36:13', 'admin'),
(15, 'anselmo', 'anselmo@anselmo.com', NULL, '$2y$12$dEzrn0gcSQNxLvSNVOZgkeh2Y5GdnhCPM7gE.gwgA4LjE6V2k8dU2', NULL, '2026-01-08 23:39:21', '2026-01-08 23:39:21', 'admin'),
(16, 'juanito juan', 'juanito@juan.com', NULL, '$2y$12$.t/baF2Sa5EN16Ux.MTeZuFWMGuiqtKhJEHd3fauEib..Zl.Eb.ei', NULL, '2026-01-08 23:42:10', '2026-01-08 23:42:10', 'user'),
(17, 'pepe1', 'pepe1@pepe.com', NULL, '$2y$12$avuhm3dNHza1B0d4ADU5fehODxelSbKfasLB0U5fG68y9aNLsa/kC', NULL, '2026-01-08 23:47:07', '2026-01-08 23:47:07', 'user'),
(18, 'maria', 'maria@maria.com', NULL, '$2y$12$5mVfwAGJy38shgMXztHwp.KCfp10tVNpCKMf9I0okpQzCvocqJxiy', NULL, '2026-01-08 23:49:21', '2026-01-08 23:49:21', 'admin');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `carritos`
--
ALTER TABLE `carritos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carritos_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `carrito_producto`
--
ALTER TABLE `carrito_producto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carrito_producto_carrito_id_foreign` (`carrito_id`),
  ADD KEY `carrito_producto_producto_id_foreign` (`producto_id`);

--
-- Indices de la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `detalle_pedidos_pedido_id_foreign` (`pedido_id`),
  ADD KEY `detalle_pedidos_producto_id_foreign` (`producto_id`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indices de la tabla `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indices de la tabla `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedidos_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `pedido_producto`
--
ALTER TABLE `pedido_producto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedido_producto_pedido_id_foreign` (`pedido_id`),
  ADD KEY `pedido_producto_producto_id_foreign` (`producto_id`);

--
-- Indices de la tabla `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indices de la tabla `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `carritos`
--
ALTER TABLE `carritos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `carrito_producto`
--
ALTER TABLE `carrito_producto`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `pedido_producto`
--
ALTER TABLE `pedido_producto`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `carritos`
--
ALTER TABLE `carritos`
  ADD CONSTRAINT `carritos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `carrito_producto`
--
ALTER TABLE `carrito_producto`
  ADD CONSTRAINT `carrito_producto_carrito_id_foreign` FOREIGN KEY (`carrito_id`) REFERENCES `carritos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carrito_producto_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  ADD CONSTRAINT `detalle_pedidos_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_pedidos_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `pedido_producto`
--
ALTER TABLE `pedido_producto`
  ADD CONSTRAINT `pedido_producto_pedido_id_foreign` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pedido_producto_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
