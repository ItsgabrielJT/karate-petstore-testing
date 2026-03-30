function fn() {
  var env = karate.env; 
  if (!env) {
    env = 'dev';
  }
  var config = {
    env: env,
    apiUrl: 'https://petstore.swagger.io/v2'
  }
  return config;
}