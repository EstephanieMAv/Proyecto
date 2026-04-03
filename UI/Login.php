<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login de usuario</title>
    <link href="css/style.css" rel="stylesheet">  
</head>
<body>
    <div class="hero">
        <div class="form-box">
            <div class="button-box">
                <div id="btn"> </div>
                <button type="button" class="toggle-btn" onClick="login()">Iniciar</button>
                <button type="button" class="toggle-btn" onClick="register()">Registrar</button>
            </div>
            <form action="validar.php" method="POST" id="login" class="input-group" > 
                <input type="text" class="input-field" id="nombre" placeholder="Nombre" required>
                <input type="text" class="input-field" id="apellido" placeholder="Apellido" required>
                <input type="password" class="input-field" id="Dni" placeholder="Ingrese DNI" required>
                <button type="submit" class="submit-btn" name="enviar">Ingresar</button>
            </form>
            <form  action="grabarUsuario.php" method="POST" id="register" class="input-group"> 
                <input type="text" class="input-field" id="Nombre" name="Nombre" placeholder="Nombre" required>
                <input type="text" class="input-field" id="Apellido" name="Apellido" placeholder="Apellido" required>
                <input type="number" class="input-field" id="DNI"  name="DNI" placeholder="Ingrese su DNI" required>
                <button type="submit" class="submit-btn" name="enviar">Registrar</button>
            </form>
        </div>
       
    </div>
    <script>
            var x =document.getElementById("login");
            var y =document.getElementById("register");
            var z =document.getElementById("btn");

            function register() {
                x.style.left="-400px"
                y.style.left="50px"
                z.style.left="110px"
                
            }

            function login() {
                x.style.left="50px"
                y.style.left="450px"
                z.style.left="0px"
                
            }
    </script>
</body>
</html>