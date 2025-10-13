# 🚀 Plan de Setup del Boilerplate - Sistema de Gestión de Ausencias

## 📋 Resumen del Plan

Este documento detalla los pasos necesarios para crear el boilerplate completo del proyecto Rails, incluyendo la instalación, configuración de gemas, generación de scaffolds y setup inicial.

**Tiempo estimado**: 2-3 horas
**Dificultad**: Intermedia
**Prerrequisitos**: Ruby 3.4.6, PostgreSQL, Redis

---

## 🛠️ Fase 1: Instalación y Configuración Inicial

### 1.1 Crear la aplicación Rails

```bash
# Navegar al directorio del proyecto
cd /Users/edgarv09/Documents/MiniProjectForUsAll

# Crear nueva aplicación Rails con configuraciones específicas
rails new leave_management_system \
  --database=postgresql \
  --css=tailwind \
  --skip-test \
  --skip-system-test \
  --api=false \
  --skip-bundle \
  --skip-git

# Mover archivos generados al directorio raíz
mv leave_management_system/* .
mv leave_management_system/.* . 2>/dev/null || true
rmdir leave_management_system
```

### 1.2 Configurar Gemfile

```ruby
# Gemfile - Agregar las gemas necesarias después de la línea 1

# Authentication & Authorization
gem 'devise'
gem 'pundit'
gem 'rolify'

# Background Jobs & Caching
gem 'sidekiq'
gem 'sidekiq-cron'
gem 'sidekiq-unique-jobs'
gem 'redis'

# Forms & UI
gem 'simple_form'
gem 'kaminari' # Para paginación

# API Documentation
gem 'rswag'
gem 'rswag-ui'

# Development & Testing
gem 'rspec-rails', group: [:development, :test]
gem 'factory_bot_rails', group: [:development, :test]
gem 'faker', group: [:development, :test]
gem 'capybara', group: [:development, :test]
gem 'shoulda-matchers', group: [:development, :test]
gem 'simplecov', group: :test

# Development Tools
gem 'pry-rails', group: [:development, :test]
gem 'better_errors', group: :development
gem 'brakeman', group: :development
gem 'rubocop', group: [:development, :test]
gem 'bullet', group: [:development, :test]

# Security
gem 'rack-attack'

# Date/Time utilities
gem 'business_time'
gem 'holidays'

# File uploads (si es necesario)
gem 'image_processing'
```

### 1.3 Instalar dependencias

```bash
# Instalar gemas
bundle install

# Configurar base de datos
rails db:create
rails db:migrate
```

---

## 🏗️ Fase 2: Configuración de Servicios

### 2.1 Configurar Devise

```bash
# Generar configuración de Devise
rails generate devise:install

# Generar modelo User con Devise
rails generate devise User name:string role:string department_id:integer manager_id:integer hired_on:date active:boolean time_zone:string

# Generar migración para índices
rails generate migration AddIndexesToUsers
```

### 2.2 Configurar Pundit

```bash
# Generar configuración de Pundit
rails generate pundit:install
```

### 2.3 Configurar Rolify

```bash
# Generar configuración de Rolify
rails generate rolify Role User
```

### 2.4 Configurar RSpec

```bash
# Generar configuración de RSpec
rails generate rspec:install
```

### 2.5 Configurar Simple Form

```bash
# Generar configuración de Simple Form
rails generate simple_form:install
rails g simple_form:tailwind:install
```

---

## 📊 Fase 3: Generación de Modelos y Scaffolds

### 3.1 Modelos Base

```bash
# Department
rails generate scaffold Department name:string code:string

# TimeOffType
rails generate scaffold TimeOffType key:string:uniq name:string paid:boolean requires_approval:boolean

# TimeOffPolicy
rails generate scaffold TimeOffPolicy time_off_type:references department:references yearly_allowance_days:decimal accrual_period:string accrual_rate_per_period:decimal allow_negative_balance:boolean effective_from:date effective_to:date

# LeaveBalance
rails generate scaffold LeaveBalance user:references time_off_type:references period_start:date period_end:date opening_balance:decimal accrued:decimal used:decimal remaining:decimal

# Holiday
rails generate scaffold Holiday date:date name:string country_code:string region:string
```

### 3.2 Modelos Principales

```bash
# TimeOffRequest (modelo principal)
rails generate scaffold TimeOffRequest \
  user:references \
  time_off_type:references \
  status:string \
  start_date:date \
  end_date:date \
  days:decimal \
  reason:text \
  manager:references \
  approved_at:datetime \
  denied_at:datetime \
  decision_comment:text \
  policy_snapshot:jsonb

# Approval (auditoría de decisiones)
rails generate scaffold Approval \
  time_off_request:references \
  actor:references \
  action:string \
  comment:text

# Notification (sistema de notificaciones)
rails generate scaffold Notification \
  user:references \
  time_off_request:references \
  webhook_endpoint:references \
  channel:string \
  event_type:string \
  payload:jsonb \
  status:string \
  attempts:integer \
  last_error:text

# WebhookEndpoint
rails generate scaffold WebhookEndpoint \
  name:string \
  url:string \
  secret:string \
  active:boolean

# AuditLog (log inmutable)
rails generate scaffold AuditLog \
  actor:references \
  entity_type:string \
  entity_id:bigint \
  action:string \
  metadata:jsonb
```

