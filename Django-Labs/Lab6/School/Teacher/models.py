from django.db import models

# Create your models here.
class teacher(models.Model):
    name=models.CharField(max_length=20,null=True)
    age=models.IntegerField(default=22)
    salery=models.IntegerField(null=True)
    gender=models.CharField(choices=[("Male","Male"),("Female","Female")],max_length=6)
    def __str__(self):
        return self.name