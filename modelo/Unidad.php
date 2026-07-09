<?php
require_once("conexion.php");

class Unidad{
    function listarUnidad(){
        $sql = "SELECT * FROM unidad WHERE estado=1";
        global $cnx;
        $resultado = $cnx->query($sql);
        return $resultado;
    }
}
?>