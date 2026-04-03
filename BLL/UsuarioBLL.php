<?php 
require_once("./DAL/UsuarioDAL.php");
require_once("./Entidades/Usuario.php");

class UsuarioBLL{
public function grabarUsuario($usuario){
   // validar_Nom($usuario->getNombre());

    $usuarioDAL = new UsuarioDAL();
    $usuarioDAL->insertUsuario($usuario);
}


function validar_Nom ($nombre){
    if (preg_match("/^['a-zA-Z-']$/", $nombre)) return "El nombre no coincide con un usuario";
    return false;
} 

function validar_Ape ($apellido){
    if (preg_match("/^['a-zA-Z-']$/", $apellido)) return "El apellido no coincide con el usuario";
    return false;
} 

function validar_Pass ($contraseña){
    if (preg_match("/^['0-9']$/", $contraseña)) return "La contraseña no coincide con un usuario";
    return false;
} 



    

}

?>