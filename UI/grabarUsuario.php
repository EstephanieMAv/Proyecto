<?php
     require_once("./Entidades/Usuario.php");
     require_once("./BLL/UsuarioBLL.php");

     $usuarioBLL = new UsuarioBLL();
    
     $Usuario = new Usuario();

     if(isset($_POST["Nombre"]))
     {
        $Usuario->setNombre($_POST["Nombre"]);
     }
     if(isset($_POST["Apellido"]))
     {
        $Usuario->setApellido($_POST["Apellido"]);
     }
     if(isset($_POST["DNI"]))
     {
       $Usuario->setDni($_POST["DNI"]);
     }

  
    $usuarioBLL->grabarUsuario($Usuario);



?>