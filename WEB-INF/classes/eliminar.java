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

@WebServlet("/eliminar")
public class eliminar extends HttpServlet {
    private static final String DB_URL = "jdbc:postgresql://localhost:5432/formulario";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "1234567";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Obtener los IDs seleccionados
        String[] ids = request.getParameterValues("id_seleccionado");

        // Verificar si se seleccionaron estudiantes
        if (ids == null || ids.length == 0) {
            response.sendRedirect("lista.jsp"); // No se seleccionó ningún estudiante
            return;
        }

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
            String sql = "DELETE FROM estudiantes WHERE id = ?";

            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                // Eliminar cada estudiante seleccionado
                for (String idStr : ids) {
                    int id = Integer.parseInt(idStr); // Convertir el ID a entero
                    stmt.setInt(1, id);
                    int rowsDeleted = stmt.executeUpdate();

                    if (rowsDeleted > 0) {
                        System.out.println("Estudiante con ID " + id + " eliminado exitosamente.");
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("Error de base de datos: " + e.getMessage());
        }

        // Redirigir a la lista actualizada
        response.sendRedirect("lista.jsp");
    }
}

