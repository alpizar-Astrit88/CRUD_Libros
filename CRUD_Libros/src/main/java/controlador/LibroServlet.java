/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlador;

import ado.LibroADO;
import modelo.Libro;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/libros")
public class LibroServlet extends HttpServlet {

    private LibroADO ado = new LibroADO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "listar";
        }

        try {
            switch (action) {
                case "eliminar":
                    int idDel = Integer.parseInt(request.getParameter("id"));
                    ado.eliminar(idDel);
                    request.setAttribute("mensaje", "Libro eliminado correctamente.");
                    listarLibros(request, response);
                    break;
                case "editar":
                    int idEdit = Integer.parseInt(request.getParameter("id"));
                    Libro libroEdit = ado.buscarPorId(idEdit);
                    request.setAttribute("libro", libroEdit);
                    request.getRequestDispatcher("formulario.jsp").forward(request, response);
                    break;
                case "nuevo":
                    request.getRequestDispatcher("formulario.jsp").forward(request, response);
                    break;
                default:
                    listarLibros(request, response);
                    break;
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Error: " + e.getMessage());
            listarLibros(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String titulo = request.getParameter("titulo");
        String autor = request.getParameter("autor");
        String descripcion = request.getParameter("descripcion");
        String imagenUrl = request.getParameter("imagenUrl");

        if (titulo == null || titulo.trim().isEmpty() || autor.trim().isEmpty()
                || descripcion.trim().isEmpty() || imagenUrl.trim().isEmpty()) {
            request.setAttribute("error", "Todos los campos son obligatorios.");
            request.getRequestDispatcher("formulario.jsp").forward(request, response);
            return;
        }

        Libro libro = new Libro();
        libro.setTitulo(titulo.trim());
        libro.setAutor(autor.trim());
        libro.setDescripcion(descripcion.trim());
        libro.setImagenUrl(imagenUrl.trim());

        try {
            if ("actualizar".equals(action)) {
                libro.setId(Integer.parseInt(request.getParameter("id")));
                ado.actualizar(libro);
                request.setAttribute("mensaje", "Libro actualizado correctamente!");
            } else {
                ado.insertar(libro);
                request.setAttribute("mensaje", "Libro creado correctamente!");
            }
            listarLibros(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Error al guardar: " + e.getMessage());
            request.setAttribute("libro", libro);
            request.getRequestDispatcher("formulario.jsp").forward(request, response);
        }
    }

    private void listarLibros(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Libro> lista = ado.listar();
            request.setAttribute("libros", lista);
            request.getRequestDispatcher("lista.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error al listar", e);
        }
    }
}
