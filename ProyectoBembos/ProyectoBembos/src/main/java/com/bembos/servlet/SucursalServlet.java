
package com.bembos.servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.bembos.dao.SucursalDao;
import com.bembos.entidades.Sucursal;

@WebServlet(urlPatterns = {"/", "/sucursales/*"})
public class SucursalServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private SucursalDao sucursalDAO;

    @Override
    public void init() throws ServletException {
        sucursalDAO = new SucursalDao();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        listarSucursales(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombre = limpiar(request.getParameter("nombre"));
        String region = limpiar(request.getParameter("region"));
        String provincia = limpiar(request.getParameter("provincia"));
        String distrito = limpiar(request.getParameter("distrito"));
        String direccion = limpiar(request.getParameter("direccion"));
        String gerente = limpiar(request.getParameter("gerente"));
        String dniGerente = limpiar(request.getParameter("dniGerente"));
        String estadoParam = request.getParameter("estado");

        if (nombre.isEmpty() ||
            region.isEmpty() ||
            provincia.isEmpty() ||
            distrito.isEmpty() ||
            direccion.isEmpty() ||
            gerente.isEmpty() ||
            dniGerente.isEmpty() ||
            estadoParam == null ||
            estadoParam.isEmpty()) {

            request.setAttribute("error",
                    "Todos los campos son obligatorios.");

            listarSucursales(request, response);
            return;
        }

        if (!dniGerente.matches("\\d{8}")) {

            request.setAttribute("error",
                    "El DNI del gerente debe contener exactamente 8 dígitos.");

            listarSucursales(request, response);
            return;
        }

        if (!estadoParam.equals("true") &&
            !estadoParam.equals("false")) {

            request.setAttribute("error",
                    "Seleccione un estado de sucursal válido.");

            listarSucursales(request, response);
            return;
        }

        Sucursal sucursal = new Sucursal();

        sucursal.setNombre(nombre);
        sucursal.setRegion(region);
        sucursal.setProvincia(provincia);
        sucursal.setDistrito(distrito);
        sucursal.setDireccion(direccion);
        sucursal.setGerente(gerente);
        sucursal.setDniGerente(dniGerente);
        sucursal.setEstado(Boolean.parseBoolean(estadoParam));

        boolean resultado = sucursalDAO.registrar(sucursal);

        if (resultado) {

            response.sendRedirect(
                request.getContextPath()
                + "/sucursales?registro=ok"
            );

        } else {

            request.setAttribute("error",
                    "No se pudo registrar la sucursal. "
                    + "Verifique que el DNI no esté registrado "
                    + "y que exista conexión con la base de datos.");

            listarSucursales(request, response);
        }
    }

    private void listarSucursales(HttpServletRequest request,
                                  HttpServletResponse response)
            throws ServletException, IOException {

        List<Sucursal> sucursales = sucursalDAO.listar();

        request.setAttribute("sucursales", sucursales);

        request.getRequestDispatcher(
            "/WEB-INF/views/sucursales.jsp"
        ).forward(request, response);
    }

    private String limpiar(String valor) {
        return valor == null ? "" : valor.trim();
    }
}
