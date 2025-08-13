import socket
import platform
from django.shortcuts import render
from django.http import HttpResponse
from django.views.decorators.csrf import csrf_exempt
from django.utils.decorators import method_decorator
from django.views import View


def get_server_info():
    """Get basic server information."""
    try:
        hostname = socket.gethostname()
        ip_address = socket.gethostbyname(hostname)
    except:
        hostname = "Unknown"
        ip_address = "Unknown"
    
    return {
        'hostname': hostname,
        'ip_address': ip_address,
        'platform': platform.platform(),
    }


def landing_page(request):
    """Main landing page view."""
    context = get_server_info()
    context['client_ip'] = request.META.get('HTTP_X_FORWARDED_FOR', request.META.get('REMOTE_ADDR', 'Unknown'))
    context['user_agent'] = request.META.get('HTTP_USER_AGENT', 'Unknown')
    
    return render(request, 'lb_demo/landing_page.html', context)


def server_info_partial(request):
    """HTMX endpoint to get updated server information."""
    context = get_server_info()
    context['client_ip'] = request.META.get('HTTP_X_FORWARDED_FOR', request.META.get('REMOTE_ADDR', 'Unknown'))
    context['user_agent'] = request.META.get('HTTP_USER_AGENT', 'Unknown')
    
    return render(request, 'lb_demo/server_info_partial.html', context)
