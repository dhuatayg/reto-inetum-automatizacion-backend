Feature: Implementacion scenarios de prueba Buscar

  Background:
    * def schema = call read('classpath:serverest/schemas/schema-usuarios.js')

  Scenario: Buscar un usuario específico por su ID.
    # Creacion de usuario temporal
    * def usuario_temporal = call read('classpath:serverest/features/operations/crear-usuario.feature')
    # Busqueda de usuario temporal
    Given url baseUrl + '/usuarios/' + usuario_temporal.id
    When method GET
    Then status 200
    And print response
    And match response == schema.schemaUsuario()
    # Eliminacion de usuario temporal
    * call read('classpath:serverest/features/operations/eliminar-usuario.feature') {id: '#(usuario_temporal.id)'}

  Scenario: Verificar que se muestre el mensaje usuario no encontrado al buscar un ID inexistente.
    * def generarData = call read('classpath:serverest/utils/generar-data-usuarios.js')
    * def id_generado = generarData.obtenerId()
    Given url baseUrl + '/usuarios/' + id_generado
    When method GET
    Then status 400
    And print response
    And match response.message == 'Usuário não encontrado'