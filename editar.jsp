<%@ page language="java" contentType="text/html; charset=UTF-8"  %>
<!DOCTYPE html>
<html lang="es">
<head>
    <%@ page import="java.io.*"%>
    <%@ page import="java.sql.*" %>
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


<%-- Codigo jsp --%>
    <%
        String id = request.getParameter("id"); // Obtener el ID desde la URL
        String nombre = "", apellidoPaterno = "", apellidoMaterno = "", numeroControl = "", carrera = "", correo = "", telefono = "", genero = "", codigoPostal = "", direccion = "", estado = "", ciudad = "", semestre = "", becas = "", materias = "", profesorRecomendado = "", profesorNoRecomendado = "", extracurriculares = "", tallerActual = "";
        int edad = 0, promedio = 0;

        // Conexión a la base de datos
        String DB_URL = "jdbc:postgresql://localhost:5432/formulario";
        String DB_USER = "root";
        String DB_PASSWORD = "1234567";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            Class.forName("org.postgresql.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Consulta SQL para obtener los datos del estudiante
            String sql = "SELECT * FROM estudiantes WHERE id = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, Integer.parseInt(id));
            rs = stmt.executeQuery();

            if (rs.next()) {
                nombre = rs.getString("nombre");
                apellidoPaterno = rs.getString("apellido_paterno");
                apellidoMaterno = rs.getString("apellido_materno");
                numeroControl = rs.getString("numero_control");
                carrera = rs.getString("carrera");
                correo = rs.getString("correo");
                telefono = rs.getString("telefono");
                genero = rs.getString("genero");
                edad = rs.getInt("edad");
                codigoPostal = rs.getString("codigo_postal");
                direccion = rs.getString("direccion");
                estado = rs.getString("estado");
                ciudad = rs.getString("ciudad");
                semestre = rs.getString("semestre");
                promedio = rs.getInt("promedio");
                becas = rs.getString("becas");
                materias = rs.getString("materias");
                profesorRecomendado = rs.getString("profesor_recomendado");
                profesorNoRecomendado = rs.getString("profesor_no_recomendado");
                extracurriculares = rs.getString("extracurriculares");
                tallerActual = rs.getString("taller_actual");

            }
        } catch (Exception e) {
            out.println("<p>Error al obtener los datos: " + e.getMessage() + "</p>");
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                out.println("<p>Error al cerrar la conexión: " + e.getMessage() + "</p>");
            }
        }
    %>

