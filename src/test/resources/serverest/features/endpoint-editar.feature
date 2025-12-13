Feature: Implementacion scenarios de prueba Editar

  Background:
    * def generarData = call read('classpath:serverest/utils/generar-data-usuarios.js')
    * def nuevoNombre = generarData.obtenerNombre()

  Scenario Outline: Actualizar la información de un usuario existente.
    # Busqueda del usuario
    Given url baseUrl + '/usuarios/' + '<id_busqueda>'
    * method GET
    * status 200
    * def body = { nome: '#(nuevoNombre)', email: '#(response.email)', password: '#(response.password)', administrador: '#(response.administrador)'}
    * print body

    # Actualización del usuario
    And request body
    When method PUT
    Then status 200
    * print response
    And match response.message == 'Registro alterado com sucesso'

    Examples:
    | id_busqueda      |
    | SKU97vGtPW1AStg5 |