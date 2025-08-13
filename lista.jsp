<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Consulta de Estudiantes</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f8ff; /* Fondo azul claro */
            color: #333;
            margin: 0;
            padding: 20px;
        }
        h1 {
            color: #004080; /* Azul oscuro */
        }
        table {
            border-collapse: collapse;
            width: 100%;
            margin-bottom: 20px;
        }
        th, td {
            border: 1px solid #b0c4de; /* Azul grisáceo */
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #4682b4; /* Azul intermedio */
            color: white;
        }
        tr:nth-child(even) {
            background-color: #d3e7f0; /* Azul claro */
        }
        tr:nth-child(odd) {
            background-color: #f0f8ff; /* Fondo más claro */
        }
        a {
            color: #004080; /* Azul oscuro */
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
        button {
            background-color: #4682b4; /* Azul intermedio */
            color: white;
            border: none;
            padding: 10px 15px;
            font-size: 14px;
            cursor: pointer;
            border-radius: 5px;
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

        button:hover {
            background-color: #5a9bd3; /* Azul más brillante */
        }
        .add-user-container {
            text-align: right;
            margin-top: 20px;
        }
    </style>
</head>
<body>

    <header>
        <img src="./res/tecnm.png" alt="Logo TecNM">
        <img src="./res/its.png" alt="Logo Institución">
    </header>

    <h1>Lista de Estudiantes</h1>
    <form action="<%=request.getContextPath()%>/eliminar" method="post">
        <table>
            <tr>
                <th>
                    <button type="submit">Delete</button>
                </th>
                <th>ID</th>
                <th>Nombre</th>
                <th>Apellido Paterno</th>
                <th>Apellido Materno</th>
                <th>Correo</th>
                <th>Teléfono</th>
                <th>Edad</th>
            </tr>
            <%
                // Configuración de conexión a la base de datos
                String DB_URL = "jdbc:postgresql://localhost:5432/formulario";
                String DB_USER = "root";
                String DB_PASSWORD = "1234567";

                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;

                try {
                    // Conexión a la base de datos
                    Class.forName("org.postgresql.Driver");
                    conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

                    // Consulta SQL
                    String sql = "SELECT * FROM estudiantes";
                    stmt = conn.createStatement();
                    rs = stmt.executeQuery(sql);

                    // Generar filas de la tabla
                    while (rs.next()) {
            %>
            <tr>
                <td>
                    <input type="checkbox" name="id_seleccionado" value="<%= rs.getInt("id") %>">
                </td>
                <td><%= rs.getInt("id") %></td>
                <td>
                    <a href="editar.jsp?id=<%= rs.getInt("id") %>"><%= rs.getString("nombre") %></a>
                </td>
                <td><%= rs.getString("apellido_paterno") %></td>
                <td><%= rs.getString("apellido_materno") %></td>
                <td><%= rs.getString("correo") %></td>
                <td><%= rs.getString("telefono") %></td>
                <td><%= rs.getInt("edad") %></td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<p>Error al consultar los datos: " + e.getMessage() + "</p>");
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
        </table>
    </form>
    <div class="add-user-container">
        <a href="formulario.jsp">
            <button>Añadir Usuario</button>
        </a>
    </div>
</body>
</html>

