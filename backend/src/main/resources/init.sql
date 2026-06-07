-- ================================================================
-- Portfolio DB Schema
-- ================================================================

-- Sobre mí
CREATE TABLE IF NOT EXISTS about (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    title       VARCHAR(150) NOT NULL,
    bio         TEXT,
    email       VARCHAR(100),
    phone       VARCHAR(20),
    location    VARCHAR(100),
    github_url  VARCHAR(255),
    linkedin_url VARCHAR(255),
    cv_url      VARCHAR(255),
    avatar_url  VARCHAR(255),
    updated_at  TIMESTAMP DEFAULT NOW()
);

-- Habilidades / Skills
CREATE TABLE IF NOT EXISTS skills (
    id         SERIAL PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    category   VARCHAR(50)  NOT NULL,  -- e.g. Frontend, Backend, DevOps, DB
    level      SMALLINT     DEFAULT 80, -- porcentaje 0-100
    icon_name  VARCHAR(50),
    sort_order SMALLINT     DEFAULT 0
);

-- Experiencia laboral
CREATE TABLE IF NOT EXISTS experience (
    id          SERIAL PRIMARY KEY,
    company     VARCHAR(150) NOT NULL,
    position    VARCHAR(150) NOT NULL,
    description TEXT,
    start_date  DATE         NOT NULL,
    end_date    DATE,                   -- NULL = actual
    location    VARCHAR(100),
    company_url VARCHAR(255),
    logo_url    VARCHAR(255),
    sort_order  SMALLINT     DEFAULT 0
);

-- Proyectos
CREATE TABLE IF NOT EXISTS projects (
    id           SERIAL PRIMARY KEY,
    title        VARCHAR(150) NOT NULL,
    description  TEXT,
    tech_stack   TEXT[],                -- array de tecnologías
    repo_url     VARCHAR(255),
    demo_url     VARCHAR(255),
    image_url    VARCHAR(255),
    featured     BOOLEAN      DEFAULT FALSE,
    sort_order   SMALLINT     DEFAULT 0
);

-- Certificaciones y cursos
CREATE TABLE IF NOT EXISTS certifications (
    id           SERIAL PRIMARY KEY,
    title        VARCHAR(200) NOT NULL,
    issuer       VARCHAR(150) NOT NULL,
    issue_date   DATE,
    expiry_date  DATE,
    credential_id VARCHAR(100),
    cert_url     VARCHAR(255),
    badge_url    VARCHAR(255),
    category     VARCHAR(50)            -- e.g. Cloud, Agile, Dev
);

-- Contacto / mensajes recibidos
CREATE TABLE IF NOT EXISTS contact_messages (
    id         SERIAL PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL,
    subject    VARCHAR(200),
    message    TEXT         NOT NULL,
    created_at TIMESTAMP    DEFAULT NOW(),
    read       BOOLEAN      DEFAULT FALSE
);

-- ================================================================
-- Datos de ejemplo
-- ================================================================

INSERT INTO about (name, title, bio, email, github_url, linkedin_url)
VALUES (
    'Tu Nombre',
    'Full Stack Developer',
    'Desarrollador Full Stack apasionado por crear soluciones escalables con Java, Angular y tecnologías cloud.',
    'tu@email.com',
    'https://github.com/tuusuario',
    'https://linkedin.com/in/tuusuario'
) ON CONFLICT DO NOTHING;

INSERT INTO skills (name, category, level, sort_order) VALUES
    ('Angular',      'Frontend', 90, 1),
    ('TypeScript',   'Frontend', 88, 2),
    ('Spring Boot',  'Backend',  92, 3),
    ('Java',         'Backend',  90, 4),
    ('PostgreSQL',   'Database', 85, 5),
    ('Docker',       'DevOps',   80, 6),
    ('Git',          'DevOps',   88, 7)
ON CONFLICT DO NOTHING;
