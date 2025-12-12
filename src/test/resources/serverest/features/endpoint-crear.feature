Feature: Implementacion scenarios de prueba Crear

  Background:
    * def generarData = call read('classpath:serverest/utils/generar-data-usuarios.js')
    * def nombre = generarData.obtenerNombre()
    * def email = generarData.obtenerEmail()

  Scenario: Registrar un nuevo usuario con datos válidos.
    Given url baseUrl + '/usuarios'
    * def contrasenia = generarData.obtenerContrasenia()
    * def body = { nome: '#(nombre)', email: '#(email)', password: '#(contrasenia)', administrador: 'true' }
    And request body
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And print response._id

  Scenario: Verificar que no se pueda crear un usuario con un correo ya existente.
    Given url baseUrl + '/usuarios'
    * def email = 'usuariotemporal5747@inetum.com'
    * def body = { nome: '#(nombre)', email: '#(email)', password: '#(contrasenia)', administrador: 'true' }
    And request body
    When method POST
    Then status 400
    And match response.message == 'Este email já está sendo usado'