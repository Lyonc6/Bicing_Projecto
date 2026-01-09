-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `mydb` ;

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Usuario`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Usuario` (
  `idUsuario` INT NOT NULL AUTO_INCREMENT,
  `Nombre` VARCHAR(45) NOT NULL,
  `dirección` VARCHAR(45) NOT NULL,
  `Tel` CHAR(11) NOT NULL,
  `Tarifa_elegida` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idUsuario`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Información bancaria`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Información bancaria` (
  `idInformación bancaria` INT NOT NULL AUTO_INCREMENT,
  `Nombre_usuario` VARCHAR(45) NOT NULL,
  `Num_tarjeta` CHAR(16) NOT NULL,
  `Pin_seguridad` CHAR(3) NOT NULL,
  `Fecha_venc_tarjeta` DATE NOT NULL,
  `Usuario_idUsuario` INT NOT NULL,
  PRIMARY KEY (`idInformación bancaria`, `Usuario_idUsuario`),
  CONSTRAINT `fk_Información bancaria_Usuario`
    FOREIGN KEY (`Usuario_idUsuario`)
    REFERENCES `mydb`.`Usuario` (`idUsuario`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`Bicicletas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Bicicletas` (
  `idBicicletas` INT NOT NULL AUTO_INCREMENT,
  `Cod_bicicleta` INT NOT NULL,
  `Modelo` TINYINT NOT NULL,
  `Condición_uso` TINYINT NOT NULL,
  `En_uso` TINYINT NOT NULL,
  `Reservada` TINYINT NOT NULL,
  `En_mantenimiento` TINYINT NOT NULL,
  PRIMARY KEY (`idBicicletas`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Control_de_circulacion_de_bicicletas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Control_de_circulacion_de_bicicletas` (
  `idControl_de_circulacion_de_bicicletas` INT NOT NULL,
  `Hora_reposicion` DATETIME NOT NULL,
  `Cantidad_repuesta` FLOAT NOT NULL,
  `Codigo_reposicion` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idControl_de_circulacion_de_bicicletas`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Estaciones`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Estaciones` (
  `idEstaciones` INT NOT NULL AUTO_INCREMENT,
  `idControl_de_circulacion_de_bicicletas` INT NOT NULL,
  `Nom_Estacion` VARCHAR(45) NOT NULL,
  `Cod_estacion` INT NOT NULL,
  `Ubi_Estacion` VARCHAR(45) NOT NULL,
  `Disp_Bicicletas` TINYINT NOT NULL,
  `Orden_mantenimiento` VARCHAR(45) NOT NULL,
  `Orden_reposicion` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idEstaciones`, `idControl_de_circulacion_de_bicicletas`),
  CONSTRAINT `fk_Estaciones_Control_de_circulacion_de_bicicletas1`
    FOREIGN KEY (`idControl_de_circulacion_de_bicicletas`)
    REFERENCES `mydb`.`Control_de_circulacion_de_bicicletas` (`idControl_de_circulacion_de_bicicletas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`GESTIONES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`GESTIONES` (
  `Cod_GestAdm` CHAR(9) NOT NULL,
  `Gest_Admin` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`Cod_GestAdm`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Calc_Tarifa`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Calc_Tarifa` (
  `idTarifa` INT NOT NULL AUTO_INCREMENT,
  `Posee_abonament` TINYINT NOT NULL,
  `Metropolita` TINYINT NOT NULL,
  `Hora_recogida` DATETIME NOT NULL,
  `Hora_entrega` DATETIME NOT NULL,
  `Tiempo_recorrido` TIME NOT NULL,
  `GESTIONES_Cod_GestAdm` CHAR(9) NOT NULL,
  PRIMARY KEY (`idTarifa`),
  CONSTRAINT `fk_Calc_Tarifa_GESTIONES1`
    FOREIGN KEY (`GESTIONES_Cod_GestAdm`)
    REFERENCES `mydb`.`GESTIONES` (`Cod_GestAdm`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`Trayecto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Trayecto` (
  `idTrayecto` INT NOT NULL AUTO_INCREMENT,
  `idTarifa` INT NOT NULL,
  `Est_recogida` VARCHAR(45) NOT NULL,
  `Est_entrega` VARCHAR(45) NOT NULL,
  `Dist_recorrida` INT NOT NULL,
  PRIMARY KEY (`idTrayecto`, `idTarifa`),
  CONSTRAINT `fk_Trayecto_Calc_Tarifa1`
    FOREIGN KEY (`idTarifa`)
    REFERENCES `mydb`.`Calc_Tarifa` (`idTarifa`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`Usuario_has_Trayecto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Usuario_has_Trayecto` (
  `idUsuario` INT NOT NULL,
  `idTrayecto` INT NOT NULL,
  `idTarifa` INT NOT NULL,
  PRIMARY KEY (`idUsuario`, `idTrayecto`, `idTarifa`),
  CONSTRAINT `fk_Usuario_has_Trayecto_Usuario1`
    FOREIGN KEY (`idUsuario`)
    REFERENCES `mydb`.`Usuario` (`idUsuario`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_Usuario_has_Trayecto_Trayecto1`
    FOREIGN KEY (`idTrayecto` , `idTarifa`)
    REFERENCES `mydb`.`Trayecto` (`idTrayecto` , `idTarifa`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;




-- -----------------------------------------------------
-- Table `mydb`.`Trayecto_has_Bicicletas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Trayecto_has_Bicicletas` (
  `idTrayecto` INT NOT NULL,
  `idTarifa` INT NOT NULL,
  `idBicicletas` INT NOT NULL,
  PRIMARY KEY (`idTrayecto`, `idTarifa`, `idBicicletas`),
  CONSTRAINT `fk_Trayecto_has_Bicicletas_Trayecto1`
    FOREIGN KEY (`idTrayecto` , `idTarifa`)
    REFERENCES `mydb`.`Trayecto` (`idTrayecto` , `idTarifa`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Trayecto_has_Bicicletas_Bicicletas1`
    FOREIGN KEY (`idBicicletas`)
    REFERENCES `mydb`.`Bicicletas` (`idBicicletas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;




-- -----------------------------------------------------
-- Table `mydb`.`Bicicletas_has_Estaciones`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Bicicletas_has_Estaciones` (
  `idBicicletas` INT NOT NULL,
  `idEstaciones` INT NOT NULL,
  PRIMARY KEY (`idBicicletas`, `idEstaciones`),
  CONSTRAINT `fk_Bicicletas_has_Estaciones_Bicicletas1`
    FOREIGN KEY (`idBicicletas`)
    REFERENCES `mydb`.`Bicicletas` (`idBicicletas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Bicicletas_has_Estaciones_Estaciones1`
    FOREIGN KEY (`idEstaciones`)
    REFERENCES `mydb`.`Estaciones` (`idEstaciones`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;




-- -----------------------------------------------------
-- Table `mydb`.`Control_Mant`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Control_Mant` (
  `idControl_Mant` INT NOT NULL AUTO_INCREMENT,
  `Mot_mant` VARCHAR(255) NOT NULL,
  `Tiempo_mant` TIME NOT NULL,
  `Cod_mantenimiento` INT NOT NULL,
  `idEstaciones` INT NOT NULL,
  `idControl_de_circulacion_de_bicicletas` INT NOT NULL,
  `idControl_Repo` INT NOT NULL,
  PRIMARY KEY (`idControl_Mant`, `idEstaciones`, `idControl_de_circulacion_de_bicicletas`, `idControl_Repo`),
  CONSTRAINT `fk_Control_Mantenimiento_Estaciones1`
    FOREIGN KEY (`idEstaciones` , `idControl_de_circulacion_de_bicicletas`)
    REFERENCES `mydb`.`Estaciones` (`idEstaciones` , `idControl_de_circulacion_de_bicicletas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Control_Mantenimiento_Control_de_circulacion_de_bicicletas1`
    FOREIGN KEY (`idControl_Repo`)
    REFERENCES `mydb`.`Control_de_circulacion_de_bicicletas` (`idControl_de_circulacion_de_bicicletas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;




-- -----------------------------------------------------
-- Table `mydb`.`Empleados_tec`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Empleados_tec` (
  `idEmpleados_tec` INT NOT NULL AUTO_INCREMENT,
  `DNI_Empleado` VARCHAR(16) NOT NULL,
  `Nombre_Emp` VARCHAR(45) NOT NULL,
  `Direccion_Emp` VARCHAR(45) NOT NULL,
  `Tel_Emp` CHAR(11) NOT NULL,
  `Posicion_Emp` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idEmpleados_tec`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Materiales_reparación`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Materiales_reparación` (
  `idMateriales_reparación` INT NOT NULL AUTO_INCREMENT,
  `Tipo_pieza` CHAR(2) NOT NULL,
  `Número_pieza` INT NOT NULL,
  `Descripción` TEXT NOT NULL,
  `Control_Mantenimiento_idControl_Mant` INT NOT NULL,
  PRIMARY KEY (`idMateriales_reparación`, `Control_Mantenimiento_idControl_Mant`),
  CONSTRAINT `fk_Materiales_reparación_Control_Mantenimiento1`
    FOREIGN KEY (`Control_Mantenimiento_idControl_Mant`)
    REFERENCES `mydb`.`Control_Mant` (`idControl_Mant`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`Oficinas_Adm`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Oficinas_Adm` (
  `idAdmin` INT NOT NULL AUTO_INCREMENT,
  `CIF` CHAR(9) NOT NULL,
  `Direccion` VARCHAR(45) NOT NULL,
  `Telefono` CHAR(9) NOT NULL,
  `CP` CHAR(5) NOT NULL,
  `Poblacion` VARCHAR(45) NOT NULL,
  `Orden_Gest` CHAR(9) NOT NULL,
  PRIMARY KEY (`idAdmin`),
  CONSTRAINT `fk_Administracion_GESTIONES1`
    FOREIGN KEY (`Orden_Gest`)
    REFERENCES `mydb`.`GESTIONES` (`Cod_GestAdm`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;




-- -----------------------------------------------------
-- Table `mydb`.`Fact_TOTAL`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Fact_TOTAL` (
  `idFact_TOTAL` INT NOT NULL AUTO_INCREMENT,
  `Tipo` VARCHAR(45) BINARY NULL,
  `Importe` FLOAT NOT NULL,
  `Descripcion` VARCHAR(45) NOT NULL,
  `Fact_TOTALcol` VARCHAR(45) NOT NULL,
  `GESTIONES_Cod_GestAdm` CHAR(9) NOT NULL,
  PRIMARY KEY (`idFact_TOTAL`),
  CONSTRAINT `fk_Fact_TOTAL_GESTIONES1`
    FOREIGN KEY (`GESTIONES_Cod_GestAdm`)
    REFERENCES `mydb`.`GESTIONES` (`Cod_GestAdm`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`Empleados_adm`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Oficinas_Adm` (
  `idAdmin` INT NOT NULL AUTO_INCREMENT,
  `CIF` CHAR(9) NOT NULL,
  `Direccion` VARCHAR(45) NOT NULL,
  `Telefono` CHAR(9) NOT NULL,
  `CP` CHAR(5) NOT NULL,
  `Poblacion` VARCHAR(45) NOT NULL,
  `Orden_Gest` CHAR(9) NOT NULL,
  PRIMARY KEY (`idAdmin`),
  CONSTRAINT `fk_Administracion_GESTIONES1`
    FOREIGN KEY (`Orden_Gest`)
    REFERENCES `mydb`.`GESTIONES` (`Cod_GestAdm`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`Empleados_has_GESTIONES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Empleados_has_GESTIONES` (
  `Empleados_idEmpleado` INT NOT NULL,
  `Empleados_Ofi_Designada` CHAR(9) NOT NULL,
  `GESTIONES_Cod_GestAdm` CHAR(9) NOT NULL,
  CONSTRAINT `fk_Empleados_has_GESTIONES_Empleados1`
    FOREIGN KEY (`Empleados_idEmpleado` , `Empleados_Ofi_Designada`)
    REFERENCES `mydb`.`Empleados_adm` (`idEmpleados_adm` , `Ofi_Designada`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Empleados_has_GESTIONES_GESTIONES1`
    FOREIGN KEY (`GESTIONES_Cod_GestAdm`)
    REFERENCES `mydb`.`GESTIONES` (`Cod_GestAdm`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;




-- -----------------------------------------------------
-- Table `mydb`.`Empleados_has_Control_Mant`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Empleados_has_Control_Mant` (
  `Empleados_idEmpleados` INT NOT NULL,
  `Control_Mant_idControl_Mant` INT NOT NULL,
  PRIMARY KEY (`Empleados_idEmpleados`, `Control_Mant_idControl_Mant`),
  CONSTRAINT `fk_Empleados_has_Control_Mant_Empleados1`
    FOREIGN KEY (`Empleados_idEmpleados`)
    REFERENCES `mydb`.`Empleados_tec` (`idEmpleados_tec`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Empleados_has_Control_Mant_Control_Mant1`
    FOREIGN KEY (`Control_Mant_idControl_Mant`)
    REFERENCES `mydb`.`Control_Mant` (`idControl_Mant`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;



SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
