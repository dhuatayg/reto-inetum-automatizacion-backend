@ignore
Feature: Operacion crear usuario

  Background:
    * def generarData = call read('classpath:serverest/utils/generar-data-usuarios.js')
    * def nombre = generarData.obtenerNombre()
    * def email = generarData.obtenerEmail()
    * def contrasenia = generarData.obtenerContrasenia()
    * def administrador = 'false'

  Scenario: Crear un usuario temporal con datos válidos.
    Given url baseUrl + '/usuarios'
    * def body = { nome: '#(nombre)', email: '#(email)', password: '#(contrasenia)', administrador: '#(administrador)' }
    And request body
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'

    * def id = response._id