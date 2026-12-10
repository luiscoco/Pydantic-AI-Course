# Builds the input files for Section 9 (multimodal) in course_code/s09_multimodal/files/.
# Images and the PDF are rendered from HTML with headless Microsoft Edge; the voicemail is
# spoken by Windows text-to-speech. Windows only.  Run:  python _course_doc\build_s09_files.py
import subprocess
import tempfile
from pathlib import Path

EDGE = r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
OUT = Path(__file__).resolve().parent.parent / "course_code" / "s09_multimodal" / "files"
TMP = Path(tempfile.mkdtemp())
(OUT / "receipts").mkdir(parents=True, exist_ok=True)


def edge(html: str, out: Path, size: str | None = None) -> None:
    src = TMP / (out.stem + ".html")
    src.write_text(html, encoding="utf-8")
    args = [EDGE, "--headless", "--disable-gpu", "--hide-scrollbars", "--no-pdf-header-footer"]
    if out.suffix == ".pdf":
        args.append(f"--print-to-pdf={out}")
    else:
        args += [f"--screenshot={out}", f"--window-size={size}", "--force-device-scale-factor=1"]
    args.append(f"--user-data-dir={TMP / ('profile_' + out.stem)}")  # a fresh profile: no lock on a running Edge
    for attempt in range(3):  # headless Edge sometimes hangs; try again
        try:
            subprocess.run([*args, src.as_uri()], check=True, capture_output=True, timeout=60)
            break
        except subprocess.TimeoutExpired:
            print("  Edge timed out, retrying", out.name)
    print("wrote", out.relative_to(OUT.parent.parent.parent), out.stat().st_size, "bytes")


# ---------------------------------------------------------------- sales chart (PNG)
SALES = [("Jan", 42), ("Feb", 47), ("Mar", 55), ("Apr", 38), ("May", 61), ("Jun", 74)]
bars = "".join(
    f'<rect x="{90 + i * 95}" y="{400 - v * 4}" width="60" height="{v * 4}" fill="#4C72B0"/>'
    f'<text x="{120 + i * 95}" y="{390 - v * 4}" text-anchor="middle" font-size="18">{v}</text>'
    f'<text x="{120 + i * 95}" y="428" text-anchor="middle" font-size="18">{m}</text>'
    for i, (m, v) in enumerate(SALES))
edge(f"""<!DOCTYPE html><html><body style="margin:0;background:white;font-family:Arial">
<svg width="700" height="480" xmlns="http://www.w3.org/2000/svg">
<text x="350" y="40" text-anchor="middle" font-size="24" font-weight="bold">Café Aurora: monthly sales 2026 (thousand EUR)</text>
<line x1="70" y1="400" x2="670" y2="400" stroke="black"/>{bars}
<text x="350" y="465" text-anchor="middle" font-size="14" fill="#666">April: kitchen closed two weeks for renovation</text>
</svg></body></html>""", OUT / "sales_chart.png", "700,480")

# ---------------------------------------------------------------- travel policy (PDF, 2 pages)
edge("""<!DOCTYPE html><html><head><style>
body{font-family:Georgia,serif;margin:50px;line-height:1.5} h1{font-size:26px} h2{font-size:19px;margin-top:28px}
table{border-collapse:collapse} td,th{border:1px solid #999;padding:6px 12px;text-align:left}
.page{page-break-after:always}
</style></head><body>
<div class="page">
<h1>Northwind Analytics: Travel and Expense Policy</h1>
<p>Version 3.2, valid from 1 January 2026. Applies to all employees and contractors.</p>
<h2>1. Booking travel</h2>
<p>Book all flights and trains through the company travel portal at least 14 days before departure.
Economy class is required for flights under 6 hours; premium economy is allowed for longer flights.
Trains are preferred to flights for trips under 4 hours.</p>
<h2>2. Hotels</h2>
<p>The maximum hotel rate per night, including taxes, depends on the city:</p>
<table><tr><th>City</th><th>Maximum per night</th></tr>
<tr><td>London, Paris, New York</td><td>220 EUR</td></tr>
<tr><td>Madrid, Lisbon, Berlin</td><td>160 EUR</td></tr>
<tr><td>Any other city</td><td>130 EUR</td></tr></table>
</div>
<h2>3. Meals</h2>
<p>Meals are reimbursed up to 60 EUR per day while travelling. Alcohol is never reimbursed.
Client dinners need the prior approval of your manager and the names of all guests.</p>
<h2>4. Local transport</h2>
<p>Use public transport where possible. Taxis are reimbursed between 22:00 and 06:00, or when
carrying equipment. Ride-sharing receipts must show the route.</p>
<h2>5. Claiming expenses</h2>
<p>Submit every receipt within 30 days of the expense, with the date, the merchant, the amount and
the currency. Receipts older than 90 days are not reimbursed. Questions: expenses@northwind.example.</p>
</body></html>""", OUT / "travel_policy.pdf")

