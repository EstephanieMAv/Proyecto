<?php 
class usuario{
    private $nombre;
    private $apellido;
    private $dni;
    private $fecha_Nac;
    private $legajo;
    private $id_Curso;

    public function _constructor($dni, $nombre, $apellido)
    {
        $this->dni = $dni;
        $this->nombre = $nombre;
        $this->apellido = $apellido;
    }

    public function setDNI($dni)
    {
        $this->dni = $dni;
    }
    public function getDNI()
    {
        return $this->dni;
    }

    public function setNombre($nombre)
    {
        $this->nombre = $nombre;
    }
    public function getNombre()
    {
        return $this->nombre;
    }
    
    public function setApellido($apellido)
    {
        $this->apellido = $apellido;
    }
    public function getApellido()
    {
        return $this->apellido;
    }

    public function setFecha_Nac($fecha_Nac)
    {
        $this->fecha_Nac = $fecha_Nac;
    }
    public function getFecha_Nac()
    {
        return $this->fecha_Nac;
    }

    public function setLegajo($legajo)
    {
        $this->legajo = $legajo;
    }
    public function getLegajo()
    {
        return $this->legajo;
    }

    public function setId_Curso($id_Curso)
    {
        $this->id_Curso = $id_Curso;
    }
    public function getId_Curso()
    {
        return $this->id_Curso;
    }

}

?>