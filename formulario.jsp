<%@ page language="java" contentType="text/html; charset=UTF-8"  %>
<!DOCTYPE html>
<html lang="es">
<head>
    <%@ page import="java.io.*"%>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario de Inscripción - TecNM Cuautla</title>


    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
            background-color: #007bff;
            color: white;
        }

        header img {
            width: 150px;
        }

        .container {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .form-container {
            background-color: white;
            justify-self: center;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
            padding: 30px;
            width: 80%;
            /* box-sizing: border-box; */
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr; /* Dos columnas de igual ancho */
            gap: 30px; /* Espacio entre columnas */
        }

        .form-question {
            display: grid;
            /* justify-content: space-between;
            gap: 10px;
            flex: 0 1 calc(50% - 10px); Cada columna ocupa el 50% del ancho, menos 10px de espacio */
            grid-template-columns: 30% 70%;
            gap: 10px;
        }

        h2 {
            margin-bottom: 20px;
            text-align: center;
            color: #007bff;
        }

        h3 {
            margin-top: 30px;
            margin-bottom: 15px;
            color: #007bff;
        }

        label {
            /* display: block; */
            margin: 10px 0 5px;
        }

        input[type="text"],
        input[type="password"],
        input[type="number"],
        textarea,
        select {
            width: 100%;
            padding: 10px;
            margin-bottom: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 16px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            border-radius: 5px;
            width: 100%;
            font-size: 16px;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }

        textarea {
            resize: vertical;
        }

        /* Estilos para la parte de Login */
        .login-container {
            width: 100%;
            max-width: 400px;
            background-color: #fff;
            padding: 20px;
            margin: 20px auto;
            border-radius: 10px;
            box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.1);
        }

        .login-container h2 {
            text-align: center;
            margin-bottom: 20px;
            font-size: 24px;
        }

        .login-container label {
            margin: 10px 0 5px;
            font-weight: bold;
        }
    </style>
</head>
<body>
     <!-- los logos del Login -->
<header>
    <img src="./res/tecnm.png" alt="Logo TecNM">
    <img src="./res/its.png" alt="Logo Institución">
</header>

<div class="container">
    <!-- Contenedor para el Login -->
    <div class="login-container" id="loginSection">
        <h2>Login</h2>
        <form onsubmit="return handleLogin(event)">
            <label for="username">Correo institucional </label>
            <input type="text" id="username" required pattern="^\d{8}@cuautla\.tecnm\.mx$" title="Debe tener 8 dígitos antes del @ y terminar con @cuautla.tecnm.mx">

            <label for="password">Contraseña </label>
            <input type="password" id="password" required pattern="^\d{4}$" title="La contraseña debe contener 4 dígitos">
            
            <input type="submit" value="Ingresar">
        </form>
    </div>
</div>

