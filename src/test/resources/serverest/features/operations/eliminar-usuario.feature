@ignore
Feature: Eliminar usuario

  Scenario: Eliminar un usuario del sistema.
    Given url baseUrl + '/usuarios/' + id
    When method DELETE
    Then status 200
    And print response
    And match response.message == 'Registro excluído com sucesso'