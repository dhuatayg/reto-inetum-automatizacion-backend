Feature: Implementacion scenarios de prueba Eliminar

  Scenario: Eliminar un usuario del sistema.
    # Creacion de usuario temporal
    * def usuario_temporal = call read('classpath:serverest/features/operations/crear-usuario.feature')
    # Eliminacion de usuario temporal
    Given url baseUrl + '/usuarios/' + usuario_temporal.id
    When method DELETE
    Then status 200
    And print response
    And match response.message == 'Registro excluído com sucesso'

  Scenario: Verificar que se muestre el mensaje ningun usuario excluido al buscar un ID inexistente.
    * def generarData = call read('classpath:serverest/utils/generar-data-usuarios.js')
    * def id_generado = generarData.obtenerId()
    Given url baseUrl + '/usuarios/' + id_generado
    When method DELETE
    Then status 200
    And print response
    And match response.message == 'Nenhum registro excluído'