<div class="" id="formSection" style="display: none; margin-bottom: 20px;">
    <h2>Formulario de Inscripción</h2>
    <!-- Formulario de Inscripción -->
    <div class="form-container">
        <form class="form-grid" id="questionForm" action="<%=request.getContextPath()%>/registro" method="post">

            <!-- Sección 1: Datos Personales -->
            <section>
                <h3>Sección 1: Datos personales</h3>

                <div class="form-question">
                    <label for="nombre">Nombre*:</label>
                    <input type="text" id="nombre"  name="nombre"  required pattern="^[A-Za-zÁÉÍÓÚáéíóúÄËÏÖÜäëïöüÑñ\s]+$" title="El nombre debe contener solo letras, incluyendo caracteres con tilde y la letra ñ." placeholder="Introduce tu nombre">

                </div>

                <div class="form-question">
                    <label for="apellido_paterno">Apellido Paterno*:</label>
                    <input type="text" id="apellido_paterno"  name="apellido_paterno"  required pattern="^[A-Za-zÁÉÍÓÚáéíóúÄËÏÖÜäëïöüÑñ\s]+$" title="El apellido paterno debe contener solo letras, incluyendo caracteres con tilde y la letra ñ." placeholder="Introduce tu apellido paterno">
                </div>

                <div class="form-question">
                    <label for="apellido_materno">Apellido Materno*:</label>
                    <input type="text" id="apellido_materno"  name="apellido_materno"  required pattern="^[A-Za-zÁÉÍÓÚáéíóúÄËÏÖÜäëïöüÑñ\s]+$" title="El apellido materno debe contener solo letras, incluyendo caracteres con tilde y la letra ñ." placeholder="Introduce tu apellido materno">
                </div>

                <div class="form-question">
                    <label for="numero_control">Número de Control*:</label>
                    <input type="text" id="numero_control"  name="numero_control" minlength="8" required pattern="^\d{8}$" title="El número de control debe tener exactamente 8 dígitos" placeholder="Introduce tu numero de control">
                </div>

                <div class="form-question">
                    <label for="carrera">Carrera*:</label>
                    <select id="carrera"  name="carrera" required>
                        <option value="Ingeniería Civil">Ingeniería Civil</option>
                        <option value="Ingeniería Industrial">Ingeniería Industrial</option>
                        <option value="Ingeniería Electrónica">Ingeniería Electrónica</option>
                        <option value="Ingeniería Mecatrónica">Ingeniería Mecatrónica</option>
                        <option value="Ingeniería en Gestión Empresarial">Ingeniería en Gestión Empresarial</option>
                        <option value="Ingeniería en Sistemas Computacionales">Ingeniería en Sistemas Computacionales</option>
                        <option value="Contador Público">Contador Público</option>
                    </select>
                </div>

                <div class="form-question">
                    <label for="correo">Correo electrónico institucional*:</label>
                    <input type="text" id="correo" name="correo" required pattern="^[0-9]{8}@cuautla\.tecnm\.mx$" title="Debe tener 8 dígitos antes del @ y terminar con @cuautla.tecnm.mx" placeholder="Introduce tu correo institucional">
                </div>

                <div class="form-question">
                    <label for="telefono"> Teléfono *:</label>
                    <input type="text" id="telefono" name="telefono" required pattern="^735\d{7}$" title="El número debe comenzar con '735' y tener exactamente 10 dígitos">
                </div>

                <!-- genero -->
                <div class="form-question">
                    <label>Género*:</label>
                    <div style="display: flex; align-items: center;">
                        <input type="radio" id="mujer" name="genero" value="Mujer" required>
                        <label for="mujer">Mujer</label>
                        <span style="margin: 0 10px;">&nbsp;</span> <!-- Espacio entre botones -->
                        <input type="radio" id="hombre" name="genero" value="Hombre" required>
                        <label for="hombre">Hombre</label>
                        <span style="margin: 0 10px;">&nbsp;</span> <!-- Espacio entre botones -->
                        <input type="radio" id="otro" name="genero" value="Otro" required>
                        <label for="otro">Otro</label>
                    </div>
                </div>

                <div class="form-question">
                    <label for="edad">Edad*:</label>
                    <input type="number" id="edad" name="edad" required min="16" max="65" step="1" placeholder="18 a 65 años">
                </div>

                <!-- Nuevos campos -->
                <div class="form-question">
                    <label for="codigo_Postal">Código_Postal*:</label>
                    <input type="text" id="codigo_Postal" name="codigo_Postal" pattern="\d{5}" title="Ingrese un código postal de 5 dígitos." required>
                </div>

                <div class="form-question">
                    <label for="direccion">Domicio*:</label>
                    <input type="text" id="direccion" name="direccion" required placeholder="Introduce tu domicio">
                </div>

                <div class="form-question">
                    <label for="estado">Estado*:</label>
                    <select id="estado" name="estado" required>
                        <option value="">Seleccione un Estado</option>
                        <option value="Aguascalientes">Aguascalientes</option>
                        <option value="Baja California">Baja California</option>
                        <option value="Baja California Sur">Baja California Sur</option>
                        <option value="Campeche">Campeche</option>
                        <option value="Chiapas">Chiapas</option>
                        <option value="Chihuahua">Chihuahua</option>
                        <option value="Coahuila">Coahuila</option>
                        <option value="Colima">Colima</option>
                        <option value="Durango">Durango</option>
                        <option value="Guanajuato">Guanajuato</option>
                        <option value="Guerrero">Guerrero</option>
                        <option value="Hidalgo">Hidalgo</option>
                        <option value="Jalisco">Jalisco</option>
                        <option value="Mexico">Estado de México</option>
                        <option value="Michoacán">Michoacán</option>
                        <option value="Morelos">Morelos</option>
                        <option value="Nayarit">Nayarit</option>
                        <option value="Nuevo León">Nuevo León</option>
                        <option value="Oaxaca">Oaxaca</option>
                        <option value="Puebla">Puebla</option>
                        <option value="Querétaro">Querétaro</option>
                        <option value="Quintana Roo">Quintana Roo</option>
                        <option value="San Luis Potosí">San Luis Potosí</option>
                        <option value="Sinaloa">Sinaloa</option>
                        <option value="Sonora">Sonora</option>
                        <option value="Tabasco">Tabasco</option>
                        <option value="Tamaulipas">Tamaulipas</option>
                        <option value="Tlaxcala">Tlaxcala</option>
                        <option value="Veracruz">Veracruz</option>
                        <option value="Yucatán">Yucatán</option>
                        <option value="Zacatecas">Zacatecas</option>
                    </select>
                </div>

                <div class="form-question">
                    <label for="ciudad">Ciudad*:</label>
                    <input type="text" id="ciudad" name="ciudad" required placeholder="Introduce tu ciudad">
                </div>

            </section>
            <section>

                <!-- Sección 2: Información Académica -->
                <h3>Sección 2: Información académica</h3>
                <div class="form-question">
                    <label for="semestre">Semestre actual*:</label>
                    <select id="semestre" name="semestre" required>
                        <option value="">seleccione un semestre </option>
                        <option value="1">1</option>
                        <option value="2">2</option>
                        <option value="3">3</option>
                        <option value="4">4</option>
                        <option value="5">5</option>
                        <option value="6">6</option>
                        <option value="7">7</option>
                        <option value="8">8</option>
                        <option value="9">9</option>
                        <option value="10">10</option>
                    </select>
                </div>

                <div class="form-question">
                    <label for="promedio">Promedio general hasta el momento*:</label>
                    <input type="number" id="promedio"  name="promedio" min="0" max="100" step="1">
                </div>
        
                <div class="form-question">
                    <label for="becas">¿Estás inscrito actualmente en algún programa de becas?*:</label>
                    <select id="becas" name="becas" required>
                        <option value="Sí">Sí</option>
                        <option value="No">No</option>
                    </select>
                </div>
                <br>

                <label for="materias">Materias que estás cursando en este semestre:</label>
                <textarea id="materias" rows="4" name="materias" placeholder="Ej. fundamentos de programacion"></textarea>
                
                <label for="profesor_recomendado">¿Qué profesor recomendarías a otros estudiantes?</label>
                <input type="text" id="profesor_recomendado" name="profesor_recomendado">
                
                <label for="profesor_no_recomendado">¿Hay algún profesor con el que no te sientas cómodo o que no recomendarías? </label>
                <textarea id="profesor_no_recomendado" rows="4" name="profesor_no_recomendado"></textarea>

                <!-- Sección 3: Preferencias y Actividades Extracurriculares -->
        
                <div class="form-grid">
                    <label>¿Participas en actividades extracurriculares?*:</label>
                    <div style="display: flex; align-items: center;">
                        <input type="radio" id="extracurricular_si" name="extracurriculares" value="Sí" required onchange="toggleCargoField()">
                        <label for="extracurricular_si">Sí</label>
                        <span style="margin: 0 10px;">&nbsp;</span> <!-- Espacio entre botones -->
                        <input type="radio" id="extracurricular_no" name="extracurriculares" value="No" required onchange="toggleCargoField()">
                        <label for="extracurricular_no">No</label>
                    </div>
                </div>
                <br>

            
                
               

                <div class="form-grid">
                    <label for="taller_actual">¿En qué taller estás actualmente?*:</label>
                    <select id="taller_actual" name="taller_actualmente" required>
                        <option value="">Seleccione...</option>
                        <option value="deportivo">Deportivo</option>
                        <option value="civico">Cívico</option>
                        <option value="cultural">Cultural</option>
                        <option value="otro">Otro</option>
                    </select>
                </div>


                <!-- Sección 5: Confirmación -->
                <h3>Sección 3: Confirmación</h3>
                <label for="terminos">Confirmo que la información proporcionada es correcta.*:</label>
                <input type="checkbox" id="terminos" name="terminos" required>
                
                <br><br>
                <input type="submit" value="Enviar">
                
            </section>
        </form>
    </div>
