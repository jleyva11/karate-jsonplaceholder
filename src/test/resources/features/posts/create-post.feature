
Feature: Crear post

  Background:
    * url baseUrl

  Scenario Outline: Crear un nuevo post
    * def payload = { userId: 1, title: '<title>', body: '<body>' }
    Given path 'posts'
    And request payload
    When method POST
    Then status 201
    And match response contains { title: '<title>', body: '<body>' }

    Examples:
      | title          | body              |
      | Nuevo Post     | Contenido prueba  |
