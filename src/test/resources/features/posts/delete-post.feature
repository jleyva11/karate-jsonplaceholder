
Feature: Eliminar un post

  Background:
    * url baseUrl

  Scenario Outline: Eliminar post por ID
    Given path 'posts', <id>
    When method DELETE
    Then status 200

    Examples:
      | id |
      | 1  |
      | 2  |
