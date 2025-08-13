import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/actualizar")
public class actualizar extends HttpServlet {
    private static final String DB_URL = "jdbc:postgresql://localhost:5432/formulario";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "1234567";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Leer parámetros del formulario
        // Capturar parámetros del formulario
        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String apellidoPaterno = request.getParameter("apellido_paterno");
        String apellidoMaterno = request.getParameter("apellido_materno");
        String numeroControl = request.getParameter("numero_control");
        String carrera = request.getParameter("carrera");
        String correo = request.getParameter("correo");
        String telefono = request.getParameter("telefono");
        String genero = request.getParameter("genero");
        int edad = Integer.parseInt(request.getParameter("edad"));
        String codigoPostal = request.getParameter("codigo_Postal");
        String direccion = request.getParameter("direccion");
        String estado = request.getParameter("estado");
        String ciudad = request.getParameter("ciudad");
        String semestre = request.getParameter("semestre");
        int promedio = Integer.parseInt(request.getParameter("promedio"));
        String becas = request.getParameter("becas");
        String materias = request.getParameter("materias");
        String profesorRecomendado = request.getParameter("profesor_recomendado");
        String profesorNoRecomendado = request.getParameter("profesor_no_recomendado");
        String extracurriculares = request.getParameter("extracurriculares");
        String tallerActual = request.getParameter("taller_actualmente");

        // Actualizar la base de datos
        String sql = "UPDATE estudiantes SET " +
                    "nombre = ?, " +
                    "apellido_paterno = ?, " +
                    "apellido_materno = ?, " +
                    "numero_control = ?, " +
                    "carrera = ?, " +
                    "correo = ?, " +
                    "telefono = ?, " +
                    "genero = ?, " +
                    "edad = ?, " +
                    "codigo_postal = ?, " +
                    "direccion = ?, " +
                    "estado = ?, " +
                    "ciudad = ?, " +
                    "semestre = ?, " +
                    "promedio = ?, " +
                    "becas = ?, " +
                    "materias = ?, " +
                    "profesor_recomendado = ?, " +
                    "profesor_no_recomendado = ?, " +
                    "extracurriculares = ?, " +
                    "taller_actual = ? " +
                    "WHERE id = ?";
        
        try {
            Class.forName("org.postgresql.Driver");

            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                PreparedStatement stmt = conn.prepareStatement(sql)) {

                stmt.setString(1, nombre);
                stmt.setString(2, apellidoPaterno);
                stmt.setString(3, apellidoMaterno);
                stmt.setString(4, numeroControl);
                stmt.setString(5, carrera);
                stmt.setString(6, correo);
                stmt.setString(7, telefono);
                stmt.setString(8, genero);
                stmt.setInt(9, edad);
                stmt.setString(10, codigoPostal);
                stmt.setString(11, direccion);
                stmt.setString(12, estado);
                stmt.setString(13, ciudad);
                stmt.setString(14, semestre);
                stmt.setInt(15, promedio);
                stmt.setString(16, becas);
                stmt.setString(17, materias);
                stmt.setString(18, profesorRecomendado);
                stmt.setString(19, profesorNoRecomendado);
                stmt.setString(20, extracurriculares);
                stmt.setString(21, tallerActual);
                stmt.setInt(22, id);

                int rowsUpdated = stmt.executeUpdate();
                if (rowsUpdated > 0) {
                    response.getWriter().println("Datos actualizados exitosamente.");
                    response.sendRedirect("lista.jsp");

                } else {
                    response.getWriter().println("Error al actualizar los datos.");
                }
            }
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.getWriter().println("Driver JDBC no encontrado: " + e.getMessage());
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("Error de base de datos: " + e.getMessage());
        }

    }
}
