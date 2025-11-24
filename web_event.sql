-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 18, 2025 at 05:15 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `web_event`
--

-- --------------------------------------------------------

--
-- Table structure for table `alumni`
--

CREATE TABLE `alumni` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `posisi` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `alumni`
--

INSERT INTO `alumni` (`id`, `nama`, `posisi`, `deskripsi`, `foto`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Dr. Andi Pratama', 'CEO, TechnoLab Indonesia', 'Alumni tahun 2005 yang kini sukses memimpin perusahaan teknologi berskala nasional dengan inovasi berkelanjutan.', 'uploads/alumni/alumni1.jpg', 1, '2025-11-13 18:10:48', '2025-11-13 18:10:48'),
(2, 'Ir. Budi Santoso', 'Director, Green Energy Solutions', 'Aktif dalam pengembangan energi terbarukan dan pelestarian lingkungan di Indonesia dengan dedikasi tinggi.', 'uploads/alumni/alumni2.jpg', 1, '2025-11-13 18:10:48', '2025-11-13 18:10:48'),
(3, 'Prof. Siti Rahmawati', 'Professor, University of Tokyo', 'Kontributor penting dalam bidang riset bioteknologi dan akademisi berprestasi internasional.', 'uploads/alumni/alumni3.jpg', 1, '2025-11-13 18:10:48', '2025-11-13 18:10:48');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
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
-- Table structure for table `foto`
--

CREATE TABLE `foto` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `galery_id` int(11) NOT NULL,
  `file` varchar(255) NOT NULL,
  `judul` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `foto`
--

INSERT INTO `foto` (`id`, `galery_id`, `file`, `judul`) VALUES
(4, 6, 'uploads/foto/1762942262_ZsrV4nDC.jpg', 'Bangunan Utama (Main Hall / 본관)'),
(5, 7, 'uploads/foto/1762942928_QELWj7C8.png', 'Lapangan Utama (Main Square)'),
(6, 8, 'uploads/foto/1762943118_m4hio3O8.png', 'Perpustakaan Pusat (Central Library)'),
(7, 9, 'uploads/foto/1762943511_CETfZ1AY.png', 'KU Cinema Trap'),
(8, 10, 'uploads/foto/1762944228_JosMTmo2.png', 'Dongwon Global Leadership Hall'),
(9, 11, 'uploads/foto/1762944554_6Co7X7Xt.png', 'Taman'),
(10, 12, 'uploads/foto/1762945160_N0jSdQCe.png', 'Pagoda Batu Tiga Tingkat (Three-story Stone Pagoda)'),
(11, 13, 'uploads/foto/1762945475_wTLKMRse.png', 'Inchon Kim Seong-su'),
(12, 14, 'uploads/foto/1762945792_bUlOZBqm.jpg', 'Ok taecyeon'),
(13, 15, 'uploads/foto/1762946483_vK2HjkXD.png', 'Ko-Yon-Jeon (Korea-Yonsei Games)'),
(14, 17, 'uploads/foto/1762946793_pWAumSgV.jpg', 'Hi-IPSELENTI'),
(15, 18, 'uploads/foto/1763036460_wag2eKgr.jpg', 'Lee Je-hoon'),
(16, 21, 'uploads/foto/1763036912_A1hbXIia.png', 'Patung Harimau Universitas Korea'),
(17, 22, 'uploads/foto/1763086054_InVHLSjA.png', 'Korea University Central Plaza'),
(18, 23, 'uploads/foto/1763102649_Yd54qg00.png', 'Festival Menara Granit Besar (Suktap Daedong Festival)'),
(20, 25, 'uploads/foto/1763116349_D00NyeTt.jpg', 'The 4.18 Marathon'),
(21, 26, 'uploads/foto/1763116547_gt8vch73.jpg', 'International Students\' Festival (ISF)'),
(22, 27, 'uploads/foto/1763116969_FGsA2FDd.jpg', 'Park Hye-su'),
(23, 28, 'uploads/foto/1763119901_I24uEEyf.png', 'Tugu batu Yoon Dong-Ju (1917–1945)'),
(24, 29, 'uploads/foto/1763172954_iggI6ssV.jpg', 'Annual Ko-Yon-Jeon (Korea-Yonsei Games)'),
(25, 30, 'uploads/foto/1763120887_VcEjlbP8.png', 'Arsitektur Tradisional Korea di Kampus Korea University'),
(26, 31, 'uploads/foto/1763120960_k1RnLFQL.png', 'Gerbang Utama Gothik Korea University');

-- --------------------------------------------------------

--
-- Table structure for table `fotos`
--

CREATE TABLE `fotos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `galeri_id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `galery`
--

CREATE TABLE `galery` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_id` int(11) NOT NULL,
  `position` int(11) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `galery`
--

INSERT INTO `galery` (`id`, `post_id`, `position`, `status`) VALUES
(1, 1, 1, 1),
(2, 2, 1, 1),
(3, 3, 1, 1),
(4, 4, 1, 1),
(5, 5, 1, 1),
(6, 6, 1, 1),
(7, 7, 1, 1),
(8, 10, 1, 1),
(9, 11, 1, 1),
(10, 12, 1, 1),
(11, 13, 1, 1),
(12, 14, 1, 1),
(13, 15, 1, 1),
(14, 16, 1, 1),
(15, 17, 1, 1),
(16, 18, 1, 1),
(17, 19, 1, 1),
(18, 20, 1, 1),
(19, 21, 1, 1),
(20, 22, 1, 1),
(21, 23, 1, 1),
(22, 24, 1, 1),
(23, 25, 1, 1),
(24, 26, 1, 1),
(25, 27, 1, 1),
(26, 28, 1, 1),
(27, 29, 1, 1),
(28, 30, 1, 1),
(29, 31, 1, 1),
(30, 32, 1, 1),
(31, 33, 1, 1),
(32, 34, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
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
-- Table structure for table `job_batches`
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
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `judul`) VALUES
(2, 'View'),
(3, 'Building'),
(6, 'Alumni & Importants Figures'),
(7, 'Clubs & Communities'),
(8, 'Historical artifacts'),
(10, 'Academic Events');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_26_000802_create_petugas_table', 2),
(5, '2025_08_26_001023_create_kategori_table', 2),
(6, '2025_08_26_001048_create_profile_table', 2),
(7, '2025_08_26_001126_create_posts_table', 2),
(8, '2025_08_26_001216_create_galery_table', 2),
(9, '2025_08_26_001250_create_foto_table', 2),
(10, '2025_11_12_000001_create_fotos_table', 3),
(11, '2025_11_14_000001_create_alumni_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `petugas`
--

CREATE TABLE `petugas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `petugas`
--

INSERT INTO `petugas` (`id`, `username`, `password`, `created_at`, `updated_at`) VALUES
(1, 'Admin', '$2y$12$EBWQ.VosEn4ilRSkcyAxEu3IPmNidiZeysjNCGcHhd1.zJjeebMN.', '2025-08-25 18:39:13', '2025-08-25 18:39:13'),
(3, 'raa', '$2y$12$6iYuyNxn4pz1.tRunotZQutSllGRGIHvIRab8chrJl1E5VsH0/1Tq', '2025-11-11 23:11:55', '2025-11-11 23:11:55'),
(4, 'raaa@gmail.com', '$2y$12$2DHxwBKBMWv1DYcZlNjMV.lG9InuSoos0RI.D/iI4oWEUlTrlaAJ2', '2025-11-11 23:12:14', '2025-11-11 23:12:14');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `kategori_id` int(11) DEFAULT NULL,
  `isi` text NOT NULL,
  `petugas_id` int(11) DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `judul`, `kategori_id`, `isi`, `petugas_id`, `status`, `created_at`, `updated_at`) VALUES
