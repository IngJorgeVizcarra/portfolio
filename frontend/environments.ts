// src/environments/environment.prod.ts
export const environment = {
  production: true,
  apiUrl: '/api'   // Nginx lo redirige a Spring Boot
};

// src/environments/environment.ts (desarrollo local)
export const environmentDev = {
  production: false,
  apiUrl: 'http://localhost:8080/api'
};