</div>
</body>
<script>
    // Mostrar el formulario de inscripción
    function abrirFormularioInscripcion(event) {
        event.preventDefault(); // Evitar el envío del formulario
        document.getElementById('loginSection').style.display = 'none';
        document.getElementById('formSection').style.display = 'block'; // Mostrar formulario
    }

    // Función para manejar el login
    function handleLogin(event) {
        event.preventDefault();  // Evitar que el formulario se envíe automáticamente
        const username = document.getElementById('username').value;
        const password = document.getElementById('password').value;

        // Validar formato de correo y contraseña
        const emailPattern = /^\d{8}@cuautla\.tecnm\.mx$/;
        const passwordPattern = /^\d{4}$/;

        if (emailPattern.test(username) && passwordPattern.test(password)) {
            alert('Inicio de sesión exitoso.');
            document.getElementById('loginSection').style.display = 'none';
            document.getElementById('formSection').style.display = 'grid'; // Mostrar formulario
        } else {
            alert('Error en el inicio de sesión. Asegúrate de que el correo y la contraseña sean correctos.');
        }
    }

    // Función para manejar el envío del formulario de inscripción
    function handleFormSubmit(event) {
        event.preventDefault(); // Evitar el envío del formulario
        const form = event.target;
        if (!form.checkValidity()) {
            alert('Por favor, corrija los errores en el formulario.');
            event.preventDefault();
        } else {
            alert('Formulario enviado correctamente. Redirigiendo al login...');
            document.getElementById('formSection').style.display = 'none';
            document.getElementById('loginSection').style.display = 'block'; // Volver al login
            document.getElementById('questionForm').reset(); // Restablecer el formulario
        }
    }

    // Función para validar el campo de texto (solo letras)
    function validarTexto(event) {
        const input = event.target;
        const regex = /^[a-zA-Z\s]+$/;
        if (!regex.test(input.value)) {
            input.setCustomValidity('Este campo solo puede contener letras.');
        } else {
            input.setCustomValidity('');
        }
    }

    // Función para validar los campos numéricos
    function validarNumero(event) {
        const input = event.target;
        const regex = /^\d+$/;
        if (!regex.test(input.value)) {
            input.setCustomValidity('Este campo solo puede contener números.');
        } else {
            input.setCustomValidity('');
        }
    }

    // Añadir event listeners a los campos
    document.getElementById('nombre').addEventListener('input', validarTexto);
    document.getElementById('apellido_paterno').addEventListener('input', validarTexto);
    document.getElementById('apellido_materno').addEventListener('input', validarTexto);
    document.getElementById('telefono').addEventListener('input', validarNumero);
    document.getElementById('edad').addEventListener('input', validarNumero);
    document.getElementById('numero_control').addEventListener('input', validarNumero);
    document.getElementById('codigopostal').addEventListener('input', validarNumero);
    document.getElementById('direccion').addEventListener('input', validarTexto);
    document.getElementById('ciudad').addEventListener('input', validarTexto);
</script>
</html>