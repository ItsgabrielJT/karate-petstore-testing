Feature: Ciclo de vida de mascotas en PetStore

  Background:
    * url apiUrl
    * def petData = read('valid-pet-data.json')
    * def uniqueName = 'pet-' + karate.env.now() + '-' + Math.random().toString(36).substring(7)

  @create @smoke @pet
  Scenario: Crear una mascota exitosamente
    Given url apiUrl + '/pet'
    And request petData.base with { name: #(uniqueName) }
    When method post
    Then status 200
    And json response
    And def petId = response.id
    And assert typeof petId == 'number'

  @read @smoke @pet
  Scenario: Obtener mascota por ID
    Given url apiUrl + '/pet/' + petId
    When method get
    Then status 200
    And json response
    And response.id == petId
    And response.status == 'available'

  @update @pet
  Scenario: Actualizar status de mascota a "sold"
    Given url apiUrl + '/pet'
    And request { id: #(petId), name: #(uniqueName), status: 'sold', photoUrls: #(petData.base.photoUrls), category: #(petData.base.category), tags: #(petData.base.tags) }
    When method put
    Then status 200
    And json response
    And response.status == 'sold'

  @search @cleanup @pet
  Scenario: Buscar mascotas por status
    Given url apiUrl + '/pet/findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
    And json response
    And response[*].status contains 'sold'
