# Guía de Deployment - CreatorOS

## 🚀 Opciones de Deployment

### 1. Vercel (Recomendado - Gratis para empezar)

Vercel es la opción más rápida y sencilla para desplegar CreatorOS, ofreciendo:
- **Deployment instantáneo** desde Git
- **CI/CD automático** con cada push
- **CDN global** integrado
- **Analytics** incluidos
- **Domonio personalizado** gratis

#### Pasos:

1. **Conectar repositorio**
   ```bash
   # En tu proyecto
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin https://github.com/yourusername/creatoros.git
   git push -u origin main
   ```

2. **Desplegar en Vercel**
   - Visita [vercel.com](https://vercel.com)
   - Importa tu repositorio de GitHub
   - Vercel detecta automáticamente que es un proyecto Next.js
   - Configura las variables de entorno
   - ¡Listo! Tu app estará desplegada en segundos

3. **Configurar variables de entorno en Vercel**
   ```env
   # Panel de Vercel → Settings → Environment Variables
   DATABASE_URL=
   NEXTAUTH_SECRET=
   STRIPE_SECRET_KEY=
   OPENAI_API_KEY=
   ```

### 2. Netlify

Alternativa gratuita con excelente soporte para proyectos React/Next.js.

#### Pasos:

1. **Build Settings**
   - Build Command: `npm run build`
   - Publish Directory: `.next`

2. **Environment Variables**
   - Configura las mismas variables que en Vercel

3. **Deploy**
   - Conecta tu repositorio de Git
   - Netlify se encarga del resto

### 3. Railway (Alternativa moderna)

Railway ofrece un deployment muy similar a Vercel con buen soporte para bases de datos.

#### Pasos:

1. **Crear proyecto en Railway**
2. **Conectar repositorio**
3. **Agregar servicios**:
   - PostgreSQL database
   - Redis (para caché)
4. **Deploy automático**

### 4. AWS (Opción empresarial)

Para aplicaciones de alta escala con requisitos específicos de infraestructura.

#### Opciones AWS:

**A. AWS Amplify**
```bash
# Instalar AWS Amplify CLI
npm install -g @aws-amplify/cli
amplify configure
amplify init
amplify add hosting
amplify publish
```

**B. ECS con Fargate**
```bash
# Usando Docker
docker build -t creatoros .
aws ecs create-cluster --cluster-name creatoros
# Configurar task definition y service
```

**C. EC2 tradicional**
```bash
# Setup manual en servidor EC2
ssh ec2-user@your-instance
sudo yum update -y
sudo yum install -y nodejs npm git
# Clonar y configurar aplicación
```

### 5. DigitalOcean App Platform

Buena alternativa con precios competitivos y buen rendimiento.

#### Pasos:

1. **Crear App**
2. **Conectar GitHub**
3. **Configurar environment**
4. **Deploy**

### 6. Heroku (Legacy)

Aún funcional pero con limitaciones en el plan gratuito.

```bash
# Instalar Heroku CLI
heroku create creatoros-app
heroku config:set NODE_ENV=production
git push heroku main
```

## 🐳 Deployment con Docker

### Dockerfile

```dockerfile
# Multi-stage build
FROM node:18-alpine AS deps
RUN apk add --no-cache libc6-compat
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --only=production

FROM node:18-alpine AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN npm run build

FROM node:18-alpine AS runner
WORKDIR /app

ENV NODE_ENV production

RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nextjs

COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static
COPY --from=builder --chown=nextjs:nodejs /app/public ./public

USER nextjs

EXPOSE 3000

ENV PORT 3000

CMD ["node", "server.js"]
```

### Docker Compose

```yaml
version: '3.8'
services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - DATABASE_URL=postgresql://postgres:password@db:5432/creatoros
      - REDIS_URL=redis://redis:6379
    depends_on:
      - db
      - redis
  
  db:
    image: postgres:15
    environment:
      POSTGRES_DB: creatoros
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: password
    volumes:
      - postgres_data:/var/lib/postgresql/data
  
  redis:
    image: redis:7-alpine
    volumes:
      - redis_data:/data

volumes:
  postgres_data:
  redis_data:
```

### Comandos Docker

```bash
# Build
docker build -t creatoros .

# Run
docker run -p 3000:3000 creatoros

# Compose
docker-compose up -d

# Logs
docker-compose logs -f app
```

## ☸️ Kubernetes Deployment

### Deployment YAML

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: creatoros-app
spec:
  replicas: 3
  selector:
    matchLabels:
      app: creatoros
  template:
    metadata:
      labels:
        app: creatoros
    spec:
      containers:
      - name: creatoros
        image: your-registry/creatoros:latest
        ports:
        - containerPort: 3000
        env:
        - name: DATABASE_URL
          valueFrom:
            secretKeyRef:
              name: creatoros-secrets
              key: database-url
        - name: NEXTAUTH_SECRET
          valueFrom:
            secretKeyRef:
              name: creatoros-secrets
              key: nextauth-secret
```

### Service YAML

```yaml
apiVersion: v1
kind: Service
metadata:
  name: creatoros-service
spec:
  selector:
    app: creatoros
  ports:
  - protocol: TCP
    port: 80
    targetPort: 3000
  type: LoadBalancer
```

## 🔄 CI/CD Pipeline

### GitHub Actions

```yaml
name: Deploy to Production

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: '18'
      - run: npm ci
      - run: npm run test
      - run: npm run lint
      - run: npm run type-check

  build:
    needs: test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: '18'
      - run: npm ci
      - run: npm run build

  deploy:
    needs: build
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    steps:
      - uses: actions/checkout@v3
      - uses: amondnet/vercel-action@v25
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.VERCEL_ORG_ID }}
          vercel-project-id: ${{ secrets.VERCEL_PROJECT_ID }}
          vercel-args: '--prod'
