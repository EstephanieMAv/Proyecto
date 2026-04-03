<?php
 abstract class AbstractMapper
{
    private $usuario = "root";
    private $contraseña = "";
    private $servidor = "localhost";
    private $basedeDatos = "inscrpcionprevias";
    protected $consulta;
    
    public function setConsulta($consulta){
        $this->consulta = $consulta;
    }

    public function Execute(){
        $conexion = mysqli_connect($this->servidor, $this->usuario)or die ("Error al conectar: ");
        mysqli_set_charset($conexion, 'utf8');

        $baseDatos = mysqli_select_db($conexion, $this->basedeDatos)or die("Error al seleccionar la BD: ");
        mysqli_query($conexion, $this->consulta);
        mysqli_close($conexion);
    }


}
?>