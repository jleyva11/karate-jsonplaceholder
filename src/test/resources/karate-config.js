
function fn() {
  var config = {};
  config.baseUrl = 'https://jsonplaceholder.typicode.com';
  karate.configure('ssl', true);
  karate.configure('logPrettyRequest', true);
  karate.configure('logPrettyResponse', true);
  return config;
}
