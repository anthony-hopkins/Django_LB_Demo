# Django Load Balancer Demo

A modern, production-ready Django application designed specifically for testing load balancer configurations. Built with Django 5.2, HTMX, and Tailwind CSS, this application provides real-time server information and can be deployed across multiple instances to verify load balancer routing.

![Django](https://img.shields.io/badge/Django-5.2.5-092E20?style=for-the-badge&logo=django)
![HTMX](https://img.shields.io/badge/HTMX-1.9.10-FF6B6B?style=for-the-badge)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-38B2AC?style=for-the-badge&logo=tailwind-css&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.11+-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)

## ✨ Features

- **Modern Dark Theme**: Beautiful, tech startup aesthetic with Tailwind CSS
- **Real-time Updates**: HTMX-powered dynamic content updates without page reloads
- **Server Information**: Essential server details (Hostname, IP Address, Platform)
- **Client Information**: Client IP and User Agent display
- **Load Balancer Testing**: Perfect for verifying request distribution across servers
- **No Caching**: Completely disabled caching for accurate load balancer testing
- **CSRF Protection**: Proper Django security implementation
- **Production Ready**: Gunicorn configuration and Docker support
- **Health Checks**: Built-in health monitoring for container orchestration

## 🚀 Quick Start

### Prerequisites

- Python 3.11+
- Docker & Docker Compose (optional)
- Git

### Development Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/anthony-hopkins/Django_LB_Demo.git
   cd django_lb_demo
   ```

2. **Create virtual environment**
   ```bash
   python3 -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Run migrations**
   ```bash
   python manage.py migrate
   ```

5. **Start development server**
   ```bash
   python manage.py runserver
   ```

6. **Visit the application**
   Open [http://localhost:8000](http://localhost:8000) in your browser

## 🐳 Docker Deployment

### Single Container

```bash
# Build and run
docker build -t django-lb-demo .
docker run -p 8000:8000 django-lb-demo
```

### Multiple Instances (Local Load Balancer Testing)

```bash
# Start 3 instances on different ports
docker-compose up -d

# Access instances
# Instance 1: http://localhost:8000
# Instance 2: http://localhost:8001  
# Instance 3: http://localhost:8002
```

### Docker Compose Environment Variables

Create a `.env` file for production:

```bash
DJANGO_SECRET_KEY=your-super-secret-key-here
DJANGO_ALLOWED_HOSTS=yourdomain.com,www.yourdomain.com
GUNICORN_WORKERS=4
```

## 🏭 Production Deployment

### Option 1: Traditional Server

1. **Run the deployment script**
   ```bash
   ./deploy.sh
   ```

2. **Start with Gunicorn**
   ```bash
   source venv/bin/activate
   gunicorn --config gunicorn.conf.py django_lb_demo.wsgi:application
   ```

3. **Set up systemd service** (optional)
   ```bash
   sudo cp django-lb-demo.service /etc/systemd/system/
   sudo systemctl enable django-lb-demo
   sudo systemctl start django-lb-demo
   ```

### Option 2: Docker Production

```bash
# Production build
docker build -t django-lb-demo:prod .

# Run with production settings
docker run -d \
  -p 8000:8000 \
  -e DJANGO_SECRET_KEY=your-secret-key \
  -e DJANGO_ALLOWED_HOSTS=yourdomain.com \
  django-lb-demo:prod
```

### Option 3: Load Balancer Testing

Deploy multiple instances behind a load balancer:

```bash
# Start multiple containers
docker-compose -f docker-compose.yml up -d

# Configure your load balancer to route to:
# - localhost:8000
# - localhost:8001  
# - localhost:8002
```

## 🔧 Configuration

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `DJANGO_SETTINGS_MODULE` | Django settings module | `django_lb_demo.production` |
| `DJANGO_SECRET_KEY` | Django secret key | Auto-generated |
| `DJANGO_ALLOWED_HOSTS` | Allowed hostnames | `localhost,127.0.0.1` |
| `GUNICORN_BIND` | Gunicorn bind address | `0.0.0.0:8000` |
| `GUNICORN_WORKERS` | Number of worker processes | Auto-calculated |

### Gunicorn Configuration

The application includes a production-ready Gunicorn configuration:

- **Auto-scaling workers**: `(2 × CPU cores) + 1`
- **Request limits**: 1000 requests per worker
- **Timeout handling**: 30-second request timeout
- **Health monitoring**: Built-in health checks

### Security Features

- CSRF protection enabled
- XSS protection headers
- Content type sniffing prevention
- HSTS headers (configurable)
- Secure cookie settings (HTTPS ready)

## 📊 Load Balancer Testing

This application is specifically designed for load balancer testing:

### What to Test

1. **Request Distribution**: Verify requests are distributed across instances
2. **Session Persistence**: Test if sessions stick to specific servers
3. **Health Monitoring**: Ensure unhealthy instances are removed from rotation
4. **Failover**: Test automatic failover when instances go down

### Testing Commands

```bash
# Test multiple instances
curl http://localhost:8000/
curl http://localhost:8001/
curl http://localhost:8002/

# Monitor server information changes
watch -n 1 'curl -s http://localhost:8000/ | grep "IP Address"'
```

## 🏗️ Architecture

### Technology Stack

- **Backend**: Django 5.2.5
- **Frontend**: HTMX + Tailwind CSS
- **Server**: Gunicorn
- **Container**: Docker
- **Orchestration**: Docker Compose

### Project Structure

```
django_lb_demo/
├── django_lb_demo/          # Project settings
├── lb_demo/                 # Main application
│   ├── templates/          # HTML templates
│   ├── views.py            # View logic
│   ├── urls.py             # URL routing
│   └── middleware.py       # Custom middleware
├── staticfiles/            # Collected static files
├── logs/                   # Application logs
├── Dockerfile              # Container definition
├── docker-compose.yml      # Multi-container setup
├── gunicorn.conf.py        # Production server config
├── requirements.txt         # Python dependencies
└── deploy.sh               # Deployment script
```

## 🔍 Monitoring & Logging

### Application Logs

- **Location**: `logs/django.log`
- **Level**: INFO and above
- **Format**: Structured logging with timestamps
- **Rotation**: Manual (configure with logrotate)

### Health Checks

The application includes health check endpoints:

- **Container health**: Docker health check every 30s
- **Application health**: Built-in Django health monitoring
- **Load balancer health**: Standard HTTP health checks

## 🚨 Troubleshooting

### Common Issues

1. **Port already in use**
   ```bash
   # Check what's using the port
   sudo lsof -i :8000
   
   # Kill the process
   sudo kill -9 <PID>
   ```

2. **Permission denied**
   ```bash
   # Fix file permissions
   chmod +x deploy.sh
   chmod 755 logs/
   ```

3. **Docker build fails**
   ```bash
   # Clean Docker cache
   docker system prune -a
   
   # Rebuild without cache
   docker build --no-cache .
   ```

### Debug Mode

For debugging, switch to development settings:

```bash
export DJANGO_SETTINGS_MODULE=django_lb_demo.settings
python manage.py runserver
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Django](https://www.djangoproject.com/) - The web framework
- [HTMX](https://htmx.org/) - Dynamic HTML without JavaScript
- [Tailwind CSS](https://tailwindcss.com/) - Utility-first CSS framework
- [Gunicorn](https://gunicorn.org/) - Production WSGI server

## 📞 Support

If you encounter any issues or have questions:

- Create an [issue](../../issues) on GitHub
- Check the [documentation](docs/)
- Review the [troubleshooting guide](#troubleshooting)

---

**Built with ❤️ for load balancer testing and modern web development**
