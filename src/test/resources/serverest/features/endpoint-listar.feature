Feature: Implementacion scenarios de prueba Listar

  Background:
    * def schema = call read('classpath:serverest/schemas/schema-usuarios.js')

  Scenario: Obtener lista de todos los usuarios.
    Given url baseUrl + '/usuarios'
    When method GET
    Then status 200
    And print response
    And match each response.usuarios == schema.schemaUsuario()