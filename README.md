# Portfolio Full Stack — Angular 21 + Spring Boot + PostgreSQL + Docker

## Stack tecnológico

| Capa       | Tecnología                    |
|------------|-------------------------------|
| Frontend   | Angular 21 + TypeScript       |
| Backend    | Spring Boot 3 + Java 21       |
| Base datos | PostgreSQL 16                 |
| Proxy      | Nginx (reverse proxy)         |
| Deploy     | Docker + Docker Compose       |

## Estructura del proyecto

```
portfolio/
├── docker-compose.yml          ← Orquestación de todos los servicios
├── .env.example                ← Variables de entorno (copiar a .env)
├── nginx/
│   └── nginx.conf              ← Configuración del reverse proxy
├── backend/
│   ├── Dockerfile              ← Build multi-stage (Maven → JRE Alpine)
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/portfolio/
│       │   ├── PortfolioApplication.java
│       │   ├── config/SecurityConfig.java
│       │   ├── controller/PortfolioController.java
│       │   ├── model/           ← Entidades JPA
│       │   └── repository/      ← Repositorios Spring Data
│       └── resources/
│           ├── application.yml
│           └── init.sql         ← Schema + datos iniciales
└── frontend/
    ├── Dockerfile              ← Build Angular → Nginx Alpine
    ├── environments.ts
    └── portfolio.service.ts    ← Servicio HTTP Angular
```

---

## Cómo levantar el proyecto

### 1. Prerequisitos

- Docker Desktop instalado: https://www.docker.com/products/docker-desktop/
- Git

### 2. Clonar y configurar

```bash
# Clonar el repositorio
git clone https://github.com/tuusuario/portfolio.git
cd portfolio

# Copiar variables de entorno y personalizar
cp .env.example .env
# Edita .env con tus contraseñas reales
```

### 3. Crear el proyecto Angular 21

```bash
cd frontend

# Instalar Angular CLI 21
npm install -g @angular/cli@21

# Crear proyecto (standalone, SSR opcional)
ng new portfolio-frontend --standalone --routing --style=scss
cd portfolio-frontend

# Copiar portfolio.service.ts a src/app/services/
# Copiar environments.ts a src/environments/
```

### 4. Levantar todo con Docker

```bash
# Desde la raíz del proyecto
cd ..

# Build y levantar todos los servicios
docker-compose up --build

# O en background
docker-compose up --build -d
```

### 5. Verificar que funciona

```
Portafolio:      http://localhost
API Health:      http://localhost/api/actuator/health
API Skills:      http://localhost/api/skills
API Experience:  http://localhost/api/experience
```

---

## Comandos útiles

```bash
# Ver logs en tiempo real
docker-compose logs -f

# Ver logs de un servicio específico
docker-compose logs -f backend

# Detener todo
docker-compose down

# Detener y borrar datos (reset completo)
docker-compose down -v

# Rebuilding solo el backend
docker-compose up --build backend

# Acceder a la base de datos
docker exec -it portfolio-db psql -U portfolio_user -d portfolio_db
```

---

## Secciones del portafolio

| Sección        | Endpoint API             | Descripción                    |
|----------------|--------------------------|--------------------------------|
| Sobre mí       | GET /api/about           | Nombre, bio, redes sociales    |
| Skills         | GET /api/skills          | Tecnologías con nivel %        |
| Experiencia    | GET /api/experience      | Historial laboral              |
| Proyectos      | GET /api/projects        | Portfolio de proyectos         |
| Certificaciones| GET /api/certifications  | Cursos y certificados          |
| Contacto       | POST /api/contact        | Formulario de contacto         |

---

## Cómo subir a producción (VPS / Cloud)

### Opción A — VPS con Docker (recomendado para empezar)

```bash
# En tu servidor
git clone tu-repo
cd portfolio
cp .env.example .env && nano .env  # Configura contraseñas fuertes

# Levantar
docker-compose up -d

# Para HTTPS con Let's Encrypt, agrega Certbot:
docker run -it --rm \
  -v ./nginx/certs:/etc/letsencrypt \
  certbot/certbot certonly --standalone \
  -d tudominio.com
```

### Opción B — Railway / Render (gratuito para empezar)

Cada servicio (frontend, backend, db) se puede desplegar individualmente en:
- Railway.app — soporta Docker nativo
- Render.com — soporta Docker + PostgreSQL managed

---

## Variables de entorno

| Variable          | Descripción                    | Default           |
|-------------------|--------------------------------|-------------------|
| DB_PASSWORD       | Password de PostgreSQL         | portfolio_pass    |
| ADMIN_EMAIL       | Email del panel admin          | admin@dominio.com |
| ADMIN_PASSWORD    | Password del panel admin       | admin123          |

> ⚠️ Nunca subas el archivo `.env` a Git. Ya está en `.gitignore`.

---

## Próximos pasos sugeridos

- [ ] Crear los componentes Angular (HeroComponent, SkillsComponent, etc.)
- [ ] Agregar HTTPS con Certbot + Let's Encrypt
- [ ] Crear panel admin para editar el portafolio sin tocar la BD
- [ ] Agregar carga de imágenes (proyectos, avatar)
- [ ] Configurar CI/CD con GitHub Actions
