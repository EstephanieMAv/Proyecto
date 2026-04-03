<?php
require_once ("../DAL/abstractMapper.php");

$nombre = $_POST['nombre'];
$apellido = $_POST['apellido'];
$contraseña = $_POST['Dni'];

session_start();
$_SESSION['nombre'] = $nombre;

$consulta = "SELECT * FROM alumno WHERE Nombre='$nombre', Apellido='$apellido' and DNIalumno='$contraseña'";
$resultado = mysqli_query($conexion, $consulta);

$filas = mysqli_num_rows($resultado);

if($filas){
    header("location:home.html");
}else{
    echo "No existen sus datos en la db";
}

mysqli_free_result($resultado);
mysqli_close($conexion);

?>