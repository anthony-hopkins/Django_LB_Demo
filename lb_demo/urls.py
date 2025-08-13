from django.urls import path
from . import views

app_name = 'lb_demo'

urlpatterns = [
    path('', views.landing_page, name='landing_page'),
    path('server-info/', views.server_info_partial, name='server_info_partial'),
]
