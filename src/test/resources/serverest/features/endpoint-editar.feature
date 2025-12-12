Feature: Implementacion scenarios de prueba Editar

  Background:
    * def generarData = call read('classpath:serverest/utils/generar-data-usuarios.js')
    * def nuevoNombre = generarData.obtenerNombre()
    * def body = { nome: '#(nombre)', email: '#(email)', password: '#(contrasenia)', administrador: 'true' }
    * print body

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
    | qhQvrpOS0KUuebxk |