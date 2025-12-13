Feature: Implementacion scenarios de prueba Buscar

  Background:
    * def schema = call read('classpath:serverest/schemas/schema-usuarios.js')

  Scenario Outline: Buscar un usuario específico por su ID.
    Given url baseUrl + '/usuarios/' + '<id_busqueda>'
    When method GET
    Then status 200
    And print response
    And match response == schema.schemaUsuario()

    Examples:
      | id_busqueda      |
      | 0uxuPY0cbmQhpEz1 |

  Scenario Outline: Verificar que se muestre el mensaje usuario no encontrado al buscar un ID inexistente.
    Given url baseUrl + '/usuarios/' + '<id_busqueda>'
    When method GET
    Then status 400
    And print response
    And match response.message == 'Usuário não encontrado'

    Examples:
      | id_busqueda      |
      | 1hQvrpOS0KUuebxk |