class FakeMailer:
    def send(self, to: str, text: str) -> None:
        print(f"[fake] to {to}: {text}")

def welcome(user: str, mailer) -> None:   # mailer is injected
    mailer.send(user, "Welcome aboard!")

welcome("ana@x.com", FakeMailer())        # in tests
# welcome("ana@x.com", SmtpMailer())      # in production

