from django.shortcuts import render

import os

def index(request):
  context = {'firebase_api_key': os.environ.get('FIREBASE_API_KEY', '')}
  return render(request, "index.html", context)


# Create your views here.
