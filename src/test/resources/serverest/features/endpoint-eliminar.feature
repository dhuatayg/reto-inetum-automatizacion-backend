Feature: Implementacion scenarios de prueba Eliminar

  Scenario Outline: Eliminar un usuario del sistema.
    Given url baseUrl + '/usuarios/' + '<id_busqueda>'
    When method DELETE
    Then status 200
    And print response
    And match response.message == 'Registro excluído com sucesso'

    Examples:
      | id_busqueda      |
      | 3BttQgGNjzkXduTT |


  Scenario Outline: Verificar que se muestre el mensaje ningun usuario excluido al buscar un ID inexistente.
    Given url baseUrl + '/usuarios/' + '<id_busqueda>'
    When method DELETE
    Then status 200
    And print response
    And match response.message == 'Nenhum registro excluído'

    Examples:
      | id_busqueda      |
      | 1hQvrpOS0KUuebxk |