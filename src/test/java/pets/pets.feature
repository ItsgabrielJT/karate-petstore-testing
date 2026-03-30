Feature: Ciclo de vida de mascotas en PetStore

  Background:
    * url apiUrl
    * def petData = read('valid-pet-data.json')
    * def uniqueName = 'pet-' + Date.now() + '-' + Math.random().toString(36).substring(7)

  @create @smoke @pet
  Scenario: Crear una mascota exitosamente
    Given url apiUrl + '/pet'
    And request { name: #(uniqueName), photoUrls: #(petData.base.photoUrls), category: #(petData.base.category), tags: #(petData.base.tags), status: 'available' }
    When method post
    Then status 200
    * def petId = response.id
    And assert typeof petId == 'number'

  @read @smoke @pet
  Scenario: Obtener mascota por ID
    * def petId = 1
    Given url apiUrl + '/pet/' + petId
    When method get
    Then status 200

  @update @pet
  Scenario: Actualizar status de mascota a "sold"
    * def petId = 1
    Given url apiUrl + '/pet'
    And request { id: #(petId), name: #(uniqueName), status: 'sold', photoUrls: ['http://example.com/photo.jpg'], category: { id: 1, name: 'Dogs' }, tags: [{ id: 1, name: 'tag1' }] }
    When method put
    Then status 200

  @search @cleanup @pet
  Scenario: Buscar mascotas por status
    Given url apiUrl + '/pet/findByStatus'
    And param status = 'available'
    When method get
    Then status 200
