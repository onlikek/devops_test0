import os
import datetime

user = os.getlogin()
current_time = datetime.datetime.now().strftime("%H:%M:%S")
log_file = "system_monitor.log"

def send_notification(title, message):
    os.system(f'notify-send "{title}" "{message}"')

def check_disk_space():
    stat = os.statvfs('/')
    free_gb = (stat.f_bavail * stat.f_frsize) / (1024 ** 3)
    return round(free_gb, 2)

free_space = check_disk_space()
status_message = f"hello {user}, free disk space: {free_space} GB"
send_notification("System Monitor", status_message)

with open(log_file, 'a') as f:
    f.write(f"{current_time} - {status_message}\n")

print("System status logged and notification sent.")