Feature: Implementacion scenarios de prueba Editar

  Background:
    * def generarData = call read('classpath:serverest/utils/generar-data-usuarios.js')
    * def nuevoNombre = generarData.obtenerNombre()

  Scenario: Actualizar la información de un usuario existente.
    # Creacion de usuario temporal
    * def usuario_temporal = call read('classpath:serverest/features/operations/crear-usuario.feature')
    # Editar usuario temporal
    Given url baseUrl + '/usuarios/' + usuario_temporal.id
    * def body =
      """
      {
        "nome": "#(nuevoNombre)",
        "email": "#(usuario_temporal.email)",
        "password": "#(usuario_temporal.contrasenia)",
        "administrador": "#(usuario_temporal.administrador)"
      }
      """
    And request body
    When method PUT
    Then status 200
    * print response
    And match response.message == 'Registro alterado com sucesso'
    # Eliminar usuario temporal
    * call read('classpath:serverest/features/operations/eliminar-usuario.feature') {id: '#(usuario_temporal.id)'}