"""
Django settings for School project.
"""

from pathlib import Path
import os

# Build paths inside the project like this: BASE_DIR / 'subdir'.
BASE_DIR = Path(__file__).resolve().parent.parent

# Quick-start development settings - unsuitable for production
SECRET_KEY = 'django-insecure-ji3i-*lfd8lm288rrrsxaixsnukmgr5$j^cf)v(w66h-^9_)82'
DEBUG = True
ALLOWED_HOSTS = []

# Application definition
INSTALLED_APPS = [
    'unfold',  # يجب أن يكون أولًا
    'django.contrib.admin',
    'django.contrib.auth',
    'django.contrib.contenttypes',
    'django.contrib.sessions',
    'django.contrib.messages',
    'django.contrib.staticfiles',
    'Student',
    'Teacher',
]
MIDDLEWARE = [
    'django.middleware.security.SecurityMiddleware',
    'django.contrib.sessions.middleware.SessionMiddleware',
    'django.middleware.common.CommonMiddleware',
    'django.middleware.csrf.CsrfViewMiddleware',
    'django.contrib.auth.middleware.AuthenticationMiddleware',
    'django.contrib.messages.middleware.MessageMiddleware',
    'django.middleware.clickjacking.XFrameOptionsMiddleware',
]

ROOT_URLCONF = 'School.urls'

TEMPLATES = [
    {
        'BACKEND': 'django.template.backends.django.DjangoTemplates',
        'DIRS': [os.path.join(BASE_DIR, 'Templates')],
        'APP_DIRS': True,
        'OPTIONS': {
            'context_processors': [
                'django.template.context_processors.debug',
                'django.template.context_processors.request',
                'django.contrib.auth.context_processors.auth',
                'django.contrib.messages.context_processors.messages',
            ],
        },
    },
]

WSGI_APPLICATION = 'School.wsgi.application'

# Database
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.sqlite3',
        'NAME': BASE_DIR / 'db.sqlite3',
    }
}

# Password validation
AUTH_PASSWORD_VALIDATORS = [
    {
        'NAME': 'django.contrib.auth.password_validation.UserAttributeSimilarityValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.MinimumLengthValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.CommonPasswordValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.NumericPasswordValidator',
    },
]

# Internationalization
LANGUAGE_CODE = 'ar'  # تم تغييره إلى العربية
USE_I18N = True
USE_TZ = True
TIME_ZONE = 'Asia/Riyadh'  # مناسب للسعودية

# Static files (CSS, JavaScript, Images)
STATIC_URL = '/static/'
STATIC_ROOT = os.path.join(BASE_DIR, 'staticfiles')  # مجلد منفصل للملفات النهائية
STATICFILES_DIRS = [
    os.path.join(BASE_DIR, 'static'),  # مكان تحميل الملفات أثناء التطوير
]

# Default primary key field type
DEFAULT_AUTO_FIELD = 'django.db.models.BigAutoField'

# تخصيص Unfold (التصميم الخرافي)
UNFOLD = {
    "SITE_TITLE": "نظام إدارة المدرسة",
    "SITE_HEADER": "نظام إدارة المدرسة",
    "SITE_SYMBOL": "school",
    "SIDEBAR": {
        "show_search": True,
        "show_all_applications": True,
        "navigation": [
            {
                "title": "الرئيسية",
                "items": [
                    {
                        "title": "لوحة التحكم",
                        "icon": "dashboard",
                        "link": "admin:index",
                    },
                ],
            },
            {
                "title": "بيانات الطلاب",
                "items": [
                    {
                        "title": "إضافة طالب",
                        "icon": "person_add",
                        "link": "admin:Student_student_add",
                    },
                    {
                        "title": "عرض الطلاب",
                        "icon": "people",
                        "link": "admin:Student_student_changelist",
                    },
                ],
            },
            {
                "title": "بيانات المعلمين",
                "items": [
                    {
                        "title": "إضافة معلم",
                        "icon": "person_add",
                        "link": "admin:Teacher_teacher_add",
                    },
                    {
                        "title": "عرض المعلمين",
                        "icon": "group",
                        "link": "admin:Teacher_teacher_changelist",
                    },
                ],
            },
        ],
    },
    "COLORS": {
        "primary": {
            "50": "236 254 255",
            "100": "207 250 253",
            "200": "165 243 252",
            "300": "103 232 249",
            "400": "34 211 238",
            "500": "6 182 212",
            "600": "8 145 178",
            "700": "14 116 144",
            "800": "13 94 117",
            "900": "15 70 88",
        },
    },
    "USE_RTL": True,  # دعم كامل للغة العربية من اليمين لليسار
}