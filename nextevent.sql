-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2026. Ápr 20. 09:26
-- Kiszolgáló verziója: 10.4.32-MariaDB
-- PHP verzió: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `nextevent`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `esemenyek`
--

CREATE TABLE `esemenyek` (
  `esemeny_azon` int(11) NOT NULL,
  `tipus` varchar(100) NOT NULL,
  `megye` varchar(50) NOT NULL,
  `varos` varchar(100) NOT NULL,
  `kezdes` datetime NOT NULL,
  `vege` datetime NOT NULL,
  `befogado_kepesseg` int(11) NOT NULL,
  `szabadjegy` int(11) NOT NULL,
  `kep` varchar(255) DEFAULT NULL,
  `leiras` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `esemenyek`
--

INSERT INTO `esemenyek` (`esemeny_azon`, `tipus`, `megye`, `varos`, `kezdes`, `vege`, `befogado_kepesseg`, `szabadjegy`, `kep`, `leiras`) VALUES
(1, 'Budapesti Állatkert látogatás', 'Pest', 'Budapest', '2026-05-10 09:00:00', '2026-05-10 18:00:00', 500, 120, 'allatkert.jpg', 'Csodálatos családi program Budapest szívében. Ismerje meg az állatkert legújabb lakóit és a történelmi épületeket!'),
(2, 'Rúzsa Magdi koncert', 'Pest', 'Budapest', '2026-06-15 20:00:00', '2026-06-15 23:00:00', 15000, 450, 'ruzsamagdi.jpg', 'Az év egyik legjobban várt zenei eseménye! Élvezze Rúzsa Magdi lenyűgöző hangját és a látványos színpadképet a csillagos ég alatt.'),
(3, 'Nemzeti Múzeum tárlatvezetés', 'Pest', 'Budapest', '2026-04-20 10:00:00', '2026-04-20 16:00:00', 100, 15, 'muzeum.jpg', 'Időutazás a magyar történelemben. Szakértő tárlatvezetésünk során olyan titkokat is megismerhet, amikről a tankönyvek nem írnak.'),
(4, 'Sziget Fesztivál', 'Pest', 'Budapest', '2026-08-07 12:00:00', '2026-08-12 23:59:00', 80000, 2000, 'sziget.jpg', 'A szabadság szigete! Egy hét megállás nélküli buli, világsztárok és felejthetetlen közösségi élmény a Duna-parton.'),
(5, 'Fóti Állatkert', 'Pest', 'Fót', '2026-06-15 10:00:00', '2026-06-15 18:00:00', 500, 500, 'fot.jpg', 'Fedezze fel a Fóti Állatkert különleges élővilágát! Családi programok, állatsimogató és látványetetések várják a látogatókat egész nap.');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `esemeny_kategoria`
--

CREATE TABLE `esemeny_kategoria` (
  `esemeny_azon` int(11) NOT NULL,
  `kategoria_azon` int(11) NOT NULL,
  `ar` int(11) NOT NULL,
  `akcio` int(11) DEFAULT NULL,
  `foglaltjegy` int(11) NOT NULL DEFAULT 0,
  `szabadjegy` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `esemeny_kategoria`
--

INSERT INTO `esemeny_kategoria` (`esemeny_azon`, `kategoria_azon`, `ar`, `akcio`, `foglaltjegy`, `szabadjegy`) VALUES
(1, 1, 5500, NULL, 0, 100),
(1, 2, 3500, NULL, 0, 50),
(1, 3, 3200, NULL, 0, 30),
(2, 1, 14900, NULL, 0, 400),
(2, 2, 9900, NULL, 0, 100),
(3, 1, 4000, NULL, 0, 20),
(3, 2, 2000, NULL, 0, 15),
(3, 3, 2000, NULL, 0, 15),
(4, 1, 35000, NULL, 0, 1500),
(4, 2, 28000, NULL, 0, 500),
(5, 1, 4200, NULL, 0, 200),
(5, 2, 2500, NULL, 0, 150),
(5, 3, 2500, NULL, 0, 150);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `felhasznalok`
--

CREATE TABLE `felhasznalok` (
  `felhasznalo_azon` int(11) NOT NULL,
  `nev` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `jelszo` varchar(255) NOT NULL,
  `telefonszam` varchar(20) DEFAULT NULL,
  `regisztracio` date NOT NULL,
  `szamlazasi_cim` varchar(150) DEFAULT NULL,
  `jogosultsag` varchar(50) NOT NULL DEFAULT 'felhasznalo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `jegyek`
--

CREATE TABLE `jegyek` (
  `jegy_azon` int(11) NOT NULL,
  `token` char(13) NOT NULL,
  `rendeles_azon` int(11) NOT NULL,
  `esemeny_azon` int(11) NOT NULL,
  `kategoria_azon` int(11) NOT NULL,
  `felhasznalo_azon` int(11) NOT NULL,
  `felhasznalas_datum` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `kategoria`
--

CREATE TABLE `kategoria` (
  `kategoria_azon` int(11) NOT NULL,
  `jegytipus` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `kategoria`
--

INSERT INTO `kategoria` (`kategoria_azon`, `jegytipus`) VALUES
(2, 'Diak'),
(1, 'Normal'),
(3, 'Nyugdijas');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `rendeles`
--

CREATE TABLE `rendeles` (
  `rendeles_azon` int(11) NOT NULL,
  `felhasznalo_azon` int(11) NOT NULL,
  `vegosszeg` int(11) NOT NULL,
  `szallitasi_cim` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `rendeles_tetel`
--

CREATE TABLE `rendeles_tetel` (
  `tetel_azon` int(11) NOT NULL,
  `rendeles_azon` int(11) NOT NULL,
  `esemeny_azon` int(11) NOT NULL,
  `esemeny_darab` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `szallitasi_cim`
--

CREATE TABLE `szallitasi_cim` (
  `cim_azon` int(11) NOT NULL,
  `felhasznalo_azon` int(11) NOT NULL,
  `varos` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `esemenyek`
--
ALTER TABLE `esemenyek`
  ADD PRIMARY KEY (`esemeny_azon`);

--
-- A tábla indexei `esemeny_kategoria`
--
ALTER TABLE `esemeny_kategoria`
  ADD PRIMARY KEY (`esemeny_azon`,`kategoria_azon`),
  ADD KEY `kategoria_azon` (`kategoria_azon`);

--
-- A tábla indexei `felhasznalok`
--
ALTER TABLE `felhasznalok`
  ADD PRIMARY KEY (`felhasznalo_azon`),
  ADD UNIQUE KEY `email` (`email`);

--
-- A tábla indexei `jegyek`
--
ALTER TABLE `jegyek`
  ADD PRIMARY KEY (`jegy_azon`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `esemeny_azon` (`esemeny_azon`),
  ADD KEY `kategoria_azon` (`kategoria_azon`),
  ADD KEY `felhasznalo_azon` (`felhasznalo_azon`),
  ADD KEY `idx_token` (`token`),
  ADD KEY `idx_rendeles` (`rendeles_azon`);

--
-- A tábla indexei `kategoria`
--
ALTER TABLE `kategoria`
  ADD PRIMARY KEY (`kategoria_azon`),
  ADD UNIQUE KEY `jegytipus` (`jegytipus`);

--
-- A tábla indexei `rendeles`
--
ALTER TABLE `rendeles`
  ADD PRIMARY KEY (`rendeles_azon`),
  ADD KEY `szallitasi_cim` (`szallitasi_cim`),
  ADD KEY `idx_felhasznalo` (`felhasznalo_azon`);

--
-- A tábla indexei `rendeles_tetel`
--
ALTER TABLE `rendeles_tetel`
  ADD PRIMARY KEY (`tetel_azon`),
  ADD KEY `rendeles_azon` (`rendeles_azon`),
  ADD KEY `esemeny_azon` (`esemeny_azon`);

--
-- A tábla indexei `szallitasi_cim`
--
ALTER TABLE `szallitasi_cim`
  ADD PRIMARY KEY (`cim_azon`),
  ADD KEY `felhasznalo_azon` (`felhasznalo_azon`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `esemenyek`
--
ALTER TABLE `esemenyek`
  MODIFY `esemeny_azon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT a táblához `felhasznalok`
--
ALTER TABLE `felhasznalok`
  MODIFY `felhasznalo_azon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT a táblához `jegyek`
--
ALTER TABLE `jegyek`
  MODIFY `jegy_azon` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `rendeles`
--
ALTER TABLE `rendeles`
  MODIFY `rendeles_azon` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `rendeles_tetel`
--
ALTER TABLE `rendeles_tetel`
  MODIFY `tetel_azon` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `szallitasi_cim`
--
ALTER TABLE `szallitasi_cim`
  MODIFY `cim_azon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `esemeny_kategoria`
--
ALTER TABLE `esemeny_kategoria`
  ADD CONSTRAINT `esemeny_kategoria_ibfk_1` FOREIGN KEY (`esemeny_azon`) REFERENCES `esemenyek` (`esemeny_azon`),
  ADD CONSTRAINT `esemeny_kategoria_ibfk_2` FOREIGN KEY (`kategoria_azon`) REFERENCES `kategoria` (`kategoria_azon`);

--
-- Megkötések a táblához `jegyek`
--
ALTER TABLE `jegyek`
  ADD CONSTRAINT `jegyek_ibfk_1` FOREIGN KEY (`rendeles_azon`) REFERENCES `rendeles` (`rendeles_azon`),
  ADD CONSTRAINT `jegyek_ibfk_2` FOREIGN KEY (`esemeny_azon`) REFERENCES `esemenyek` (`esemeny_azon`),
  ADD CONSTRAINT `jegyek_ibfk_3` FOREIGN KEY (`kategoria_azon`) REFERENCES `kategoria` (`kategoria_azon`),
  ADD CONSTRAINT `jegyek_ibfk_4` FOREIGN KEY (`felhasznalo_azon`) REFERENCES `felhasznalok` (`felhasznalo_azon`);

--
-- Megkötések a táblához `rendeles`
--
ALTER TABLE `rendeles`
  ADD CONSTRAINT `rendeles_ibfk_1` FOREIGN KEY (`felhasznalo_azon`) REFERENCES `felhasznalok` (`felhasznalo_azon`),
  ADD CONSTRAINT `rendeles_ibfk_2` FOREIGN KEY (`szallitasi_cim`) REFERENCES `szallitasi_cim` (`cim_azon`);

--
-- Megkötések a táblához `rendeles_tetel`
--
ALTER TABLE `rendeles_tetel`
  ADD CONSTRAINT `rendeles_tetel_ibfk_1` FOREIGN KEY (`rendeles_azon`) REFERENCES `rendeles` (`rendeles_azon`),
  ADD CONSTRAINT `rendeles_tetel_ibfk_2` FOREIGN KEY (`esemeny_azon`) REFERENCES `esemenyek` (`esemeny_azon`);

--
-- Megkötések a táblához `szallitasi_cim`
--
ALTER TABLE `szallitasi_cim`
  ADD CONSTRAINT `szallitasi_cim_ibfk_1` FOREIGN KEY (`felhasznalo_azon`) REFERENCES `felhasznalok` (`felhasznalo_azon`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
