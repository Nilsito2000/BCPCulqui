Feature: Casos de pruebas Book

  @generarToken @happy
  Scenario: Generar token

    Given url 'https://restful-booker.herokuapp.com/auth'
    And header Content-Type = 'application/json'
    And request
  """
  {
    "username": "admin",
    "password": "password123"
  }
  """
    When method POST
    Then status 200
    And match response.token != null

  @obtenerBookId @happy
  Scenario: Obtener book por ID

    Given url 'https://restful-booker.herokuapp.com/booking/1'
    And header Accept = 'application/json'
    When method GET
    Then status 200
    And match response.firstname == "James"
    And match response.lastname == "Brown"

  @ActualizarBook @happy
  Scenario: Update booking por id

    Given url 'https://restful-booker.herokuapp.com/booking/1'
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'
    And header Cookie = 'token=abc123'
    And request
  """
  {
    "firstname": "James",
    "lastname": "Brown",
    "totalprice": 111,
    "depositpaid": true,
    "bookingdates": {
      "checkin": "2018-01-01",
      "checkout": "2019-01-01"
    },
    "additionalneeds": "Breakfast"
  }
  """
    And configure headers = { Authorization: 'Basic YWRtaW46cGFzc3dvcmQxMjM=' }
    When method PUT
    Then status 200
    And match response.firstname == "James"
    And match response.lastname == "Brown"

  @obtenerBookIdFail @unhappy
  Scenario: Obtener book por ID inexistente

    Given url 'https://restful-booker.herokuapp.com/booking/999999'
    And header Accept = 'application/json'
    When method GET
    Then status 404

  @ActualizarBookFail @unhappy
  Scenario: Actualizar Book por id sin Autenticacion
    Given url 'https://restful-booker.herokuapp.com/booking/1'
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'
    And request
  """
  {
    "firstname": "James",
    "lastname": "Brown",
    "totalprice": 111,
    "depositpaid": true,
    "bookingdates": {
      "checkin": "2018-01-01",
      "checkout": "2019-01-01"
    },
    "additionalneeds": "Breakfast"
  }
  """
    When method PUT
    Then status 403