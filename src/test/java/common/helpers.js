function generateUniqueName(prefix) {
  var timestamp = karate.env.now();
  var random = Math.random().toString(36).substring(7);
  return (prefix || 'pet') + '-' + timestamp + '-' + random;
}

function validatePetStructure(pet) {
  if (!pet || typeof pet !== 'object') {
    return false;
  }
  return pet.hasOwnProperty('id') && 
         pet.hasOwnProperty('name') && 
         pet.hasOwnProperty('photoUrls') && 
         pet.hasOwnProperty('status') && 
         pet.hasOwnProperty('category') && 
         pet.hasOwnProperty('tags');
}

module.exports = {
  generateUniqueName: generateUniqueName,
  validatePetStructure: validatePetStructure
};
