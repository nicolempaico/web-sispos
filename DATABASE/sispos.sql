/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 100425
 Source Host           : 127.0.0.1:3306
 Source Schema         : sispos

 Target Server Type    : MySQL
 Target Server Version : 100425
 File Encoding         : 65001

 Date: 30/11/2022 21:58:18
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for acceso
-- ----------------------------
DROP TABLE IF EXISTS `acceso`;
CREATE TABLE `acceso`  (
  `idperfil` int(11) NOT NULL,
  `idopcion` int(11) NOT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idperfil`, `idopcion`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of acceso
-- ----------------------------
INSERT INTO `acceso` VALUES (1, 1, 1);
INSERT INTO `acceso` VALUES (1, 2, 1);
INSERT INTO `acceso` VALUES (1, 3, 1);
INSERT INTO `acceso` VALUES (1, 4, 1);
INSERT INTO `acceso` VALUES (1, 5, 1);
INSERT INTO `acceso` VALUES (1, 6, 1);
INSERT INTO `acceso` VALUES (1, 7, 1);
INSERT INTO `acceso` VALUES (1, 8, 1);
INSERT INTO `acceso` VALUES (1, 9, 1);
INSERT INTO `acceso` VALUES (2, 5, 1);
INSERT INTO `acceso` VALUES (2, 6, 1);
INSERT INTO `acceso` VALUES (3, 5, 1);
INSERT INTO `acceso` VALUES (3, 6, 1);
INSERT INTO `acceso` VALUES (3, 9, 1);
INSERT INTO `acceso` VALUES (4, 1, 1);
INSERT INTO `acceso` VALUES (4, 2, 1);
INSERT INTO `acceso` VALUES (4, 6, 0);
INSERT INTO `acceso` VALUES (4, 7, 1);

-- ----------------------------
-- Table structure for afectacion
-- ----------------------------
DROP TABLE IF EXISTS `afectacion`;
CREATE TABLE `afectacion`  (
  `idafectacion` int(11) NOT NULL,
  `descripcion` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`idafectacion`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of afectacion
-- ----------------------------
INSERT INTO `afectacion` VALUES (10, 'GRAVADAS');
INSERT INTO `afectacion` VALUES (20, 'EXONERADAS');
INSERT INTO `afectacion` VALUES (30, 'INAFECTAS');

-- ----------------------------
-- Table structure for categoria
-- ----------------------------
DROP TABLE IF EXISTS `categoria`;
CREATE TABLE `categoria`  (
  `idcategoria` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idcategoria`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of categoria
-- ----------------------------
INSERT INTO `categoria` VALUES (1, 'METALES', 2);
INSERT INTO `categoria` VALUES (2, 'CHOCOLATES', 2);
INSERT INTO `categoria` VALUES (3, 'UTILES DE LIMPIEZA', 0);
INSERT INTO `categoria` VALUES (4, 'UTILES DE ASEO', 0);
INSERT INTO `categoria` VALUES (5, 'LACTEOS ABC', 1);
INSERT INTO `categoria` VALUES (6, 'FRUTAS', 1);
INSERT INTO `categoria` VALUES (7, 'VERDURAS', 1);
INSERT INTO `categoria` VALUES (8, 'POSTRES', 1);
INSERT INTO `categoria` VALUES (9, 'CARNES', 1);
INSERT INTO `categoria` VALUES (10, 'GASEOSAS', 1);
INSERT INTO `categoria` VALUES (11, 'DULCES', 1);
INSERT INTO `categoria` VALUES (12, 'GOLOSINAS', 1);
INSERT INTO `categoria` VALUES (13, 'REPUESTOS', 1);
INSERT INTO `categoria` VALUES (14, 'MENESTRAS', 1);
INSERT INTO `categoria` VALUES (15, 'GALLETAS', 1);
INSERT INTO `categoria` VALUES (16, 'GALLETAS2', 2);
INSERT INTO `categoria` VALUES (17, 'LACTEOS', 1);
INSERT INTO `categoria` VALUES (18, 'LACTEOS X', 1);
INSERT INTO `categoria` VALUES (19, 'LACTEOS X', 1);
INSERT INTO `categoria` VALUES (20, 'GALLETAS X', 1);
INSERT INTO `categoria` VALUES (21, 'GALLETAS Z', 1);

-- ----------------------------
-- Table structure for cliente
-- ----------------------------
DROP TABLE IF EXISTS `cliente`;
CREATE TABLE `cliente`  (
  `idcliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `idtipodocumento` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `nrodocumento` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `direccion` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idcliente`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cliente
-- ----------------------------
INSERT INTO `cliente` VALUES (1, 'JUAN PEREZ', '1', '12345699', 'MANUEL NRO 123 - CERCADO DE LIMA', 1);
INSERT INTO `cliente` VALUES (2, 'TAQINI TECHNOLOGY S.A.C.', '6', '20602814425', 'CAL.JUAN CUGLIEVAN NRO. 216 CERCADO DE CHICLAYO  (OFICINA NRO. 301)  LAMBAYEQUE - CHICLAYO - CHICLAYO', 1);
INSERT INTO `cliente` VALUES (3, 'JUNTA DE USUARIOS DEL SECTOR HIDRAULICO MENOR SAN LORENZO', '6', '20161500292', 'AV.REFORMA AGRARIA NRO. S N CRUCETA  (EX DRENAJE)  PIURA - PIURA - TAMBO GRANDE', 1);
INSERT INTO `cliente` VALUES (4, 'EUSEBIO KELVIN RIVADENEIRA FABIAN', '1', '75123787', 'Aguaytia - UCAYALI', 1);
INSERT INTO `cliente` VALUES (5, 'ELVIS ENRIQUE VALENTIN MALDONADO', '1', '46874321', 'PISCO', 1);
INSERT INTO `cliente` VALUES (6, 'ESWIN YASMANI MORALES VINCES', '1', '41981450', 'TUMBES', 1);
INSERT INTO `cliente` VALUES (7, 'CARLOS', '1', '12345695', 'PERU', 1);
INSERT INTO `cliente` VALUES (8, 'ASSEL', '1', '12345678', 'PERU', 1);
INSERT INTO `cliente` VALUES (9, 'CHAVITO', '1', '44332211', 'PERU', 1);
INSERT INTO `cliente` VALUES (10, 'JOSE PEREZ', '1', '12312333', 'CHICLAYO', 1);

-- ----------------------------
-- Table structure for detalle
-- ----------------------------
DROP TABLE IF EXISTS `detalle`;
CREATE TABLE `detalle`  (
  `iddetalle` int(11) NOT NULL AUTO_INCREMENT,
  `idventa` int(11) NULL DEFAULT NULL,
  `idproducto` int(11) NULL DEFAULT NULL,
  `cantidad` decimal(15, 2) NULL DEFAULT NULL,
  `unidad` char(3) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `pventa` decimal(15, 2) NULL DEFAULT NULL,
  `igv` decimal(15, 2) NULL DEFAULT NULL,
  `icbper` decimal(15, 2) NULL DEFAULT NULL,
  `descuento` decimal(15, 2) NULL DEFAULT NULL,
  `total` decimal(15, 2) NULL DEFAULT NULL,
  `idafectacion` int(11) NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`iddetalle`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of detalle
-- ----------------------------
INSERT INTO `detalle` VALUES (1, 1, 8, 1.00, 'NIU', 10.00, 1.53, 0.00, 0.00, 10.00, 10, 1);
INSERT INTO `detalle` VALUES (2, 2, 1, 3.00, 'NIU', 3.00, 1.37, 0.00, 0.00, 9.00, 10, 1);
INSERT INTO `detalle` VALUES (3, 3, 1, 1.00, 'NIU', 3.00, 0.46, 0.00, 0.00, 3.00, 10, 1);
INSERT INTO `detalle` VALUES (4, 3, 9, 1.00, 'NIU', 15.00, 2.29, 0.00, 0.00, 15.00, 10, 1);
INSERT INTO `detalle` VALUES (5, 4, 6, 2.00, 'NIU', 6.00, 1.83, 0.00, 0.00, 12.00, 10, 1);
INSERT INTO `detalle` VALUES (6, 5, 1, 7.00, 'NIU', 3.00, 3.20, 0.00, 0.00, 21.00, 10, 1);
INSERT INTO `detalle` VALUES (7, 6, 3, 2.00, 'NIU', 0.60, 0.18, 0.00, 0.00, 1.20, 10, 1);
INSERT INTO `detalle` VALUES (8, 6, 6, 3.00, 'NIU', 6.00, 2.75, 0.00, 0.00, 18.00, 10, 1);
INSERT INTO `detalle` VALUES (9, 7, 8, 4.00, 'NIU', 10.00, 6.10, 0.00, 0.00, 40.00, 10, 1);
INSERT INTO `detalle` VALUES (10, 8, 6, 3.00, 'NIU', 6.00, 2.75, 0.00, 0.00, 18.00, 10, 1);
INSERT INTO `detalle` VALUES (11, 9, 9, 7.00, 'NIU', 15.00, 16.02, 0.00, 0.00, 105.00, 10, 1);
INSERT INTO `detalle` VALUES (12, 10, 9, 3.00, 'NIU', 15.00, 6.86, 0.00, 0.00, 45.00, 10, 1);
INSERT INTO `detalle` VALUES (13, 10, 6, 2.00, 'NIU', 6.00, 1.83, 0.00, 0.00, 12.00, 10, 1);
INSERT INTO `detalle` VALUES (14, 10, 8, 1.00, 'NIU', 10.00, 1.53, 0.00, 0.00, 10.00, 10, 1);
INSERT INTO `detalle` VALUES (15, 11, 8, 1.00, 'NIU', 10.00, 1.53, 0.00, 0.00, 10.00, 10, 1);
INSERT INTO `detalle` VALUES (16, 11, 9, 2.00, 'NIU', 15.00, 4.58, 0.00, 0.00, 30.00, 10, 1);
INSERT INTO `detalle` VALUES (17, 11, 6, 1.00, 'NIU', 6.00, 0.92, 0.00, 0.00, 6.00, 10, 1);
INSERT INTO `detalle` VALUES (18, 12, 8, 1.00, 'NIU', 10.00, 1.53, 0.00, 0.00, 10.00, 10, 1);
INSERT INTO `detalle` VALUES (19, 12, 9, 1.00, 'NIU', 15.00, 2.29, 0.00, 0.00, 15.00, 10, 1);
INSERT INTO `detalle` VALUES (20, 13, 8, 1.00, 'NIU', 10.00, 1.53, 0.00, 0.00, 10.00, 10, 1);
INSERT INTO `detalle` VALUES (21, 13, 9, 2.00, 'NIU', 15.00, 4.58, 0.00, 0.00, 30.00, 10, 1);
INSERT INTO `detalle` VALUES (22, 14, 9, 1.00, 'NIU', 15.00, 2.29, 0.00, 0.00, 15.00, 10, 1);
INSERT INTO `detalle` VALUES (23, 15, 9, 1.00, 'NIU', 15.00, 2.29, 0.00, 0.00, 15.00, 10, 1);
INSERT INTO `detalle` VALUES (24, 16, 9, 2.00, 'NIU', 15.00, 4.58, 0.00, 0.00, 30.00, 10, 1);

-- ----------------------------
-- Table structure for moneda
-- ----------------------------
DROP TABLE IF EXISTS `moneda`;
CREATE TABLE `moneda`  (
  `idmoneda` char(3) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `nombre` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idmoneda`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of moneda
-- ----------------------------
INSERT INTO `moneda` VALUES ('PEN', 'SOLES', 1);
INSERT INTO `moneda` VALUES ('USD', 'DOLARES', 1);

-- ----------------------------
-- Table structure for opcion
-- ----------------------------
DROP TABLE IF EXISTS `opcion`;
CREATE TABLE `opcion`  (
  `idopcion` int(11) NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `icono` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `url` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idopcion`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of opcion
-- ----------------------------
INSERT INTO `opcion` VALUES (1, 'Categorias', 'fa-tags', 'vista/categorias.php', 1);
INSERT INTO `opcion` VALUES (2, 'Productos', 'fa-list', 'vista/productos.php', 1);
INSERT INTO `opcion` VALUES (3, 'Perfiles', 'fa-user-lock', 'vista/perfiles.php', 1);
INSERT INTO `opcion` VALUES (4, 'Usuarios', 'fa-user-circle', 'vista/usuarios.php', 1);
INSERT INTO `opcion` VALUES (5, 'Clientes', 'fa-users', 'vista/clientes.php', 1);
INSERT INTO `opcion` VALUES (6, 'Ventas', 'fa-cart-plus', 'vista/ventas.php', 1);
INSERT INTO `opcion` VALUES (7, 'Inventario', 'fa-boxes', 'vista/inventario.php', 1);
INSERT INTO `opcion` VALUES (8, 'Reportes', 'fa-chart-bar', 'vista/reportes.php', 1);

-- ----------------------------
-- Table structure for perfil
-- ----------------------------
DROP TABLE IF EXISTS `perfil`;
CREATE TABLE `perfil`  (
  `idperfil` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL COMMENT '0 -> INACTIVO \n1 -> ACTIVO\n2 -> ELIMINADO',
  PRIMARY KEY (`idperfil`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of perfil
-- ----------------------------
INSERT INTO `perfil` VALUES (1, 'ADMINISTRADOR', 1);
INSERT INTO `perfil` VALUES (2, 'VENDEDOR', 1);
INSERT INTO `perfil` VALUES (3, 'CAJERO', 0);
INSERT INTO `perfil` VALUES (4, 'ALMACENERO', 1);
INSERT INTO `perfil` VALUES (5, 'PRUEBA', 2);

-- ----------------------------
-- Table structure for producto
-- ----------------------------
DROP TABLE IF EXISTS `producto`;
CREATE TABLE `producto`  (
  `idproducto` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `codigobarra` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `pventa` decimal(15, 2) NULL DEFAULT NULL,
  `pcompra` decimal(15, 2) NULL DEFAULT NULL,
  `stock` decimal(15, 2) NULL DEFAULT NULL,
  `idunidad` char(3) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `urlimagen` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `idcategoria` int(11) NULL DEFAULT NULL,
  `idafectacion` int(11) NULL DEFAULT NULL,
  `afectoicbper` smallint(6) NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  `stockseguridad` decimal(15, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`idproducto`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of producto
-- ----------------------------
INSERT INTO `producto` VALUES (1, 'GASEOSA COCA COLA 1.5L', '292992929292', 3.00, 2.00, 18.00, 'NIU', 'imagenes/productos/IMG_1_cocacola.jpg', 10, 10, 0, 1, 12.00);
INSERT INTO `producto` VALUES (2, 'GASEOSA INKA KOLA 1L', '9099393993', 5.00, 4.00, 24.00, 'NIU', NULL, 10, 10, NULL, 2, NULL);
INSERT INTO `producto` VALUES (3, 'GALLETA RELLENITA DE CHOCOLATE', '98238489234', 0.60, 0.40, 4.00, 'NIU', 'imagenes/productos/IMG_3_rellenita.jpg', 15, 10, 0, 1, NULL);
INSERT INTO `producto` VALUES (4, 'GALLETITAS DE ANIMALITOS', '98238489231', 1.00, 0.80, 0.00, 'NIU', 'imagenes/productos/IMG_4_animalitos.jpg', 15, 10, 0, 1, NULL);
INSERT INTO `producto` VALUES (5, 'BOLSA PLASTICA', 'B9999', 0.80, 0.60, 10.00, 'NIU', 'imagenes/productos/IMG_5_BOLSA.jpg', 13, 10, 1, 1, 50.00);
INSERT INTO `producto` VALUES (6, 'PILSEN CALLAO 620', '', 6.00, 5.00, 4.00, 'NIU', NULL, 10, 10, 0, 1, NULL);
INSERT INTO `producto` VALUES (7, 'INKA COLA 1L', '11111111', 5.00, 4.00, 8.00, 'NIU', NULL, 10, 10, 0, 1, 12.00);
INSERT INTO `producto` VALUES (8, 'CONCORDIA 2L MARACUYA', 'C0000111', 10.00, 9.00, 5.00, 'NIU', NULL, 10, 10, 0, 1, NULL);
INSERT INTO `producto` VALUES (9, 'MARTILLO', '98899888', 15.00, 10.00, 29.00, 'NIU', NULL, 0, 10, 0, 1, 20.00);

-- ----------------------------
-- Table structure for serie
-- ----------------------------
DROP TABLE IF EXISTS `serie`;
CREATE TABLE `serie`  (
  `idserie` int(11) NOT NULL AUTO_INCREMENT,
  `idtipocomprobante` char(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `serie` varchar(6) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `correlativo` int(11) NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idserie`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of serie
-- ----------------------------
INSERT INTO `serie` VALUES (1, '03', 'B001', 146, 1);
INSERT INTO `serie` VALUES (2, '03', 'B002', 90, 1);
INSERT INTO `serie` VALUES (3, '01', 'F001', 35, 1);
INSERT INTO `serie` VALUES (4, '01', 'F002', 45, 1);

-- ----------------------------
-- Table structure for tipocomprobante
-- ----------------------------
DROP TABLE IF EXISTS `tipocomprobante`;
CREATE TABLE `tipocomprobante`  (
  `idtipocomprobante` char(2) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `nombre` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idtipocomprobante`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tipocomprobante
-- ----------------------------
INSERT INTO `tipocomprobante` VALUES ('01', 'FACTURA', 1);
INSERT INTO `tipocomprobante` VALUES ('03', 'BOLETA', 1);

-- ----------------------------
-- Table structure for tipodocumento
-- ----------------------------
DROP TABLE IF EXISTS `tipodocumento`;
CREATE TABLE `tipodocumento`  (
  `idtipodocumento` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `nombre` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idtipodocumento`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tipodocumento
-- ----------------------------
INSERT INTO `tipodocumento` VALUES ('0', 'SIN DOCUMENTO', 1);
INSERT INTO `tipodocumento` VALUES ('1', 'DNI', 1);
INSERT INTO `tipodocumento` VALUES ('4', 'CARNET DE EXTRANJERIA', 1);
INSERT INTO `tipodocumento` VALUES ('6', 'RUC', 1);

-- ----------------------------
-- Table structure for unidad
-- ----------------------------
DROP TABLE IF EXISTS `unidad`;
CREATE TABLE `unidad`  (
  `idunidad` char(3) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `descripcion` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idunidad`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of unidad
-- ----------------------------
INSERT INTO `unidad` VALUES ('BOX', 'CAJA', 1);
INSERT INTO `unidad` VALUES ('KGM', 'KILOGRAMO', 1);
INSERT INTO `unidad` VALUES ('NIU', 'UNIDAD', 1);

-- ----------------------------
-- Table structure for usuario
-- ----------------------------
DROP TABLE IF EXISTS `usuario`;
CREATE TABLE `usuario`  (
  `idusuario` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `usuario` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `clave` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `idperfil` int(11) NOT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idusuario`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of usuario
-- ----------------------------
INSERT INTO `usuario` VALUES (1, 'ISITO', 'admin', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 1, 1);
INSERT INTO `usuario` VALUES (2, 'CARLOS ALBERTO', 'carlosalberto', '7c4a8d09ca3762af61e59520943dc26494f8941b', 2, 1);
INSERT INTO `usuario` VALUES (3, 'Pedro Perez', 'pedrito', '945c444acc4e489a3a193bf1ec2a0ae14b79279b', 4, 1);

-- ----------------------------
-- Table structure for venta
-- ----------------------------
DROP TABLE IF EXISTS `venta`;
CREATE TABLE `venta`  (
  `idventa` int(11) NOT NULL AUTO_INCREMENT,
  `fecha` date NULL DEFAULT NULL,
  `idcliente` int(11) NULL DEFAULT NULL,
  `idtipocomprobante` char(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `serie` varchar(6) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `correlativo` int(11) NULL DEFAULT NULL,
  `total` decimal(15, 2) NULL DEFAULT NULL,
  `total_gravado` decimal(15, 2) NULL DEFAULT NULL,
  `total_exonerado` decimal(15, 2) NULL DEFAULT NULL,
  `total_inafecto` decimal(15, 2) NULL DEFAULT NULL,
  `total_igv` decimal(15, 2) NULL DEFAULT NULL,
  `total_icbper` decimal(15, 2) NULL DEFAULT NULL,
  `total_descuento` decimal(15, 2) NULL DEFAULT NULL,
  `formapago` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `idmoneda` char(3) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `vencimiento` date NULL DEFAULT NULL,
  `guiaremision` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `ordencompra` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `idusuario` int(11) NULL DEFAULT NULL,
  `estado` smallint(6) NULL DEFAULT NULL,
  PRIMARY KEY (`idventa`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of venta
-- ----------------------------
INSERT INTO `venta` VALUES (1, '2022-01-05', 7, '03', 'B001', 136, 10.00, 8.47, 0.00, 0.00, 1.53, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (2, '2022-01-20', 7, '03', 'B001', 137, 9.00, 7.63, 0.00, 0.00, 1.37, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (3, '2022-02-16', 1, '03', 'B001', 138, 18.00, 15.25, 0.00, 0.00, 2.75, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (4, '2022-03-24', 7, '03', 'B001', 139, 12.00, 10.17, 0.00, 0.00, 1.83, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (5, '2022-04-20', 7, '03', 'B001', 140, 21.00, 17.80, 0.00, 0.00, 3.20, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (6, '2022-05-26', 7, '03', 'B001', 141, 19.20, 16.27, 0.00, 0.00, 2.93, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (7, '2022-06-23', 7, '03', 'B001', 142, 40.00, 33.90, 0.00, 0.00, 6.10, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (8, '2022-07-19', 7, '03', 'B001', 143, 18.00, 15.25, 0.00, 0.00, 2.75, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (9, '2022-11-30', 7, '03', 'B001', 144, 105.00, 88.98, 0.00, 0.00, 16.02, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (10, '2022-08-24', 7, '03', 'B001', 145, 67.00, 56.78, 0.00, 0.00, 10.22, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (11, '2022-09-22', 2, '03', 'B001', 146, 46.00, 38.97, 0.00, 0.00, 7.03, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (12, '2022-10-25', 2, '01', 'F001', 31, 25.00, 21.18, 0.00, 0.00, 3.82, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (13, '2022-11-30', 2, '01', 'F001', 32, 40.00, 33.89, 0.00, 0.00, 6.11, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (14, '2022-01-01', 2, '01', 'F001', 33, 15.00, 12.71, 0.00, 0.00, 2.29, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (15, '2021-01-01', 2, '01', 'F001', 34, 15.00, 12.71, 0.00, 0.00, 2.29, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);
INSERT INTO `venta` VALUES (16, '2022-11-15', 2, '01', 'F001', 35, 30.00, 25.42, 0.00, 0.00, 4.58, 0.00, 0.00, 'C', 'PEN', '0000-00-00', '', '', 1, 1);

SET FOREIGN_KEY_CHECKS = 1;