<div class="" id="formSection" style="display: grid; margin-bottom: 20px;">
    <h2>Formulario de Inscripción</h2>
    <!-- Formulario de Inscripción -->
    <div class="form-container">
        <form class="form-grid" id="questionForm" action="<%=request.getContextPath()%>/actualizar" method="post" >

            <!-- Sección 1: Datos Personales -->
            <section>
                <h3>Sección 1: Datos personales</h3>

                <input type="hidden" name="id" value="<%= id %>">

                <div class="form-question">
                    <label for="nombre">Nombre*:</label>
                    <input type="text" id="nombre"  name="nombre"  required pattern="^[A-Za-zÁÉÍÓÚáéíóúÄËÏÖÜäëïöüÑñ\s]+$" title="El nombre debe contener solo letras, incluyendo caracteres con tilde y la letra ñ." placeholder="Introduce tu nombre" value="<%= nombre %>">

                </div>

                <div class="form-question">
                    <label for="apellido_paterno">Apellido Paterno*:</label>
                    <input type="text" id="apellido_paterno"  name="apellido_paterno"  required pattern="^[A-Za-zÁÉÍÓÚáéíóúÄËÏÖÜäëïöüÑñ\s]+$" title="El apellido paterno debe contener solo letras, incluyendo caracteres con tilde y la letra ñ." placeholder="Introduce tu apellido paterno" value="<%= apellidoPaterno %>">
                </div>

                <div class="form-question">
                    <label for="apellido_materno">Apellido Materno*:</label>
                    <input type="text" id="apellido_materno"  name="apellido_materno"  required pattern="^[A-Za-zÁÉÍÓÚáéíóúÄËÏÖÜäëïöüÑñ\s]+$" title="El apellido materno debe contener solo letras, incluyendo caracteres con tilde y la letra ñ." placeholder="Introduce tu apellido materno" value="<%= apellidoMaterno %>">
                </div>

                <div class="form-question">
                    <label for="numero_control">Número de Control*:</label>
                    <input type="text" id="numero_control"  name="numero_control" minlength="8" required pattern="^\d{8}$" title="El número de control debe tener exactamente 8 dígitos" placeholder="Introduce tu numero de control" value="<%= numeroControl %>">
                </div>

                <div class="form-question">
                    <label for="carrera">Carrera*:</label>
                    <select id="carrera"  name="carrera" required>
                        <option value="Ingeniería Civil" <%= "Ingeniería Civil".equals(carrera) ? "selected" : "" %> >Ingeniería Civil</option>
                        <option value="Ingeniería Industrial" <%= "Ingeniería Industrial".equals(carrera) ? "selected" : "" %> >Ingeniería Industrial</option>
                        <option value="Ingeniería Electrónica" <%= "Ingeniería Electrónica".equals(carrera) ? "selected" : "" %> >Ingeniería Electrónica</option>
                        <option value="Ingeniería Mecatrónica" <%= "Ingeniería Mecatrónica".equals(carrera) ? "selected" : "" %> >Ingeniería Mecatrónica</option>
                        <option value="Ingeniería en Gestión Empresarial" <%= "Ingeniería en Gestión Empresarial".equals(carrera) ? "selected" : "" %> >Ingeniería en Gestión Empresarial</option>
                        <option value="Ingeniería en Sistemas Computacionales" <%= "Ingeniería en Sistemas Computacionales".equals(carrera) ? "selected" : "" %> >Ingeniería en Sistemas Computacionales</option>
                        <option value="Contador Público" <%= "Contador Público".equals(carrera) ? "selected" : "" %> >Contador Público</option>
                    </select>
                </div>

                <div class="form-question">
                    <label for="correo">Correo electrónico institucional*:</label>
                    <input type="text" id="correo" name="correo" required pattern="^[0-9]{8}@cuautla\.tecnm\.mx$" title="Debe tener 8 dígitos antes del @ y terminar con @cuautla.tecnm.mx" placeholder="Introduce tu correo institucional" value="<%= correo %>">
                </div>

                <div class="form-question">
                    <label for="telefono"> Teléfono *:</label>
                    <input type="text" id="telefono" name="telefono" required pattern="^735\d{7}$" title="El número debe comenzar con '735' y tener exactamente 10 dígitos" value="<%= telefono %>" >
                </div>

                <!-- genero -->
                <div class="form-question">
                    <label>Género*:</label>
                    <div style="display: flex; align-items: center;">
                        <input type="radio" id="mujer" name="genero" value="Mujer" required <%= "Mujer".equals(genero) ? "checked" : "" %> >
                        <label for="mujer">Mujer</label>
                        <span style="margin: 0 10px;">&nbsp;</span> <!-- Espacio entre botones -->
                        <input type="radio" id="hombre" name="genero" value="Hombre" required <%= "Hombre".equals(genero) ? "checked" : "" %> >
                        <label for="hombre">Hombre</label>
                        <span style="margin: 0 10px;">&nbsp;</span> <!-- Espacio entre botones -->
                        <input type="radio" id="otro" name="genero" value="Otro" required <%= "Otro".equals(genero) ? "checked" : "" %> >
                        <label for="otro">Otro</label>
                    </div>
                </div>

                <div class="form-question">
                    <label for="edad">Edad*:</label>
                    <input type="number" id="edad" name="edad" required min="16" max="65" step="1" placeholder="18 a 65 años" value="<%= edad %>" >
                </div>

                <!-- Nuevos campos -->
                <div class="form-question">
                    <label for="codigo_Postal">Código_Postal*:</label>
                    <input type="text" id="codigo_Postal" name="codigo_Postal" pattern="\d{5}" title="Ingrese un código postal de 5 dígitos." required value="<%= codigoPostal %>" >
                </div>

                <div class="form-question">
                    <label for="direccion">Domicio*:</label>
                    <input type="text" id="direccion" name="direccion" required placeholder="Introduce tu domicio" value="<%= direccion %>" >
                </div>

                <div class="form-question">
                    <label for="estado">Estado*:</label>
                    <select id="estado" name="estado" required>
                        <option value="">Seleccione un Estado</option>
                        <option value="Aguascalientes" <%= "Aguascalientes".equals(estado) ? "selected" : "" %> >Aguascalientes</option>
                        <option value="Baja California" <%= "Baja California".equals(estado) ? "selected" : "" %> >Baja California</option>
                        <option value="Baja California Sur" <%= "Baja California Sur".equals(estado) ? "selected" : "" %> >Baja California Sur</option>
                        <option value="Campeche" <%= "Campeche".equals(estado) ? "selected" : "" %> >Campeche</option>
                        <option value="Chiapas" <%= "Chiapas".equals(estado) ? "selected" : "" %> >Chiapas</option>
                        <option value="Chihuahua" <%= "Chihuahua".equals(estado) ? "selected" : "" %> >Chihuahua</option>
                        <option value="Coahuila" <%= "Coahuila".equals(estado) ? "selected" : "" %> >Coahuila</option>
                        <option value="Colima" <%= "Colima".equals(estado) ? "selected" : "" %> >Colima</option>
                        <option value="Durango" <%= "Durango".equals(estado) ? "selected" : "" %> >Durango</option>
                        <option value="Guanajuato" <%= "Guanajuato".equals(estado) ? "selected" : "" %> >Guanajuato</option>
                        <option value="Guerrero" <%= "Guerrero".equals(estado) ? "selected" : "" %> >Guerrero</option>
                        <option value="Hidalgo" <%= "Hidalgo".equals(estado) ? "selected" : "" %> >Hidalgo</option>
                        <option value="Jalisco" <%= "Jalisco".equals(estado) ? "selected" : "" %> >Jalisco</option>
                        <option value="Mexico" <%= "Mexico".equals(estado) ? "selected" : "" %> >Estado de México</option>
                        <option value="Michoacán" <%= "Michoacán".equals(estado) ? "selected" : "" %> >Michoacán</option>
                        <option value="Morelos" <%= "Morelos".equals(estado) ? "selected" : "" %> >Morelos</option>
                        <option value="Nayarit" <%= "Nayarit".equals(estado) ? "selected" : "" %> >Nayarit</option>
                        <option value="Nuevo León" <%= "Nuevo León".equals(estado) ? "selected" : "" %> >Nuevo León</option>
                        <option value="Oaxaca" <%= "Oaxaca".equals(estado) ? "selected" : "" %> >Oaxaca</option>
                        <option value="Puebla" <%= "Puebla".equals(estado) ? "selected" : "" %> >Puebla</option>
                        <option value="Querétaro" <%= "Querétaro".equals(estado) ? "selected" : "" %> >Querétaro</option>
                        <option value="Quintana Roo" <%= "Quintana Roo".equals(estado) ? "selected" : "" %> >Quintana Roo</option>
                        <option value="San Luis Potosí" <%= "San Luis Potosí".equals(estado) ? "selected" : "" %> >San Luis Potosí</option>
                        <option value="Sinaloa" <%= "Sinaloa".equals(estado) ? "selected" : "" %> >Sinaloa</option>
                        <option value="Sonora" <%= "Sonora".equals(estado) ? "selected" : "" %> >Sonora</option>
                        <option value="Tabasco" <%= "Tabasco".equals(estado) ? "selected" : "" %> >Tabasco</option>
                        <option value="Tamaulipas" <%= "Tamaulipas".equals(estado) ? "selected" : "" %> >Tamaulipas</option>
                        <option value="Tlaxcala" <%= "Tlaxcala".equals(estado) ? "selected" : "" %> >Tlaxcala</option>
                        <option value="Veracruz" <%= "Veracruz".equals(estado) ? "selected" : "" %> >Veracruz</option>
                        <option value="Yucatán" <%= "Yucatán".equals(estado) ? "selected" : "" %> >Yucatán</option>
                        <option value="Zacatecas" <%= "Zacatecas".equals(estado) ? "selected" : "" %> >Zacatecas</option>
                    </select>
                </div>

                <div class="form-question">
                    <label for="ciudad">Ciudad*:</label>
                    <input type="text" id="ciudad" name="ciudad" required placeholder="Introduce tu ciudad" value="<%= ciudad %>" >
                </div>

            </section>
            <section>

                <!-- Sección 2: Información Académica -->
                <h3>Sección 2: Información académica</h3>
                <div class="form-question">
                    <label for="semestre">Semestre actual*:</label>
                    <select id="semestre" name="semestre" required>
                        <option value="">seleccione un semestre </option>
                        <option value="1" <%= "1".equals(semestre) ? "selected" : "" %> >1</option>
                        <option value="2" <%= "2".equals(semestre) ? "selected" : "" %> >2</option>
                        <option value="3" <%= "3".equals(semestre) ? "selected" : "" %> >3</option>
                        <option value="4" <%= "4".equals(semestre) ? "selected" : "" %> >4</option>
                        <option value="5" <%= "5".equals(semestre) ? "selected" : "" %> >5</option>
                        <option value="6" <%= "6".equals(semestre) ? "selected" : "" %> >6</option>
                        <option value="7" <%= "7".equals(semestre) ? "selected" : "" %> >7</option>
                        <option value="8" <%= "8".equals(semestre) ? "selected" : "" %> >8</option>
                        <option value="9" <%= "9".equals(semestre) ? "selected" : "" %> >9</option>
                        <option value="10" <%= "10".equals(semestre) ? "selected" : "" %> >10</option>
                    </select>
                </div>

                <div class="form-question">
                    <label for="promedio">Promedio general hasta el momento*:</label>
                    <input type="number" id="promedio"  name="promedio" min="0" max="100" step="1" value="<%= promedio %>" >
                </div>
        
                <div class="form-question">
                    <label for="becas">¿Estás inscrito actualmente en algún programa de becas?*:</label>
                    <select id="becas" name="becas" required>
                        <option value="Sí" <%= "Sí".equals(becas) ? "selected" : "" %> >Sí</option>
                        <option value="No" <%= "No".equals(becas) ? "selected" : "" %> >No</option>
                    </select>
                </div>
                <br>

                <label for="materias">Materias que estás cursando en este semestre:</label>
                <textarea id="materias" rows="4" name="materias" placeholder="Ej. fundamentos de programacion"><%= materias %></textarea>
                
                <label for="profesor_recomendado">¿Qué profesor recomendarías a otros estudiantes?</label>
                <input type="text" id="profesor_recomendado" name="profesor_recomendado" value="<%= profesorRecomendado %>" >
                
                <label for="profesor_no_recomendado">¿Hay algún profesor con el que no te sientas cómodo o que no recomendarías? </label>
                <textarea id="profesor_no_recomendado" rows="4" name="profesor_no_recomendado"><%= profesorNoRecomendado %></textarea>

                <!-- Sección 3: Preferencias y Actividades Extracurriculares -->
        
                <div class="form-grid">
                    <label>¿Participas en actividades extracurriculares?*:</label>
                    <div style="display: flex; align-items: center;">
                        <input type="radio" id="extracurricular_si" name="extracurriculares" value="Sí" required  <%= "Sí".equals(extracurriculares) ? "checked" : "" %> >
                        <label for="extracurricular_si">Sí</label>
                        <span style="margin: 0 10px;">&nbsp;</span> <!-- Espacio entre botones -->
                        <input type="radio" id="extracurricular_no" name="extracurriculares" value="No" required  <%= "No".equals(extracurriculares) ? "checked" : "" %> >
                        <label for="extracurricular_no">No</label>
                    </div>
                </div>
                <br>

                <div class="form-grid">
                    <label for="taller_actual">¿En qué taller estás actualmente?*:</label>
                    <select id="taller_actual" name="taller_actualmente" required>
                        <option value="">Seleccione...</option>
                        <option value="deportivo" <%= "deportivo".equals(tallerActual) ? "selected" : "" %> >Deportivo</option>
                        <option value="civico" <%= "civico".equals(tallerActual) ? "selected" : "" %> >Cívico</option>
                        <option value="cultural" <%= "cultural".equals(tallerActual) ? "selected" : "" %> >Cultural</option>
                        <option value="otro" <%= "otro".equals(tallerActual) ? "selected" : "" %> >Otro</option>
                    </select>
                </div>


                <!-- Sección 5: Confirmación -->
                <h3>Sección 3: Confirmación</h3>
                <label for="terminos">Confirmo que la información proporcionada es correcta.*:</label>
                <input type="checkbox" id="terminos" name="terminos" required>
                
                <br><br>
                <input type="submit" value="Actualizar">
                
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