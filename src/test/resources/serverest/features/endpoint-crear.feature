Feature: Implementacion scenarios de prueba Crear

  Background:
    * def generarData = call read('classpath:serverest/utils/generar-data-usuarios.js')
    * def nombre = generarData.obtenerNombre()
    * def email = generarData.obtenerEmail()
    * def contrasenia = generarData.obtenerContrasenia()
    * def body = { nome: '#(nombre)', email: '#(email)', password: '#(contrasenia)', administrador: 'true' }
    * print body

  Scenario: Registrar un nuevo usuario con datos válidos.
    Given url baseUrl + '/usuarios'
    And request body
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And print response._id