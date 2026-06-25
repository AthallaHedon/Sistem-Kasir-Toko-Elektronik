-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 21 Jun 2026 pada 15.49
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_electronicshop`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_kategori`
--

CREATE TABLE `tb_kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_kategori`
--

INSERT INTO `tb_kategori` (`id_kategori`, `nama_kategori`) VALUES
(1, 'Handphone'),
(2, 'Laptop'),
(3, 'Kulkas'),
(4, 'Televisi'),
(5, 'Air Conditioner'),
(6, 'Mesin Cuci'),
(7, 'Kamera'),
(8, 'Tablet'),
(9, 'Kipas Angin'),
(10, 'Speaker');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_merk`
--

CREATE TABLE `tb_merk` (
  `id_merk` int(11) NOT NULL,
  `id_kategori` int(11) DEFAULT NULL,
  `nama_merk` varchar(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_merk`
--

INSERT INTO `tb_merk` (`id_merk`, `id_kategori`, `nama_merk`) VALUES
(1, 1, 'Samsung'),
(2, 1, 'Apple'),
(3, 1, 'Xiaomi'),
(4, 1, 'Oppo'),
(5, 1, 'Vivo'),
(6, 2, 'Asus'),
(7, 2, 'Lenovo'),
(8, 2, 'Dell'),
(9, 2, 'Acer'),
(10, 2, 'MSI'),
(11, 2, 'HP'),
(12, 3, 'Sharp'),
(13, 3, 'Polytron'),
(14, 3, 'LG'),
(15, 3, 'Panasonic'),
(16, 4, 'Sony'),
(17, 4, 'Samsung'),
(18, 4, 'LG'),
(19, 4, 'Polytron'),
(20, 5, 'Daikin'),
(21, 5, 'Panasonic'),
(22, 5, 'Sharp'),
(23, 6, 'LG'),
(24, 6, 'Sharp'),
(25, 6, 'Samsung'),
(26, 7, 'Canon'),
(27, 7, 'Nikon'),
(28, 7, 'Sony'),
(29, 7, 'Fujifilm'),
(30, 8, 'Apple iPad'),
(31, 8, 'Samsung Galaxy Tab'),
(32, 8, 'Huawei MatePad'),
(35, 9, 'Advance'),
(36, 10, 'JBL');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_pengguna`
--

CREATE TABLE `tb_pengguna` (
  `id_pengguna` int(11) NOT NULL,
  `nama_pengguna` varchar(100) DEFAULT NULL,
  `no_telp` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `role` enum('Admin','Kasir','Pelanggan') NOT NULL DEFAULT 'Pelanggan'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_pengguna`
--

INSERT INTO `tb_pengguna` (`id_pengguna`, `nama_pengguna`, `no_telp`, `email`, `password`, `alamat`, `role`) VALUES
(1, 'Aldi Athalla Putra', '089767162562', '04TPLP008@gmail.com', 'sayaakanlawan', 'Jakarta', 'Admin'),
(2, 'Muhammad Bintang', '0896716243178', 'bintang1234@gmail.com', '123456789', 'Rangkas', 'Kasir');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_produk`
--

CREATE TABLE `tb_produk` (
  `id_produk` int(11) NOT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `id_kategori` int(11) DEFAULT NULL,
  `id_merk` int(11) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_produk`
--

INSERT INTO `tb_produk` (`id_produk`, `nama_produk`, `id_kategori`, `id_merk`, `harga`, `stok`) VALUES
(5, 'Asus ROG Strix G15', 2, 6, 20000000, 29),
(6, 'Samsung Galaxy S24 Ultra', 1, 1, 21500000, 24),
(7, 'LG Smart TV UHD 43 Inch', 4, 18, 4500000, 14),
(8, 'Advance CF-5601', 9, 35, 200000, 10),
(9, 'JBL GO 4', 10, 36, 500000, 18),
(10, 'Samsung Galaxy S25 Ultra', 1, 1, 25000000, 14),
(11, 'ASUS Vivobook 16 (M1605)', 2, 6, 17899000, 22);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_transaksi`
--

CREATE TABLE `tb_transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `id_pengguna` int(11) DEFAULT NULL,
  `tanggal_transaksi` datetime DEFAULT NULL,
  `total_harga` int(11) DEFAULT NULL,
  `status_transaksi` varchar(30) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_transaksi`
--

INSERT INTO `tb_transaksi` (`id_transaksi`, `id_pengguna`, `tanggal_transaksi`, `total_harga`, `status_transaksi`) VALUES
(1, 1, '2026-06-19 15:15:51', 46500000, 'Selesai'),
(2, 0, '2026-06-21 20:06:57', 18399000, 'Selesai'),
(3, 0, '2026-06-21 20:40:40', 55798000, 'Selesai');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_transaksi_detail`
--

CREATE TABLE `tb_transaksi_detail` (
  `id_detail` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `harga_satuan` int(11) NOT NULL,
  `jumlah_beli` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_transaksi_detail`
--

INSERT INTO `tb_transaksi_detail` (`id_detail`, `id_transaksi`, `id_produk`, `harga_satuan`, `jumlah_beli`, `subtotal`) VALUES
(1, 1, 6, 21500000, 1, 21500000),
(2, 1, 10, 25000000, 1, 25000000),
(3, 2, 7, 4500000, 1, 4500000),
(4, 2, 9, 500000, 1, 500000),
(5, 2, 9, 500000, 1, 500000),
(6, 2, 11, 17899000, 1, 17899000),
(7, 3, 5, 20000000, 1, 20000000),
(8, 3, 11, 17899000, 2, 35798000);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tb_kategori`
--
ALTER TABLE `tb_kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indeks untuk tabel `tb_merk`
--
ALTER TABLE `tb_merk`
  ADD PRIMARY KEY (`id_merk`);

--
-- Indeks untuk tabel `tb_pengguna`
--
ALTER TABLE `tb_pengguna`
  ADD PRIMARY KEY (`id_pengguna`);

--
-- Indeks untuk tabel `tb_produk`
--
ALTER TABLE `tb_produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD KEY `id_kategori` (`id_kategori`),
  ADD KEY `id_merk` (`id_merk`);

--
-- Indeks untuk tabel `tb_transaksi`
--
ALTER TABLE `tb_transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- Indeks untuk tabel `tb_transaksi_detail`
--
ALTER TABLE `tb_transaksi_detail`
  ADD PRIMARY KEY (`id_detail`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tb_kategori`
--
ALTER TABLE `tb_kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `tb_merk`
--
ALTER TABLE `tb_merk`
  MODIFY `id_merk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT untuk tabel `tb_pengguna`
--
ALTER TABLE `tb_pengguna`
  MODIFY `id_pengguna` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tb_produk`
--
ALTER TABLE `tb_produk`
  MODIFY `id_produk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `tb_transaksi`
--
ALTER TABLE `tb_transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `tb_transaksi_detail`
--
ALTER TABLE `tb_transaksi_detail`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
