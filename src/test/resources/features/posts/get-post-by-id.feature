
Feature: Obtener post por ID

  Background:
    * url baseUrl
    * def schema = read('classpath:schemas/post_schema.json')

  Scenario Outline: Post válido <id>
    Given path 'posts', <id>
    When method GET
    Then status 200
    And match response == schema

    Examples:
      | id |
      | 1  |
      | 2  |
