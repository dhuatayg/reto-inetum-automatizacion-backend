Feature: Implementacion scenarios de prueba Crear

  Background:
    * def generarData = call read('classpath:serverest/utils/generar-data-usuarios.js')
    * def nombre = generarData.obtenerNombre()
    * def email = generarData.obtenerEmail()
    * def contrasenia = generarData.obtenerContrasenia()

  Scenario: Registrar un nuevo usuario con datos válidos.
    Given url baseUrl + '/usuarios'
    * def body = { nome: '#(nombre)', email: '#(email)', password: '#(contrasenia)', administrador: 'true' }
    And request body
    When method POST
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    And print response._id
    * call read('classpath:serverest/features/operations/eliminar-usuario.feature') {id: '#(response._id)'}

  Scenario: Verificar que no se pueda crear un usuario con un correo ya existente.
    # Creacion de usuario temporal
    * def usuario_temporal = call read('classpath:serverest/features/operations/crear-usuario.feature')
    # Creacion de usuario
    Given url baseUrl + '/usuarios'
    * def body =
      """
      {
        "nome": "#(nombre)",
        "email": "#(usuario_temporal.email)",
        "password": "#(contrasenia)",
        "administrador": "true"
      }
      """
    And request body
    When method POST
    Then status 400
    And match response.message == 'Este email já está sendo usado'
    # Eliminacion de usuario temporal
    * call read('classpath:serverest/features/operations/eliminar-usuario.feature') {id: '#(usuario_temporal.id)'}