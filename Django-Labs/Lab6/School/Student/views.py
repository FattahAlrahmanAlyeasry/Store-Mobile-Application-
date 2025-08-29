from django.shortcuts import render
from django.http import HttpResponse
from .models import student
# Create your views here.
def index(request):
    return render(request,"index.html")
def ShowAll(request):
    st=student.objects.all()
    return render(request,"ShowAll.html",{"st":st})
def Edit(request,id):
    st=student.objects.get(pk=id)
    return render(request,"Edit.html",{"st":st})
def Add(request):
    if request.method=='POST':
        student.objects.create(
            id=request.POST.get("id"),
            name=request.POST.get("name"),
            age=request.POST.get("age"),
            level=request.POST.get("level"),
            gpa=request.POST.get("avrage"),
            gender=request.POST.get("gender"),
            image=request.POST.get("image")

        ).save()
        return HttpResponse("<h1>لقد تم اظافه الطالب</h1>")
    # else:
    #      return HttpResponse("<h1>لم  يتم اظافه الطالب</h1>")
        

    return render(request,"AddStudent.html")
def Delete(request,id):
    st=student.objects.get(pk=id)
    st.delete()
    return HttpResponse("<h1>لقد تم حذف الطالب</h1>")