(6, 'Bangunan Utama (Main Hall / 본관)', 3, 'Ini adalah bangunan paling ikonik di kampus Anam, sering disamakan dengan istana atau kastil dongeng. Dibangun dengan batu, bangunan ini memiliki menara jam yang khas dan pilar-pilar besar, menciptakan suasana klasik dan kuno. Pemandangan dari halaman depan, dengan latar belakang bangunan ini, adalah foto wajib bagi pengunjung.', 1, 'aktif', '2025-11-10 18:04:32', '2025-11-12 03:44:10'),
(7, 'Lapangan Utama (Main Square)', 2, 'Area terbuka yang luas ini dikelilingi oleh bangunan-bangunan indah bergaya Eropa. Saat musim gugur, dedaunan di sekitar lapangan berubah menjadi warna-warni (merah, oranye, kuning), menawarkan pemandangan yang sangat menakjubkan dan menjadi spot foto terbaik di kampus.', 1, 'aktif', '2025-11-10 18:32:03', '2025-11-11 17:17:10'),
(10, 'Perpustakaan Pusat (Central Library)', 3, 'Salah satu perpustakaan terbesar di Korea, bangunannya juga mengusung arsitektur Gotik yang mengesankan. Fasad batunya yang besar dan detail arsitektur yang rumit memberikan kesan megah dan intelektual.', 1, 'aktif', '2025-11-11 17:34:34', '2025-11-12 03:44:17'),
(11, 'KU Cinema Trap', 3, 'KU Cinema Trap adalah sebuah bioskop tunggal yang berlokasi di Media Center, Kampus Anam, Korea University, Seoul. Bioskop ini dikenal sebagai tempat utama untuk menayangkan film-film independen dan seni (arthouse films) dengan fokus pada karya-karya yang mungkin kurang terwakili di bioskop multiplex besar. Meskipun ukurannya kecil, dengan hanya satu ruang pemutaran, KU Cinema Trap menawarkan lingkungan yang nyaman dan serius untuk mengapresiasi sinema, dan sering dikaitkan dengan upaya promosi film oleh Korean Film Council.', 1, 'aktif', '2025-11-12 03:31:32', '2025-11-12 03:31:32'),
(12, 'Dongwon Global Leadership Hall', 3, 'Bangunan tersebut adalah Dongwon Global Leadership Hall yang terletak di Korea University. Gedung dengan arsitektur batu bergaya Gotik yang khas ini berfungsi sebagai pusat layanan penting universitas, khususnya untuk komunitas internasional. Di dalamnya terdapat Global Services Center (GSC) yang menyediakan dukungan komprehensif (mulai dari visa, pendaftaran, hingga konseling) bagi mahasiswa asing, serta Global Leadership Development Center (GLDC) yang menyelenggarakan berbagai program untuk membentuk calon pemimpin global.', 1, 'aktif', '2025-11-12 03:43:05', '2025-11-12 03:43:05'),
(13, 'Halaman belakang', 2, '\"Jalur Maple Merah Menyala di Musim Gugur\", karena pemandangan didominasi oleh deretan pohon yang daunnya telah berubah menjadi warna merah terang dan oranye pekat. Kontras antara kanopi daun yang berwarna-warni dengan langit biru cerah menciptakan suasana yang tenang, romantis, dan sangat fotogenik, menjadikannya salah satu pemandangan paling dicari pada musim gugur.', 1, 'aktif', '2025-11-12 03:48:51', '2025-11-14 04:49:49'),
(14, 'Pagoda Batu Tiga Tingkat (Three-story Stone Pagoda)', 8, 'Pagoda Batu Tiga Tingkat yang ditemukan di Korea University adalah sebuah artefak bersejarah yang diyakini berasal dari Periode Goryeo (918–1392 M) atau setelahnya, dan kemungkinan dikenal sebagai Sinam-dong Seoktap (Pagoda Batu Sinam-dong). Struktur ini merupakan contoh dari pagoda batu khas Korea, yang berfungsi sebagai tempat penyimpanan relik atau simbol ajaran Buddha. Keberadaannya di tengah Kampus Anam, di antara bangunan-bangunan modern bergaya Gotik, berfungsi sebagai penanda sejarah (landmark) yang menyoroti perpaduan antara warisan budaya kuno Korea dengan institusi pendidikan kontemporer.', 1, 'aktif', '2025-11-12 03:58:56', '2025-11-12 03:58:56'),
(15, 'Inchon Kim Seong-su', 8, 'Inchon Kim Seong-su (1891–1955) adalah pendidik dan tokoh kemerdekaan Korea, dikenal sebagai Pendiri Korea University (melalui pengembangan Bosung College). Ia juga mendirikan surat kabar The Dong-A Ilbo dan menjabat sebagai Wakil Presiden Korea Selatan ke-2. Patung dadanya di kampus didirikan untuk menghormati kontribusinya yang vital dalam pendidikan dan nasionalisme Korea.', 1, 'aktif', '2025-11-12 04:04:04', '2025-11-12 04:04:04'),
(16, 'Ok taecyeon', 6, 'Ok Taecyeon, idol sekaligus aktor dari grup 2PM, merupakan lulusan Korea University. Selain piawai di panggung, ia membuktikan kemampuan aktingnya dalam Vincenzo dan Heartbeat. Dengan pendidikan yang baik, Ok Taecyeon menjadi contoh bahwa dunia hiburan dan akademis bisa berjalan beriringan.', 1, 'aktif', '2025-11-12 04:09:26', '2025-11-12 04:09:35'),
(17, 'Ko-Yon-Jeon (Korea-Yonsei Games)', 7, 'Ko-Yon-Jeon adalah kompetisi olahraga tahunan yang paling legendaris antara Korea University dan rival abadinya, Yonsei University, yang biasanya diadakan pada musim gugur. Acara ini melibatkan lima pertandingan resmi (Bisbol, Bola Basket, Hoki Es, Rugbi, dan Sepak Bola). Ko-Yon-Jeon adalah manifestasi tertinggi dari school spirit, di mana ribuan mahasiswa dari kedua kampus terlibat dalam sesi cheering masif yang sangat energik, menjadikannya acara budaya dan persaingan yang mengikat alumni serta mahasiswa dalam kebanggaan institusional.', 1, 'aktif', '2025-11-12 04:20:28', '2025-11-12 04:20:28'),
(19, 'Hi-IPSELENTI', 7, 'IPSELENTI adalah festival musik dan pertunjukan eksklusif Korea University yang diadakan di musim semi (sekitar bulan Mei), yang menampilkan artis-artis K-Pop ternama, performance klub mahasiswa, dan diakhiri dengan pesta kembang api besar-besaran, yang merupakan puncak dari perayaan musim semi (Daedongje) dan berfungsi untuk menyatukan seluruh mahasiswa dalam kebanggaan universitas.', 1, 'aktif', '2025-11-12 04:27:43', '2025-11-12 04:27:43'),
(20, 'Lee Je-hoon', 6, 'Lee Je-hoon memulai perjalanan akademisnya di Korea University, salah satu institusi paling bergengsi di Korea, dengan mengambil jurusan Bioteknologi. Namun, meskipun berada di universitas top, ia menyadari bahwa passion sejatinya adalah akting. Dengan tekad yang kuat, Lee Je-hoon membuat keputusan signifikan untuk keluar dari Korea University dan mendaftarkan diri di Korea National University of Arts (K-Arts) untuk mengejar seni peran secara profesional, sebuah langkah yang akhirnya terbayar dengan kesuksesan kritisnya sebagai aktor utama dalam drama populer seperti Signal dan Taxi Driver', 1, 'aktif', '2025-11-12 17:22:46', '2025-11-12 17:22:46'),
(23, 'Patung Harimau Universitas Korea', 8, 'Patung ini merupakan salah satu simbol paling ikonik dari Universitas Korea (KU) dan didirikan pada Februari 1965, berkat dana yang dikumpulkan oleh para mahasiswa KU sendiri. Patung tersebut menampilkan seekor harimau yang duduk di atas bola dunia, melambangkan semangat, keberanian, dan martabat harimau—hewan totem Korea—yang juga menjadi maskot universitas. Patung ini juga mencerminkan aspirasi komunitas KU untuk memimpin dan menginspirasi dunia berdasarkan tradisi dan semangat universitas yang didirikan untuk menyelamatkan bangsa melalui pendidikan.', 1, 'aktif', '2025-11-13 05:27:59', '2025-11-13 05:27:59'),
(24, 'Korea University Central Plaza', 3, 'Korea University Central Plaza (고려대학교 중앙광장, sering juga disebut Central Square) adalah sebuah fasilitas kampus bawah tanah yang luas dan terintegrasi di Korea University, Seoul, yang terletak di bawah lapangan terbuka kampus. Dibangun pada tahun 2000, Central Plaza berperan penting dalam menciptakan \"Car-less Campus\" dengan memindahkan berbagai fasilitas vital ke bawah tanah, memungkinkan lebih banyak ruang hijau dan pejalan kaki di atas permukaan. Bangunan ini menampung banyak fasilitas untuk mahasiswa, termasuk ruang kelas, ruang seminar, ruang baca/laptop, fasilitas kesehatan, bank, toko buku, toko alat tulis, toko kelontong, dan kantor layanan mahasiswa, menjadikannya pusat aktivitas dan kenyamanan yang menghubungkan berbagai bangunan kampus lainnya di sekitarnya melalui jaringan bawah tanah.', 1, 'aktif', '2025-11-13 19:06:57', '2025-11-13 19:06:57'),
(25, 'Festival Menara Granit Besar (Suktap Daedong Festival)', 10, 'Festival Menara Granit Besar, yang juga dikenal sebagai Suktap Daedong Festival, adalah perayaan keagamaan dan budaya tahunan yang sangat penting di Korea Selatan, khususnya terkait dengan kuil-kuil Buddha dan peninggalan bersejarah. Festival ini berpusat pada pemujaan atau penghormatan terhadap Menara Granit Besar (Suktap), sebuah pagoda batu yang monumental, sering kali di Kuil Mireuksa di Iksan, yang merupakan salah satu struktur batu terbesar dan tertua di Korea. Tujuannya adalah untuk menghidupkan kembali dan menghormati tradisi kuno yang melibatkan prosesi, ritual Buddha, pertunjukan budaya tradisional, dan kegiatan komunal, merayakan warisan sejarah dan spiritual yang diwakili oleh menara tersebut.', 1, 'aktif', '2025-11-13 23:43:38', '2025-11-13 23:43:38'),
(27, 'The 4.18 Marathon', 10, 'The 4.18 Marathon adalah acara tahunan yang sangat penting di Korea University (KU), diadakan setiap tanggal 18 April untuk mengenang patriotisme dan keberanian mahasiswa KU yang terlibat dalam gerakan demonstrasi bersejarah pada tanggal tersebut tahun 1960. Gerakan ini, di mana mahasiswa KU memimpin protes melawan rezim otoriter Presiden Rhee Syngman, menjadi katalisator bagi Revolusi April (4.19 Revolution) yang terjadi keesokan harinya. Dalam maraton simbolik ini, mahasiswa KU berlari dari gerbang utama kampus menuju Makam Nasional 19 April di Suyu-dong untuk memberikan penghormatan kepada para martir yang gugur dalam perjuangan demokratisasi Korea, menjadikannya bukan sekadar perlombaan, tetapi sebuah tradisi penghormatan sejarah.', 1, 'aktif', '2025-11-14 03:30:32', '2025-11-14 03:30:32'),
(28, 'International Students\' Festival (ISF)', 10, 'ISF adalah festival tahunan di Korea University yang diselenggarakan oleh mahasiswa internasional untuk merayakan keberagaman budaya. Acara ini menampilkan stan-stan budaya yang menyajikan makanan dan tradisi dari berbagai negara, serta menyuguhkan pertunjukan seni yang bertujuan memperkuat pertukaran dan ikatan antara mahasiswa internasional dan lokal.', 1, 'aktif', '2025-11-14 03:35:27', '2025-11-14 03:35:27'),
(29, 'Park Hye-su', 6, 'Park Hye-su adalah aktris dan penyanyi Korea Selatan lulusan Korea University (Sastra dan Bahasa Korea). Ia memulai karier dari ajang K-Pop Star 4 pada tahun 2014, sebelum beralih ke akting. Ia dikenal luas berkat perannya dalam drama Hello, My Twenties! (2016) dan film Swing Kids (2018), menunjukkan kemampuannya sebagai aktris multitalenta dengan latar belakang akademis yang kuat.', 1, 'aktif', '2025-11-14 03:41:24', '2025-11-14 03:41:24'),
(30, 'Tugu batu Yoon Dong-Ju (1917–1945)', 8, 'Tugu batu di Korea University ini adalah monumen penghormatan yang memuat puisi karya penyair patriotik Korea yang sangat dihormati, Yoon Dong-Ju (1917–1945), yang terkenal karena karya-karya yang penuh introspeksi dan kerinduan akan kemerdekaan selama masa pendudukan Jepang. Kehadiran monumen ini di kampus berfungsi sebagai simbol pengingat akan semangat nasionalisme, kepahlawanan intelektual, serta nilai-nilai moral yang terkandung dalam puisinya, khususnya puisi terkenalnya \"Seosi\" (Mukadimah).', 1, 'aktif', '2025-11-14 04:31:16', '2025-11-14 04:31:16'),
(31, 'Annual Ko-Yon-Jeon (Korea-Yonsei Games)', 10, 'Ko-Yon-Jeon (atau Yon-Ko-Jeon jika diselenggarakan oleh Yonsei University) adalah rangkaian kompetisi olahraga tahunan dan rivalitas paling terkenal di Korea Selatan, yang mempertemukan dua universitas swasta paling bergengsi, Korea University (Ko-dae) dan Yonsei University (Yon-dae). Acara ini diadakan setiap musim gugur (biasanya September atau Oktober) selama dua hari, dengan lima cabang olahraga utama: bisbol, bola basket, hoki es, rugbi, dan sepak bola. Ko-Yon-Jeon bukan hanya ajang atletik, tetapi juga festival besar yang ditandai dengan sorak-sorai yang riuh, pawai, dan perayaan besar-besaran, menjadikannya puncak kehidupan mahasiswa dan simbol persaingan yang bersahabat antara kedua institusi.', 1, 'aktif', '2025-11-14 04:35:19', '2025-11-14 04:35:19'),
(32, 'Arsitektur Tradisional Korea di Kampus Korea University', 2, 'Pemandangan yang menunjukkan perpaduan arsitektur Korea tradisional (Hanok) dengan lingkungan modern ini adalah bagian khas dari Universitas Korea (Korea University). Bangunan utamanya menampilkan atap melengkung berwarna-warni dan dinding batu bata yang megah, mengingatkan pada gaya bangunan bersejarah. Dikelilingi oleh halaman rumput hijau yang luas di bawah langit cerah, pemandangan ini tidak hanya menonjolkan suasana kampus yang asri tetapi juga komitmen universitas dalam melestarikan warisan budaya Korea di tengah modernitas pendidikan.', 1, 'aktif', '2025-11-14 04:46:51', '2025-11-14 04:46:51'),
(33, 'Gerbang Utama Gothik Korea University', 2, 'Gerbang Utama kampus Anam Korea University adalah simbol ikonik yang paling mudah dikenali, dirancang dengan arsitektur Gothik yang megah menyerupai benteng Eropa kuno. Gerbang batu besar ini, dengan lengkungan tegasnya, memberikan kesan keagungan dan prestise universitas. Selain berfungsi sebagai jalur masuk utama bagi mahasiswa, gerbang ini juga menjadi simbol visual utama Korea University dan latar belakang favorit untuk foto-foto kelulusan.', 1, 'aktif', '2025-11-14 04:49:00', '2025-11-14 04:49:00');

