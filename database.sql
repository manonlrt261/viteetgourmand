-- --------------------------------------------------------
-- Hôte:                         127.0.0.1
-- Version du serveur:           8.4.3 - MySQL Community Server - GPL
-- SE du serveur:                Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Listage de la structure de la base pour vite_gourmand
CREATE DATABASE IF NOT EXISTS `vite_gourmand` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `vite_gourmand`;

-- Listage de la structure de table vite_gourmand. allergene
CREATE TABLE IF NOT EXISTS `allergene` (
  `id` int NOT NULL AUTO_INCREMENT,
  `libelle` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.allergene : ~0 rows (environ)
DELETE FROM `allergene`;

-- Listage de la structure de table vite_gourmand. avis
CREATE TABLE IF NOT EXISTS `avis` (
  `id` int NOT NULL AUTO_INCREMENT,
  `note` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `statut` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.avis : ~0 rows (environ)
DELETE FROM `avis`;

-- Listage de la structure de table vite_gourmand. commande
CREATE TABLE IF NOT EXISTS `commande` (
  `numero_commande` varchar(50) NOT NULL,
  `date_commande` date DEFAULT NULL,
  `date_prestation` date DEFAULT NULL,
  `heure_livraison` varchar(50) DEFAULT NULL,
  `prix_menu` double DEFAULT NULL,
  `nombre_personne` int DEFAULT NULL,
  `prix_livraison` double DEFAULT NULL,
  `statut` varchar(50) DEFAULT NULL,
  `pret_materiel` enum('Y','N') DEFAULT NULL,
  `restitution_materiel` enum('Y','N') DEFAULT NULL,
  `id_utilisateur` int DEFAULT NULL,
  PRIMARY KEY (`numero_commande`),
  KEY `utilisateur_id` (`id_utilisateur`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.commande : ~0 rows (environ)
DELETE FROM `commande`;

-- Listage de la structure de table vite_gourmand. horaire
CREATE TABLE IF NOT EXISTS `horaire` (
  `id` int NOT NULL AUTO_INCREMENT,
  `jour` varchar(50) NOT NULL,
  `heure_ouverture` varchar(50) NOT NULL,
  `heure_fermeture` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.horaire : ~0 rows (environ)
DELETE FROM `horaire`;

-- Listage de la structure de table vite_gourmand. menu
CREATE TABLE IF NOT EXISTS `menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `titre` varchar(50) NOT NULL,
  `nombre_personne_minimum` int NOT NULL,
  `prix_par_personne` double NOT NULL,
  `regime` varchar(50) NOT NULL,
  `description` varchar(50) NOT NULL,
  `quantite_restante` int NOT NULL,
  `id_regime` int NOT NULL,
  `id_theme` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_regime` (`id_regime`),
  KEY `id_theme` (`id_theme`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.menu : ~0 rows (environ)
DELETE FROM `menu`;

-- Listage de la structure de table vite_gourmand. menu_plat
CREATE TABLE IF NOT EXISTS `menu_plat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_menu` int NOT NULL,
  `id_plat` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_menu` (`id_menu`),
  KEY `id_plat` (`id_plat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.menu_plat : ~0 rows (environ)
DELETE FROM `menu_plat`;

-- Listage de la structure de table vite_gourmand. plat
CREATE TABLE IF NOT EXISTS `plat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `titre_plat` varchar(50) NOT NULL,
  `photo` blob NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.plat : ~0 rows (environ)
DELETE FROM `plat`;

-- Listage de la structure de table vite_gourmand. plat_allergene
CREATE TABLE IF NOT EXISTS `plat_allergene` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_plat` int NOT NULL,
  `id_allergene` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_plat` (`id_plat`),
  KEY `id_allergene` (`id_allergene`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.plat_allergene : ~0 rows (environ)
DELETE FROM `plat_allergene`;

-- Listage de la structure de table vite_gourmand. regime
CREATE TABLE IF NOT EXISTS `regime` (
  `id` int NOT NULL AUTO_INCREMENT,
  `libelle` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.regime : ~0 rows (environ)
DELETE FROM `regime`;

-- Listage de la structure de table vite_gourmand. role
CREATE TABLE IF NOT EXISTS `role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `libelle` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.role : ~0 rows (environ)
DELETE FROM `role`;

-- Listage de la structure de table vite_gourmand. theme
CREATE TABLE IF NOT EXISTS `theme` (
  `id` int NOT NULL AUTO_INCREMENT,
  `libelle` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.theme : ~0 rows (environ)
DELETE FROM `theme`;

-- Listage de la structure de table vite_gourmand. utilisateur
CREATE TABLE IF NOT EXISTS `utilisateur` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `telephone` varchar(50) NOT NULL,
  `ville` varchar(50) NOT NULL,
  `pays` varchar(50) NOT NULL,
  `adresse_postale` varchar(50) NOT NULL,
  `id_role` int DEFAULT NULL,
  `id_avis` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_role` (`id_role`),
  KEY `id_avis` (`id_avis`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Listage des données de la table vite_gourmand.utilisateur : ~0 rows (environ)
DELETE FROM `utilisateur`;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
