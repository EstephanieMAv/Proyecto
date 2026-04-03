<?php
require_once("./Entidades/Usuario.php");
require_once("abstractMapper.php");

class UsuarioDAL extends AbstractMapper{

function insertUsuario($usuario){
        $consulta = (sprintf("INSERT INTO alumno (DNIalumno, nombre, apellido)
                VALUES('%s','%s','%s');", $usuario->getDNI(), $usuario->getNombre(), $usuario->getApellido()));

       $this->setConsulta($consulta);
       $this->Execute();
    }


}

?>