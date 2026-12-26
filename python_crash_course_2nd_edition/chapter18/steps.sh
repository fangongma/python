shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition$ mkdir learning_log
shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition$ cd learning_log/
shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python --version
Python 3.12.3
shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ ls -l /usr/bin/python*
lrwxrwxrwx 1 root root       7  6月 13  2023 /usr/bin/python -> python3
lrwxrwxrwx 1 root root      10 11月 12  2025 /usr/bin/python3 -> python3.12
-rwxr-xr-x 1 root root 8014048 12月 16 02:28 /usr/bin/python3.12
lrwxrwxrwx 1 root root      34 12月 16 02:28 /usr/bin/python3.12-config -> x86_64-linux-gnu-python3.12-config
-rwxr-xr-x 1 root root 7023760 12月  9 04:54 /usr/bin/python3.14
-rwxr-xr-x 1 root root 7329848 12月  9 04:51 /usr/bin/python3.15
lrwxrwxrwx 1 root root      17 11月 12  2025 /usr/bin/python3-config -> python3.12-config
shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python3.14 -m venv .venv
shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ source .venv/bin/activate
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python --version
Python 3.14.11
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ pip install --upgrade pip
Requirement already satisfied: pip in ./.venv/lib/python3.14/site-packages (26.3)
Collecting pip
  Downloading pip-26.3.1-py3-none-any.whl.metadata (4.6 kB)
