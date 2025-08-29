from django.shortcuts import render
from .models import teacher
# Create your views here.
def Index(request):
    return render(request,"home.html")
def ShowAll(request):
    t=teacher.objects.all()
    return render(request,"ShowAllTeachers.html",{"st":t})
def Edit(request):
    return render(request,"EditTeacher.html")
def Add(request):
    return render(request,"index.html")
def Delete(request):
    return render(request,"DeleteTeacher.html")