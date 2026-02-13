
Feature: Actualizar un post

  Background:
    * url baseUrl

  Scenario Outline: Actualizar post existente
    * def payload = { id: <id>, userId: 1, title: 'Editado', body: 'Actualizado' }
    Given path 'posts', <id>
    And request payload
    When method PUT
    Then status 200
    And match response.title == 'Editado'

    Examples:
      | id |
      | 1  |
      | 2  |