Downloading pip-26.3.1-py3-none-any.whl (2.0 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 2.0/2.0 MB 15.9 MB/s  0:00:00
Installing collected packages: pip
  Attempting uninstall: pip
    Found existing installation: pip 26.3
    Uninstalling pip-26.3:
      Successfully uninstalled pip-26.3
Successfully installed pip-26.3.1
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ pip install django
Collecting django
  Using cached django-6.1.4-py3-none-any.whl.metadata (3.9 kB)
Collecting asgiref>=3.9.1 (from django)
  Downloading asgiref-3.14.0-py3-none-any.whl.metadata (13 kB)
Collecting sqlparse>=0.5.0 (from django)
  Using cached sqlparse-0.6.1-py3-none-any.whl.metadata (6.9 kB)
Using cached django-6.1.4-py3-none-any.whl (8.4 MB)
Downloading asgiref-3.14.0-py3-none-any.whl (28 kB)
Using cached sqlparse-0.6.1-py3-none-any.whl (51 kB)
Installing collected packages: sqlparse, asgiref, django
Successfully installed asgiref-3.14.0 django-6.1.4 sqlparse-0.6.1
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ django-admin --version
6.1.4
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python -m django --version
6.1.4
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ pip freeze
asgiref==3.14.0
Django==6.1.4
sqlparse==0.6.1
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ django-admin startproject config .
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py migrate
Operations to perform:
  Apply all migrations: admin, auth, contenttypes, sessions
Running migrations:
  Applying contenttypes.0001_initial... OK
  Applying auth.0001_initial... OK
  Applying admin.0001_initial... OK
  Applying admin.0002_logentry_remove_auto_add... OK
  Applying admin.0003_logentry_add_action_flag_choices... OK
  Applying contenttypes.0002_remove_content_type_name... OK
  Applying auth.0002_alter_permission_name_max_length... OK
  Applying auth.0003_alter_user_email_max_length... OK
  Applying auth.0004_alter_user_username_opts... OK
  Applying auth.0005_alter_user_last_login_null... OK
  Applying auth.0006_require_contenttypes_0002... OK
  Applying auth.0007_alter_validators_add_error_messages... OK
  Applying auth.0008_alter_user_username_max_length... OK
  Applying auth.0009_alter_user_last_name_max_length... OK
  Applying auth.0010_alter_group_name_max_length... OK
  Applying auth.0011_update_proxy_permissions... OK
  Applying auth.0012_alter_user_first_name_max_length... OK
  Applying sessions.0001_initial... OK
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py runserver
Watching for file changes with StatReloader
Performing system checks...

System check identified no issues (0 silenced).
December 21, 2026 - 13:36:17
Django version 6.1.4, using settings 'config.settings'
Starting WSGI development server at http://127.0.0.1:8000/
Quit the server with CONTROL-C.

WARNING: This is a development server. Do not use it in a production setting. Use a production WSGI or ASGI server instead.
For more information on production servers see: https://docs.djangoproject.com/en/6.1/howto/deployment/
[21/Dec/2026 13:36:50] "GET / HTTP/1.1" 200 12149
Not Found: /favicon.ico
[21/Dec/2026 13:36:51] "GET /favicon.ico HTTP/1.1" 404 2280
^C(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ clear
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py startapp learning_logs
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$



(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py makemigrations learning_logs
Migrations for 'learning_logs':
  learning_logs/migrations/0001_initial.py
    + Create model Topic
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py migrate
Operations to perform:
  Apply all migrations: admin, auth, contenttypes, learning_logs, sessions
Running migrations:
  Applying learning_logs.0001_initial... OK
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ 



(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py createsuperuser
Username (leave blank to use 'shijie'): ll_admin
Email address: 
Password: #password is 123456
Password (again): 
This password is too short. It must contain at least 8 characters.
This password is too common.
This password is entirely numeric.
Bypass password validation and create user anyway? [y/N]: y
Superuser created successfully.
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$



(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py makemigrations learning_logs
Migrations for 'learning_logs':
  learning_logs/migrations/0002_entry.py
    + Create model Entry
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py migrate
Operations to perform:
  Apply all migrations: admin, auth, contenttypes, learning_logs, sessions
Running migrations:
  Applying learning_logs.0002_entry... OK
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$



(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py shell
14 objects imported automatically (use -v 2 for details).

Ctrl click to launch VS Code Native REPL (https://aka.ms/python-native-repl)
Python 3.14.11 (main, Dec  8 2026, 20:54:55) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
(InteractiveConsole)
>>> from learning_logs.models import Topic
>>> Topic.objects.all()
<QuerySet [<Topic: Chess>, <Topic: Rock Climbing>]>
>>> topics = Topic.objects.all()
>>> for topic in topics:
...     print(topic.id, topic)
... 
1 Chess
2 Rock Climbing
>>> t = Topic.objects.get(id=1)
>>> t.text
'Chess'
>>> t.date_added
Traceback (most recent call last):
  File "<console>", line 1, in <module>
AttributeError: 'Topic' object has no attribute 'date_added'. Did you mean: 'data_added'?
>>> t.data_added
datetime.datetime(2026, 12, 21, 14, 3, 2, 642994, tzinfo=datetime.timezone.utc)
>>> t.entry_set.all()
<QuerySet [<Entry: The opening is the first part of the game,
2
3
...>, <Entry: In the opening phase of the game,
2
in the begin...>]>
>>> exit()
now exiting InteractiveConsole...
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$



(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py makemigrations learning_logs 
Was topic.data_added renamed to topic.date_added (a DateTimeField)? [y/N] y
Migrations for 'learning_logs':
  learning_logs/migrations/0003_rename_data_added_topic_date_added.py
    ~ Rename field data_added on topic to date_added
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py migrate
Operations to perform:
  Apply all migrations: admin, auth, contenttypes, learning_logs, sessions
Running migrations:
  Applying learning_logs.0003_rename_data_added_topic_date_added... OK
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$



(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py shell
14 objects imported automatically (use -v 2 for details).

Ctrl click to launch VS Code Native REPL (https://aka.ms/python-native-repl)
Python 3.14.11 (main, Dec  8 2026, 20:54:55) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
(InteractiveConsole)
>>> from learning_logs.models import Topic
>>> Topic.objects.all()
<QuerySet [<Topic: Chess>, <Topic: Rock Climbing>]>
>>> t = Topic.objects.get(id=1)
>>> t.text
'Chess'
>>> t.date_added
datetime.datetime(2026, 12, 21, 14, 3, 2, 642994, tzinfo=datetime.timezone.utc)
>>> exit()
now exiting InteractiveConsole...
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$



(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py shell
14 objects imported automatically (use -v 2 for details).

Ctrl click to launch VS Code Native REPL (https://aka.ms/python-native-repl)
Python 3.14.11 (main, Dec  8 2026, 20:54:55) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
(InteractiveConsole)
>>> from django.contrib.auth.models import User
>>> User.objects.all()
<QuerySet [<User: ll_admin>, <User: chessfun>, <User: climbfun>, <User: footballfun>]>
>>> for user in User.objects.all():
...     print(user.username, user.id)
... 
ll_admin 1
chessfun 2
climbfun 3
footballfun 4
>>> exit()
now exiting InteractiveConsole...
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py makemigrations learning_logs
It is impossible to add a non-nullable field 'owner' to topic without specifying a default. This is because the database needs something to populate existing rows.
Please select a fix:
 1) Provide a one-off default now (will be set on all existing rows with a null value for this column)
 2) Quit and manually define a default value in models.py.
Select an option: 1
Please enter the default value as valid Python.
The datetime and django.utils.timezone modules are available, so it is possible to provide e.g. timezone.now as a value.
Type 'exit' to exit this prompt
>>> 1
Migrations for 'learning_logs':
  learning_logs/migrations/0004_topic_owner.py
    + Add field owner to topic
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py migrate
Operations to perform:
  Apply all migrations: admin, auth, contenttypes, learning_logs, sessions
Running migrations:
  Applying learning_logs.0004_topic_owner... OK
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$



(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ python manage.py shell
14 objects imported automatically (use -v 2 for details).

Ctrl click to launch VS Code Native REPL (https://aka.ms/python-native-repl)
Python 3.14.11 (main, Dec  8 2026, 20:54:55) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
(InteractiveConsole)
>>> from learning_logs.models import Topic
>>> for topic in Topic.objects.all():
...     print(topic, topic.owner)
... 
Chess ll_admin
Rock Climbing ll_admin
Football ll_admin
>>> exit()
now exiting InteractiveConsole...
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$



(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$ pip install django-bootstrap5
Collecting django-bootstrap5
  Downloading django_bootstrap5-26.4-py3-none-any.whl.metadata (4.0 kB)
Requirement already satisfied: django>=5.2 in ./.venv/lib/python3.14/site-packages (from django-bootstrap5) (6.1.4)
Requirement already satisfied: asgiref>=3.9.1 in ./.venv/lib/python3.14/site-packages (from django>=5.2->django-bootstrap5) (3.14.0)
Requirement already satisfied: sqlparse>=0.5.0 in ./.venv/lib/python3.14/site-packages (from django>=5.2->django-bootstrap5) (0.6.1)
Downloading django_bootstrap5-26.4-py3-none-any.whl (28 kB)
Installing collected packages: django-bootstrap5
Successfully installed django-bootstrap5-26.4
(.venv) shijie@DT2-UBUNTU24LTS:~/GitHub/python/python_crash_course_2nd_edition/learning_log$



