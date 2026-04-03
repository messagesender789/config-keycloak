# Keycloak Railway Deployment Guide

## Prerequisites
- Railway CLI installed: `npm install -g @railway/cli`
- Railway account

## Deployment Steps

### 1. Login to Railway
```bash
railway login
```

### 2. Initialize/Link Project
```bash
railway init
# OR link to existing project
railway link
```

### 3. Add PostgreSQL Service
In Railway dashboard or CLI:
```bash
railway add --database postgres
```
This automatically creates required environment variables.

### 4. Configure Environment Variables
Set these in Railway dashboard (Variables tab):
- `KEYCLOAK_ADMIN` - Admin username
- `KEYCLOAK_ADMIN_PASSWORD` - Secure admin password
- `WEBHOOK_URL` - Your backend webhook endpoint

### 5. Deploy
```bash
railway up
```

## Post-Deployment

### Access Keycloak Admin Console
- URL: `https://<your-railway-domain>/admin`
- Username: `KEYCLOAK_ADMIN` value
- Password: `KEYCLOAK_ADMIN_PASSWORD` value

### Realm Configuration
The `e-menu` realm is automatically imported on first startup.

### Webhook Configuration
Update `WEBHOOK_URL` environment variable to point to your backend service.

## Important Notes

1. **Database**: Railway PostgreSQL is used instead of local Postgres
2. **Providers**: All JAR files from `keycloak/providers/` and `keycloak-config/providers/` are included
3. **Production Mode**: Uses `start` command (not `start-dev`) with `--optimized` flag
4. **SSL**: Handled by Railway's edge proxy

## Troubleshooting

### Check Logs
```bash
railway logs
```

### Health Check
Visit: `https://<your-domain>/health/ready`

### Database Connection Issues
- Verify PostgreSQL service is provisioned
- Check `DATABASE_URL` is populated