-- --------------------------------------------------------

--
-- Table structure for table `profile`
--

CREATE TABLE `profile` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `isi` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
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
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('OUN2BxNk1qdee3Vug13VVb6RXoe4FAkh7Uq9QqtK', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjlzSWtFYjRGVWxuUk9TUXRQbDNsOTBVa0ZZdFE5MEdabmhDYUYzWSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9kYXNoYm9hcmQiO319', 1763378334);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alumni`
--
ALTER TABLE `alumni`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `foto`
--
ALTER TABLE `foto`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fotos`
--
ALTER TABLE `fotos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fotos_galeri_id_foreign` (`galeri_id`);

--
-- Indexes for table `galery`
--
ALTER TABLE `galery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `petugas`
--
ALTER TABLE `petugas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `petugas_username_unique` (`username`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `profile`
--
ALTER TABLE `profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `alumni`
--
ALTER TABLE `alumni`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `foto`
--
ALTER TABLE `foto`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `fotos`
--
ALTER TABLE `fotos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `galery`
--
ALTER TABLE `galery`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `petugas`
--
ALTER TABLE `petugas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `profile`
--
ALTER TABLE `profile`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `fotos`
--
ALTER TABLE `fotos`
  ADD CONSTRAINT `fotos_galeri_id_foreign` FOREIGN KEY (`galeri_id`) REFERENCES `galery` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