# ---------------------------------------------------------------- receipts (PNG)
RECEIPT_CSS = ("body{margin:0;background:#f4f1ea;font-family:'Courier New',monospace;font-size:17px}"
               ".r{background:white;width:340px;margin:20px 0 0 20px;padding:22px;box-shadow:0 2px 6px #bbb}"
               ".c{text-align:center}.row{display:flex;justify-content:space-between}hr{border:0;border-top:1px dashed #888}")


def receipt(name: str, header: str, lines: list[tuple[str, str]], footer: str, height: int) -> None:
    rows = "".join(f'<div class="row"><span>{a}</span><span>{b}</span></div>' if b else "<hr>"
                   for a, b in lines)
    edge(f'<!DOCTYPE html><html><head><style>{RECEIPT_CSS}</style></head><body><div class="r">'
         f'<div class="c">{header}</div><hr>{rows}<hr><div class="c">{footer}</div></div></body></html>',
         OUT / "receipts" / name, f"430,{height}")


receipt("receipt_1.png",
        "<b>CAFÉ AURORA</b><br>Rua Augusta 112, Lisboa<br>NIF 509 876 543<br>14/11/2026 13:42",
        [("2x Prato do dia", "25.00"), ("1x Água 0.5L", "2.00"), ("1x Café", "1.20"), ("-", ""),
         ("Subtotal", "28.20"), ("IVA 13% incl.", "3.24"), ("<b>TOTAL EUR</b>", "<b>28.20</b>"),
         ("Visa ****4821", "28.20")],
        "Obrigado e volte sempre!", 390)
receipt("receipt_2.png",
        "<b>CITY CABS LONDON</b><br>Licence 48213<br>Date: 18 Nov 2026<br>Time: 23:15",
        [("From", "Paddington Stn"), ("To", "Hotel Russell WC1"), ("Distance", "4.2 mi"), ("-", ""),
         ("Fare", "£24.60"), ("Tip", "£3.00"), ("<b>TOTAL GBP</b>", "<b>£27.60</b>"),
         ("Paid", "Card")],
        "Thank you for riding with us", 370)
receipt("receipt_3.png",
        "<b>HOTEL KONIG</b><br>Friedrichstr. 45, 10117 Berlin<br>Rechnung Nr. 2026-7741<br>Abreise 21.11.2026",
        [("2 Nächte x 145,00", "290,00"), ("Frühstück 2x", "36,00"), ("Minibar (Bier)", "7,50"),
         ("-", ""), ("Netto", "311,68"), ("MwSt.", "21,82"), ("<b>GESAMT EUR</b>", "<b>333,50</b>"),
         ("Mastercard", "333,50")],
        "Vielen Dank für Ihren Besuch!", 370)

# ---------------------------------------------------------------- voicemail (WAV, Windows TTS)
wav = OUT / "voicemail.wav"
text = ("Hi, this is Marta Ruiz from Bright Smile Dental. I'm calling to confirm your check-up "
        "on Thursday the third of December at half past three in the afternoon. If you need to "
        "change it, please call us back on 0 2 0, 7 9 4 6, 0 5 1 8 before Wednesday. Thanks, bye!")
ps = ("Add-Type -AssemblyName System.Speech; $s = New-Object System.Speech.Synthesis.SpeechSynthesizer; "
      "$s.SelectVoice('Microsoft Zira Desktop'); $s.Rate = 0; "
      "$f = New-Object System.Speech.AudioFormat.SpeechAudioFormatInfo(16000, "
      "[System.Speech.AudioFormat.AudioBitsPerSample]::Sixteen, [System.Speech.AudioFormat.AudioChannel]::Mono); "
      f"$s.SetOutputToWaveFile('{wav}', $f); $s.Speak('{text.replace("'", "''")}'); $s.Dispose()")
subprocess.run(["powershell", "-NoProfile", "-Command", ps], check=True, timeout=120)
print("wrote", wav.name, wav.stat().st_size, "bytes")
