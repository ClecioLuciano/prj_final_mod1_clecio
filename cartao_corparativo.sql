-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: cartao_corporativo
-- ------------------------------------------------------
-- Server version	8.4.13

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `log_carga`
--

DROP TABLE IF EXISTS `log_carga`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_carga` (
  `id_log` int NOT NULL AUTO_INCREMENT,
  `etapa` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `tabela` varchar(60) COLLATE utf8mb4_general_ci NOT NULL,
  `linhas` int NOT NULL,
  `data_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `raw_cpgf`
--

DROP TABLE IF EXISTS `raw_cpgf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `raw_cpgf` (
  `cod_orgao_superior` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nome_orgao_superior` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cod_orgao` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nome_orgao` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cod_unidade_gestora` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nome_unidade_gestora` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ano_extrato` varchar(4) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mes_extrato` varchar(2) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cpf_portador` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nome_portador` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `doc_favorecido` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nome_favorecido` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `transacao` varchar(60) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `data_transacao` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `valor_transacao` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `silver_favorecido`
--

DROP TABLE IF EXISTS `silver_favorecido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `silver_favorecido` (
  `cod_favorecido` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nome_favorecido` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_favorecido` char(2) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`cod_favorecido`),
  CONSTRAINT `chk_favorecido_tipo` CHECK ((`tipo_favorecido` in (_utf8mb4'PJ',_utf8mb4'PF')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `silver_orgao`
--

DROP TABLE IF EXISTS `silver_orgao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `silver_orgao` (
  `cod_orgao` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `nome_orgao` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `cod_orgao_superior` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nome_orgao_superior` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`cod_orgao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `silver_transacao`
--

DROP TABLE IF EXISTS `silver_transacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `silver_transacao` (
  `id_transacao` int NOT NULL AUTO_INCREMENT,
  `cod_ug` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `cod_favorecido` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nome_portador` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tipo_transacao` varchar(60) COLLATE utf8mb4_general_ci NOT NULL,
  `data_extrato` date NOT NULL,
  `data_transacao` date DEFAULT NULL,
  `valor` decimal(12,2) NOT NULL,
  `sigilosa` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_transacao`),
  KEY `cod_ug` (`cod_ug`),
  KEY `cod_favorecido` (`cod_favorecido`),
  CONSTRAINT `silver_transacao_ibfk_1` FOREIGN KEY (`cod_ug`) REFERENCES `silver_unidade_gestora` (`cod_ug`),
  CONSTRAINT `silver_transacao_ibfk_2` FOREIGN KEY (`cod_favorecido`) REFERENCES `silver_favorecido` (`cod_favorecido`),
  CONSTRAINT `chk_transacao_sigilosa` CHECK ((`sigilosa` in (0,1))),
  CONSTRAINT `chk_transacao_valor` CHECK ((`valor` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=196606 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `silver_unidade_gestora`
--

DROP TABLE IF EXISTS `silver_unidade_gestora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `silver_unidade_gestora` (
  `cod_ug` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `nome_ug` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `cod_orgao` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`cod_ug`),
  KEY `cod_orgao` (`cod_orgao`),
  CONSTRAINT `silver_unidade_gestora_ibfk_1` FOREIGN KEY (`cod_orgao`) REFERENCES `silver_orgao` (`cod_orgao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `vw_transacao_completa`
--

DROP TABLE IF EXISTS `vw_transacao_completa`;
/*!50001 DROP VIEW IF EXISTS `vw_transacao_completa`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_transacao_completa` AS SELECT 
 1 AS `id_transacao`,
 1 AS `data_extrato`,
 1 AS `mes`,
 1 AS `data_transacao`,
 1 AS `tipo_transacao`,
 1 AS `valor`,
 1 AS `sigilosa`,
 1 AS `nome_portador`,
 1 AS `cod_ug`,
 1 AS `nome_ug`,
 1 AS `cod_orgao`,
 1 AS `nome_orgao`,
 1 AS `nome_orgao_superior`,
 1 AS `cod_favorecido`,
 1 AS `nome_favorecido`,
 1 AS `tipo_favorecido`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_transacao_completa`
--

/*!50001 DROP VIEW IF EXISTS `vw_transacao_completa`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_transacao_completa` AS select `t`.`id_transacao` AS `id_transacao`,`t`.`data_extrato` AS `data_extrato`,month(`t`.`data_extrato`) AS `mes`,`t`.`data_transacao` AS `data_transacao`,`t`.`tipo_transacao` AS `tipo_transacao`,`t`.`valor` AS `valor`,`t`.`sigilosa` AS `sigilosa`,`t`.`nome_portador` AS `nome_portador`,`u`.`cod_ug` AS `cod_ug`,`u`.`nome_ug` AS `nome_ug`,`o`.`cod_orgao` AS `cod_orgao`,`o`.`nome_orgao` AS `nome_orgao`,`o`.`nome_orgao_superior` AS `nome_orgao_superior`,`t`.`cod_favorecido` AS `cod_favorecido`,`f`.`nome_favorecido` AS `nome_favorecido`,`f`.`tipo_favorecido` AS `tipo_favorecido` from (((`silver_transacao` `t` join `silver_unidade_gestora` `u` on((`t`.`cod_ug` = `u`.`cod_ug`))) join `silver_orgao` `o` on((`u`.`cod_orgao` = `o`.`cod_orgao`))) left join `silver_favorecido` `f` on((`t`.`cod_favorecido` = `f`.`cod_favorecido`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-02 20:40:26
