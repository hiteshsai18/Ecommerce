import smtplib
from email.message import EmailMessage

def send_mail(to, subject, body):
    server = smtplib.SMTP_SSL("smtp.gmail.com", 465)

    try:
        server.login("hiteshsai.1824@gmail.com", "dblq kkbr uzds qjfx")

        msg = EmailMessage()
        msg["From"] = "hiteshsai.1824@gmail.com"
        msg["To"] = to
        msg["Subject"] = subject
        msg.set_content(body)

        server.send_message(msg)
        print("Mail sent successfully!")

    finally:
        server.quit()