
Feature: Obtener posts

  Background:
    * url baseUrl
    * def schema = read('classpath:schemas/post_schema.json')

  Scenario: Listar todos los posts
    Given path 'posts'
    When method GET
    Then status 200
    And match each response == schema
