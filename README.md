## [AMPLIACION - Practica 1.6] Instalacion Automatica de WordPress con WP-CLI

### ¿Que es WordPress?

**WordPress** es el sistema de gestión de contenidos (CMS) más popular del mundo. Permite crear blogs, sitios web, tiendas online, etc., sin necesidad de escribir código.

**Ventajas:**
- Interfaz gráfica intuitiva
- Miles de plugins para extender funcionalidad
- Temas personalizables
- Responsive y mobile-friendly
- Optimizado para SEO
- Comunidad masiva

### ¿Que es WP-CLI?

**WP-CLI** es la interfaz de línea de comandos oficial de WordPress. Permite:
- Instalar y actualizar WordPress sin interfaz gráfica
- Gestionar plugins, temas y usuarios desde terminal
- Automatizar tareas de administración
- Realizar copias de seguridad
- Importar/exportar contenido

### Nuevo Script: deploy_wordpress_with_wpcli.sh

Este script instala WordPress completamente de forma automática usando WP-CLI.

#### Comando de ejecucion:

```bash
cd scripts
sudo bash deploy_wordpress_with_wpcli.sh
```

#### ¿Que hace este script paso a paso?

**1. Descargar e instalar WP-CLI**
- Descarga el ejecutable oficial de WP-CLI
- Lo hace ejecutable y lo coloca en la ruta global

**2. Limpiar directorio web**
- Elimina contenido anterior para tener un inicio limpio

**3. Descargar WordPress en español**
- `--locale=es_ES`: Descarga WordPress completamente en español

**4. Crear base de datos y usuario**
- Crea nueva base de datos para WordPress
- Crea usuario específico con permisos limitados

**5. Generar wp-config.php con WP-CLI**
- Genera automáticamente `wp-config.php` con las credenciales
- **Muy importante**: Genera las Security Keys aleatorias

**6. Instalar WordPress completamente**
- Crea la estructura de tablas en la BD
- Crea el usuario administrador
- Establece la URL del sitio (con HTTPS)

**7. Configurar enlaces permanentes**
- Cambia URLs de `ejemplo.com/?p=123` a `ejemplo.com/titulo-del-articulo`

**8. Asignar permisos correctos**
- Apache puede leer/escribir los archivos

---

## [AMPLIACION - Practica 1.7] Multiples Opciones de Instalacion de WordPress

### Comparativa de Metodos de Instalacion

| Aspecto | WP-CLI | Raiz | Subdirectorio |
|--------|--------|------|---------------
| **Script** | deploy_wordpress_with_wpcli.sh | deploy_wordpress_root_directory.sh | deploy_wordpress_own_directory.sh |
| **Ubicacion** | /var/www/html | /var/www/html | /var/www/html/wordpress |
| **URL principal** | https://dominio.com | https://dominio.com | https://dominio.com/wordpress |
| **Ideal para** | Produccion | Blog principal | Multisite, Blog secundario |

### Opcion 1: WordPress con WP-CLI (Recomendado - Practica 1.6)

**Cuando usar?**
- Producción
- Necesitas máximo automatización
- Quieres seguridad keys generadas automáticamente

**Ventajas:**
- Completamente automatizado
- Security keys generadas aleatoriamente
- Mantenimiento desde CLI
- Más rápido

**Instalacion:**
```bash
sudo bash scripts/deploy_wordpress_with_wpcli.sh
```

### Opcion 2: WordPress en Raiz (Root Directory)

**Cuando usar?**
- WordPress es el único sitio en el servidor
- URLs simples: https://dominio.com
- Blog o sitio corporativo principal

**Ventajas:**
- URLs más simples
- Mejor para SEO
- Acceso directo a dominios

**Estructura:**
```
/var/www/html/
├── wp-admin/
├── wp-content/
├── wp-includes/
├── wp-config.php
├── index.php
├── .htaccess
```

**Instalacion:**
```bash
sudo bash scripts/deploy_wordpress_root_directory.sh
```

### Opcion 3: WordPress en Subdirectorio (Own Directory)

**Cuando usar?**
- Quieres tener WordPress + otros sitios
- Blog secundario del sitio principal

**Ventajas:**
- Puedes tener aplicaciones adicionales
- Mejor organización

**Estructura:**
```
/var/www/html/
├── index.php (apunta al subdirectorio)
├── .htaccess
└── wordpress/
    ├── wp-admin/
    ├── wp-content/
    ├── wp-includes/
    ├── wp-config.php
```

**Instalacion:**
```bash
sudo bash scripts/deploy_wordpress_own_directory.sh
```

---

## Variables de Entorno (.env)

### Variables de Base de Datos

