from django.urls import path
from . import views
urlpatterns = [
    path('',views.Index,name="home"),
      path('show/',views.ShowAll,name="show"),
]