### 3.3 Migraciones Adicionales

```bash
# Agregar campos faltantes a User
rails generate migration AddFieldsToUsers \
  role:enum \
  department_id:references \
  manager_id:references \
  hired_on:date \
  active:boolean \
  time_zone:string

# Agregar índices y constraints
rails generate migration AddConstraintsAndIndexes
```

---

## ⚙️ Fase 4: Configuración de Sidekiq

### 4.1 Configurar Sidekiq

```bash
# Crear archivo de configuración
mkdir -p config/initializers
```

Crear `config/initializers/sidekiq.rb`:

```ruby
# config/initializers/sidekiq.rb
require 'sidekiq/web'

Sidekiq.configure_server do |config|
  config.redis = { url: ENV.fetch('REDIS_URL', 'redis://localhost:6379/1') }
end

Sidekiq.configure_client do |config|
  config.redis = { url: ENV.fetch('REDIS_URL', 'redis://localhost:6379/1') }
end
```

### 4.2 Configurar Rutas para Sidekiq Web UI

```ruby
# config/routes.rb - Agregar después de devise_for
require 'sidekiq/web'

Rails.application.routes.draw do
  # ... otras rutas ...

  # Sidekiq Web UI (solo para admin)
  authenticate :user, ->(u) { u.admin? } do
    mount Sidekiq::Web => '/sidekiq'
  end
end
```

---

## 🗄️ Fase 5: Configuración de Base de Datos

### 5.1 Crear archivo de seeds

```ruby
# db/seeds.rb
# Departamentos
sales = Department.create!(name: 'Sales', code: 'SALES')
engineering = Department.create!(name: 'Engineering', code: 'ENG')
hr = Department.create!(name: 'Human Resources', code: 'HR')

# Tipos de ausencia
vacation = TimeOffType.create!(
  key: 'vacation',
  name: 'Vacation',
  paid: true,
  requires_approval: true
)

sick = TimeOffType.create!(
  key: 'sick',
  name: 'Sick Leave',
  paid: true,
  requires_approval: true
)

unpaid = TimeOffType.create!(
  key: 'unpaid',
  name: 'Unpaid Leave',
  paid: false,
  requires_approval: true
)

# Usuario admin
admin = User.create!(
  name: 'Admin User',
  email: 'admin@acme.io',
  password: 'Secret123',
  password_confirmation: 'Secret123',
  role: 'admin',
  department: hr,
  active: true,
  time_zone: 'America/Bogota'
)

# Usuario manager
manager = User.create!(
  name: 'Manager User',
  email: 'manager@acme.io',
  password: 'Secret123',
  password_confirmation: 'Secret123',
  role: 'manager',
  department: sales,
  manager: admin,
  active: true,
  time_zone: 'America/Bogota'
)

# Usuario empleado
employee = User.create!(
  name: 'Employee User',
  email: 'employee@acme.io',
  password: 'Secret123',
  password_confirmation: 'Secret123',
  role: 'employee',
  department: sales,
  manager: manager,
  active: true,
  time_zone: 'America/Bogota'
)

# Políticas globales
TimeOffPolicy.create!(
  time_off_type: vacation,
  yearly_allowance_days: 15.0,
  accrual_period: 'monthly',
  accrual_rate_per_period: 1.25,
  allow_negative_balance: false
)

TimeOffPolicy.create!(
  time_off_type: sick,
  yearly_allowance_days: 5.0,
  accrual_period: 'yearly',
  accrual_rate_per_period: 5.0,
  allow_negative_balance: false
)

# Días festivos colombianos 2025
holidays_2025 = [
  { date: Date.new(2025, 1, 1), name: 'Año Nuevo' },
  { date: Date.new(2025, 1, 6), name: 'Reyes Magos' },
  { date: Date.new(2025, 3, 24), name: 'Día de San José' },
  { date: Date.new(2025, 4, 10), name: 'Jueves Santo' },
  { date: Date.new(2025, 4, 11), name: 'Viernes Santo' },
  { date: Date.new(2025, 5, 1), name: 'Día del Trabajo' },
  { date: Date.new(2025, 5, 12), name: 'Día de la Ascensión' },
  { date: Date.new(2025, 6, 2), name: 'Corpus Christi' },
  { date: Date.new(2025, 6, 23), name: 'Sagrado Corazón' },
  { date: Date.new(2025, 6, 30), name: 'San Pedro y San Pablo' },
  { date: Date.new(2025, 7, 20), name: 'Día de la Independencia' },
  { date: Date.new(2025, 8, 7), name: 'Batalla de Boyacá' },
  { date: Date.new(2025, 8, 18), name: 'Asunción de la Virgen' },
  { date: Date.new(2025, 10, 13), name: 'Día de la Raza' },
  { date: Date.new(2025, 11, 3), name: 'Día de Todos los Santos' },
  { date: Date.new(2025, 11, 17), name: 'Independencia de Cartagena' },
  { date: Date.new(2025, 12, 8), name: 'Día de la Inmaculada Concepción' },
  { date: Date.new(2025, 12, 25), name: 'Navidad' }
]

holidays_2025.each do |holiday|
  Holiday.create!(
    date: holiday[:date],
    name: holiday[:name],
    country_code: 'CO'
  )
end

puts "✅ Seeds creados exitosamente!"
puts "👤 Admin: admin@acme.io / Secret123"
puts "👨‍💼 Manager: manager@acme.io / Secret123"
puts "👨‍💻 Employee: employee@acme.io / Secret123"
```

