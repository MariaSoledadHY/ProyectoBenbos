
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.bembos.entidades.Sucursal"%>
<%@ page import="java.time.LocalDate"%>
<%@ page import="java.time.format.DateTimeFormatter"%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Gestión de Sucursales - Bembos</title>

<!-- Bootstrap 5.3.3 -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script>
    function validarDNI(input) {

        let valor = input.value;
        let mensaje = document.getElementById("mensajeDNI");

        // Detectar caracteres que no sean números
        if (/[^0-9]/.test(valor)) {
            mensaje.textContent =
                "Solo se permiten números en el DNI.";
        } else {
            mensaje.textContent = "";
        }

        // Eliminar caracteres que no sean números
        input.value = valor.replace(/[^0-9]/g, '');

        // Validar longitud
        if (input.value.length > 0 &&
            input.value.length < 8) {

            mensaje.textContent =
                "El DNI debe contener exactamente 8 números.";
        }
    }
</script>
</head>

<body class="bg-light">

	<%
    List<Sucursal> sucursales =
        (List<Sucursal>) request.getAttribute("sucursales");

    String error = (String) request.getAttribute("error");
%>

	<div class="container-fluid mt-4 mb-5">

		<div class="row">

			<!-- FORMULARIO DE REGISTRO -->
			<div class="col-md-5">

				<div class="card shadow border-0">

					<div class="card-header bg-primary text-white">
						<h5 class="mb-0">Registrar Sucursal - Bembos</h5>
					</div>

					<div class="card-body">

						<% if (error != null) { %>
						<div class="alert alert-danger">
							<%= error %>
						</div>
						<% } %>

						<% if ("ok".equals(request.getParameter("registro"))) { %>
						<div class="alert alert-success">Sucursal registrada
							correctamente.</div>
						<% } %>

						<form action="<%=request.getContextPath()%>/sucursales"
							method="POST">

							<div class="mb-2">
								<label class="form-label"> Nombre de la sucursal </label> <input
									type="text" name="nombre" class="form-control" maxlength="100"
									required placeholder="Ingrese el nombre de la sucursal">
							</div>

							<div class="mb-2">
								<label class="form-label"> Región </label> <input type="text"
									name="region" class="form-control" maxlength="100" required
									placeholder="Ingrese la región">
							</div>

							<div class="mb-2">
								<label class="form-label"> Provincia </label> <input type="text"
									name="provincia" class="form-control" maxlength="100" required
									placeholder="Ingrese la provincia">
							</div>

							<div class="mb-2">
								<label class="form-label"> Distrito </label> <input type="text"
									name="distrito" class="form-control" maxlength="100" required
									placeholder="Ingrese el distrito">
							</div>

							<div class="mb-2">
								<label class="form-label"> Dirección de la sucursal </label>

								<textarea name="direccion" class="form-control" rows="2"
									maxlength="250" required
									placeholder="Ingrese la dirección completa"></textarea>
							</div>

							<div class="mb-2">
								<label class="form-label"> Fecha de registro </label> <input
									type="date" class="form-control"
									value="<%= LocalDate.now().format(
              							 DateTimeFormatter.ISO_LOCAL_DATE) %>"
									disabled>
							</div>

							<div class="mb-2">
								<label class="form-label"> Gerente asignado </label> <input
									type="text" name="gerente" class="form-control" maxlength="150"
									required placeholder="Nombres y apellidos del gerente">
							</div>

							<div class="mb-2">
								<label class="form-label"> DNI del gerente </label> <input
									type="text" id="dniGerente" name="dniGerente"
									class="form-control" minlength="8" maxlength="8"
									pattern="[0-9]{8}" inputmode="numeric" required
									placeholder="Ingrese 8 dígitos" oninput="validarDNI(this)">

								<div id="mensajeDNI" class="text-danger small mt-1"></div>
							</div>

							<div class="mb-3">
								<label class="form-label"> Estado de la sucursal </label> <select
									name="estado" class="form-select" required>

									<option value="">Seleccione el estado</option>

									<option value="true">Abierto</option>

									<option value="false">Cerrado</option>

								</select>
							</div>

							<div class="d-flex gap-1 flex-wrap">

								<button type="submit" class="btn btn-primary">
									Registrar</button>

								<button type="reset" class="btn btn-secondary">Limpiar
								</button>

								<a href="<%=request.getContextPath()%>/sucursales/listar"
									class="btn btn-warning"> Listar </a>

							</div>

						</form>

					</div>
				</div>
			</div>


			<div class="col-md-7">

				<div class="card shadow border-0">

					<div class="card-header bg-primary text-white">
						<h5 class="mb-0">Sucursales Registradas</h5>
					</div>

					<div class="card-body">

						<div class="table-responsive">

							<table
								class="table table-bordered table-striped table-hover table-sm align-middle">

								<thead class="table-primary">
									<tr>
										<th>ID</th>
										<th>Sucursal</th>
										<th>Región</th>
										<th>Provincia</th>
										<th>Distrito</th>
										<th>Dirección</th>
										<th>Fecha Registro</th>
										<th>Gerente</th>
										<th>DNI</th>
										<th>Estado</th>
									</tr>
								</thead>

								<tbody>

									<% if (sucursales != null && !sucursales.isEmpty()) { %>

									<% for (Sucursal s : sucursales) { %>

									<tr>
										<td><%= s.getIdSucursal() %></td>

										<td><%= s.getNombre() %></td>

										<td><%= s.getRegion() %></td>

										<td><%= s.getProvincia() %></td>

										<td><%= s.getDistrito() %></td>

										<td><%= s.getDireccion() %></td>

										<td><%= s.getFechaRegistro() != null
									        ? new java.text.SimpleDateFormat("dd/MM/yyyy")
									            .format(s.getFechaRegistro())
									        : "" %></td>

										<td><%= s.getGerente() %></td>

										<td><%= s.getDniGerente() %></td>

										<td>
											<% if (s.isEstado()) { %> <span class="badge bg-success">
												Abierto </span> <% } else { %> <span class="badge bg-danger">
												Cerrado </span> <% } %>
										</td>
									</tr>

									<% } %>

									<% } else { %>

									<tr>
										<td colspan="10" class="text-center">No existen
											sucursales registradas.</td>
									</tr>

									<% } %>

								</tbody>

							</table>

						</div>

					</div>
				</div>
			</div>

		</div>
	</div>

</body>
</html>