| Variable | Descripción | Ejemplo |
|----------|-------------|---------|
| `DB_ROOT_PASS` | Contraseña root de MySQL | `SecurePass123!` |
| `DB_NAME` | Nombre de la base de datos | `mi_aplicacion` |
| `DB_USER` | Usuario para la aplicación | `app_user` |
| `DB_PASS` | Contraseña del usuario | `AppPass456!` |
| `REPO_URL` | URL del repositorio Git | `https://github.com/user/repo.git` |
| `DIR_TEMP` | Directorio temporal | `/tmp/app-temp` |

### Variables de Certificado SSL/TLS (Autofirmado)

| Variable | Descripción | Ejemplo |
|----------|-------------|----------|
| `OPENSSL_COUNTRY` | País (código ISO 2 letras) | `ES`, `US`, `MX` |
| `OPENSSL_PROVINCE` | Provincia/Región | `Madrid`, `California` |
| `OPENSSL_LOCALITY` | Ciudad | `Madrid`, `San Francisco` |
| `OPENSSL_ORGANIZATION` | Nombre empresa/organización | `Mi Empresa S.L.` |
| `OPENSSL_ORGUNIT` | Departamento/Unidad | `IT`, `DevOps` |
| `OPENSSL_COMMON_NAME` | **Dominio o IP del servidor** | `www.ejemplo.com`, `192.168.1.1` |
| `OPENSSL_EMAIL` | Email del administrador | `admin@ejemplo.com` |

### Variables de Let's Encrypt / Certbot [NUEVO]

| Variable | Descripción | Ejemplo |
|----------|-------------|----------|
| `LE_EMAIL` | Email para notificaciones de renovación | `admin@tu-dominio.com` |
| `LE_DOMAIN` | Dominio registrado y válido | `mi-sitio.com`, `www.ejemplo.es` |

### Variables de WordPress [NUEVO]

| Variable | Descripcion | Ejemplo |
|----------|-------------|----------|
| `WORDPRESS_DB_NAME` | Nombre base de datos WordPress | `wordpress_db` |
| `WORDPRESS_DB_USER` | Usuario base de datos | `wordpress_user` |
| `WORDPRESS_DB_PASSWORD` | Contraseña base de datos | `SecurePass123!` |
| `WORDPRESS_DB_HOST` | Host de la base de datos | `localhost` |
| `IP_CLIENTE_MYSQL` | IP del cliente MySQL | `localhost` |
| `CERTIFICATE_DOMAIN` | Dominio con certificado HTTPS | `tu-dominio.com` |
| `WP_SITE_TITLE` | Titulo del sitio WordPress | `Mi Sitio` |
| `WP_ADMIN_USER` | Usuario administrador | `admin` |
| `WP_ADMIN_PASS` | Contraseña del administrador | `AdminPass123!` |
| `WP_ADMIN_EMAIL` | Email del administrador | `admin@tu-dominio.com` |

---

## Referencias Útiles

### General
- [Documentación Apache](https://httpd.apache.org/docs/)
- [Documentación Apache - SSL/TLS](https://httpd.apache.org/docs/current/ssl/)
- [Documentación MySQL](https://dev.mysql.com/doc/)
- [Documentación PHP](https://www.php.net/docs.php)
- [Bash scripting guide](https://www.gnu.org/software/bash/manual/)

### SSL/TLS - Autofirmado
- [Documentación OpenSSL](https://www.openssl.org/docs/)
- [Mozilla SSL Configuration Generator](https://ssl-config.mozilla.org/)

### Let's Encrypt & Certbot
- [Let's Encrypt - Certificados gratuitos para producción](https://letsencrypt.org/)
- [Certbot - Cliente oficial de Let's Encrypt](https://certbot.eff.org/)
- [Certbot con Apache](https://certbot.eff.org/instructions?ws=apache&os=ubuntufocal)
- [Let's Encrypt - Cómo funciona](https://letsencrypt.org/how-it-works/)
- [Troubleshooting Certbot](https://certbot.eff.org/faq/)

### WordPress [NUEVO]
- [Sitio oficial de WordPress](https://wordpress.org/)
- [Documentación WordPress](https://wordpress.org/documentation/)
- [WP-CLI - Interfaz de línea de comandos](https://wp-cli.org/)
- [WP-CLI Handbook](https://developer.wordpress.org/cli/commands/)
- [WordPress en español](https://es.wordpress.org/)
- [Seguridad en WordPress](https://wordpress.org/support/article/hardening-wordpress/)
- [Optimización de WordPress](https://wordpress.org/support/article/optimization/)

### Herramientas de Validación
- [SSL Labs - Prueba tu certificado](https://www.ssllabs.com/ssltest/)
- [Qualys SSL Certificate Checker](https://www.ssllabs.com/ssltest/analyze.html)
- [Let's Encrypt Dashboard](https://letsencrypt.org/issuance/)