### 5.2 Ejecutar seeds

```bash
rails db:seed
```

---

## 🧪 Fase 6: Configuración de Testing

### 6.1 Configurar FactoryBot

```ruby
# spec/rails_helper.rb - Agregar después de la línea 6
RSpec.configure do |config|
  # ... configuración existente ...

  # FactoryBot
  config.include FactoryBot::Syntax::Methods

  # Shoulda Matchers
  Shoulda::Matchers.configure do |config|
    config.integrate do |with|
      with.test_framework :rspec
      with.library :rails
    end
  end
end
```

### 6.2 Crear factories básicas

```bash
# Crear directorio de factories
mkdir -p spec/factories
```

---

## 🐳 Fase 7: Configuración de Docker (Opcional)

### 7.1 Crear Dockerfile

```dockerfile
# Dockerfile
FROM ruby:3.4.6-alpine

RUN apk add --no-cache \
    build-base \
    postgresql-dev \
    nodejs \
    npm \
    tzdata

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]
```

### 7.2 Crear docker-compose.yml

```yaml
# docker-compose.yml
version: '3.8'

services:
  web:
    build: .
    ports:
      - "3000:3000"
    environment:
      - DATABASE_URL=postgres://postgres:password@db:5432/leave_management_development
      - REDIS_URL=redis://redis:6379/1
    depends_on:
      - db
      - redis
    volumes:
      - .:/app

  db:
    image: postgres:15-alpine
    environment:
      - POSTGRES_DB=leave_management_development
      - POSTGRES_PASSWORD=password
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"

  redis:
    image: redis:7-alpine
    ports:
      - "6379:6379"

volumes:
  postgres_data:
```

---

## 🚀 Fase 8: Comandos de Ejecución

### 8.1 Script de setup completo

```bash
# setup.sh
#!/bin/bash

echo "🚀 Iniciando setup del proyecto..."

# 1. Instalar dependencias
echo "📦 Instalando gemas..."
bundle install

# 2. Crear base de datos
echo "🗄️ Creando base de datos..."
rails db:create
rails db:migrate

# 3. Ejecutar seeds
echo "🌱 Ejecutando seeds..."
rails db:seed

# 4. Compilar assets
echo "🎨 Compilando assets..."
rails assets:precompile

echo "✅ Setup completado!"
echo ""
echo "Para iniciar el servidor:"
echo "  rails server"
echo ""
echo "Para iniciar Sidekiq:"
echo "  bundle exec sidekiq"
echo ""
echo "Credenciales de prueba:"
echo "  Admin: admin@acme.io / Secret123"
echo "  Manager: manager@acme.io / Secret123"
echo "  Employee: employee@acme.io / Secret123"
```

### 8.2 Hacer ejecutable el script

```bash
chmod +x setup.sh
```

---

## 📝 Checklist de Verificación

- [ ] ✅ Aplicación Rails creada con configuraciones correctas
- [ ] ✅ Gemfile configurado con todas las dependencias necesarias
- [ ] ✅ Devise instalado y configurado
- [ ] ✅ Pundit instalado y configurado
- [ ] ✅ Rolify instalado y configurado
- [ ] ✅ RSpec instalado y configurado
- [ ] ✅ Sidekiq configurado
- [ ] ✅ Todos los modelos generados con scaffolds
- [ ] ✅ Migraciones ejecutadas
- [ ] ✅ Seeds ejecutados exitosamente
- [ ] ✅ Factories básicas creadas
- [ ] ✅ Docker configurado (opcional)
- [ ] ✅ Script de setup funcionando

---

## 🔄 Próximos Pasos

Una vez completado el boilerplate:

1. **Configurar modelos**: Agregar validaciones y relaciones
2. **Implementar autenticación**: Configurar Devise completamente
3. **Crear controladores**: Implementar lógica de negocio
4. **Desarrollar vistas**: Crear interfaz HTML con Turbo/Stimulus
5. **Implementar tests**: Crear specs para todos los modelos
6. **Configurar CI/CD**: GitHub Actions para testing y deployment

---

**Tiempo total estimado**: 2-3 horas
**Complejidad**: Intermedia
**Dependencias externas**: PostgreSQL, Redis
