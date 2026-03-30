var petTemplate = {
  "id": 0,
  "name": "Doggie",
  "photoUrls": [
    "https://example.com/photo1.jpg"
  ],
  "category": {
    "id": 1,
    "name": "Dogs"
  },
  "tags": [
    {
      "id": 1,
      "name": "pet"
    }
  ],
  "status": "available"
};

var validStatuses = ['available', 'pending', 'sold'];

function createPetWithName(name) {
  var pet = JSON.parse(JSON.stringify(petTemplate));
  pet.name = name;
  return pet;
}

function createPetWithStatus(status) {
  var pet = JSON.parse(JSON.stringify(petTemplate));
  pet.status = status;
  return pet;
}

module.exports = {
  petTemplate: petTemplate,
  validStatuses: validStatuses,
  createPetWithName: createPetWithName,
  createPetWithStatus: createPetWithStatus
};
