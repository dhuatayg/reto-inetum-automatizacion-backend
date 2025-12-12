#Feature: Implementacion scenarios de prueba Listar
#
#  Scenario: Obtener lista de todos los usuarios.
#    Given url baseUrl + '/usuarios'
#    When method GET
#    Then status 200
#    And match response.usuarios == schema.schemaUsuario()