```

### GitLab CI

```yaml
stages:
  - test
  - build
  - deploy

test:
  stage: test
  script:
    - npm ci
    - npm run test
    - npm run lint

build:
  stage: build
  script:
    - npm ci
    - npm run build
  artifacts:
    paths:
      - .next/

deploy:
  stage: deploy
  script:
    - npm run deploy
  only:
    - main
```

## 🗄️ Configuración de Base de Datos

### PostgreSQL en Producción

**Opción 1: Supabase (Recomendado)**
```bash
# Crear proyecto en supabase.com
# Obtener DATABASE_URL
# Configurar en variables de entorno
```

**Opción 2: Railway**
```bash
# Crear base de datos PostgreSQL
# Obtener connection string
# Configurar DATABASE_URL
```

**Opción 3: AWS RDS**
```bash
aws rds create-db-instance \
  --db-instance-identifier creatoros-db \
  --db-instance-class db.t3.micro \
  --engine postgres \
  --master-username admin \
  --master-user-password yourpassword \
  --allocated-storage 20
```

### Migraciones de Base de Datos

```bash
# Generar migración
npm run db:migrate

# Aplicar migraciones en producción
npm run db:deploy

# Generar cliente Prisma
npm run db:generate
```

## 🔐 Configuración de Seguridad

### SSL/TLS

**Vercel/Netlify**: SSL automático incluido

**Custom Server**:
```bash
# Obtener certificado SSL
sudo certbot certonly --standalone -d creatoros.com
```

### Rate Limiting

```typescript
// middleware.ts
import { rateLimit } from 'express-rate-limit'

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100 // limit each IP to 100 requests per windowMs
})
```

## 📊 Monitoring y Analytics

### Herramientas Recomendadas

1. **Vercel Analytics** (integrado)
2. **Datadog** para APM
3. **Sentry** para error tracking
4. **Stripe Dashboard** para pagos

### Métricas Clave

```typescript
// Monitorear métricas clave
const metrics = {
  uptime: 99.9,
  responseTime: '< 200ms',
  errorRate: '< 0.1%',
  throughput: '1000 req/s'
}
```

## 🔧 Troubleshooting

### Problemas Comunes

**1. Build falla en producción**
```bash
# Verificar dependencias
npm audit
npm update

# Limpiar caché
rm -rf .next node_modules
npm install
```

**2. Variables de entorno no cargan**
```bash
# Verificar sintaxis del .env
# No usar comillas en valores
NEXT_PUBLIC_API_KEY=your-key-here
```

**3. Error de conexión a base de datos**
```bash
# Verificar DATABASE_URL
# Permitir conexiones desde IP del servidor
# Verificar firewall rules
```

**4. Timeout en deployment**
```bash
# Aumentar timeout en vercel.json
{
  "functions": {
    "app/api/**/*.ts": {
      "maxDuration": 60
    }
  }
}
```

## 📞 Soporte Post-Deployment

### Monitoreo
- **Uptime Robot** para monitoreo de disponibilidad
- **Status Page** para comunicación con usuarios
- **PagerDuty** para alertas críticas

### Backup Strategy
```bash
# Backup de base de datos diario
pg_dump $DATABASE_URL > backup-$(date +%Y%m%d).sql

# Backup de archivos
aws s3 sync ./uploads s3://creatoros-backups/
```

### Escalado

**Horizontal**: Aumentar número de instancias
```bash
# Kubernetes
kubectl scale deployment creatoros-app --replicas=5
```

**Vertical**: Aumentar recursos de instancia
```bash
# AWS
aws ec2 modify-instance-attribute --instance-id i-1234567890 --instance-type m5.large
```

## 🎯 Checklist de Deployment

- [ ] Variables de entorno configuradas
- [ ] Base de datos migrada
- [ ] SSL/TLS configurado
- [ ] Dominio personalizado configurado
- [ ] Email configurado
- [ ] Stripe webhooks configurados
- [ ] Analytics configurado
- [ ] Error tracking configurado
- [ ] Backup strategy implementado
- [ ] Monitoring configurado
- [ ] Documentación actualizada
- [ ] Team training completado

## 📚 Recursos Adicionales

- [Vercel Documentation](https://vercel.com/docs)
- [Next.js Deployment](https://nextjs.org/docs/deployment)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [Stripe Webhooks Guide](https://stripe.com/docs/webhooks)

---

**¿Problemas con el deployment?** 
- 📧 Contacta a soporte@creatoros.com
- 💬 Únete a nuestro [Discord](https://discord.gg/creatoros)
- 🐛 Reporta issues en [GitHub](https://github.com/yourusername/creatoros/issues)