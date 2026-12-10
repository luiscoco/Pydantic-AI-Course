# Builds the PDF for Section 13 (RAG): course_code/s13_rag/docs/volt_manual.pdf, a 5-page e-bike manual.
# Rendered from HTML with headless Microsoft Edge, one topic per page. Windows only.
# Run:  python _course_doc\build_s13_files.py
import subprocess
import tempfile
from pathlib import Path

EDGE = r"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
OUT = Path(__file__).resolve().parent.parent / "course_code" / "s13_rag" / "docs" / "volt_manual.pdf"
TMP = Path(tempfile.mkdtemp())

PAGES = [
    ("Welcome to your Ridgeway Volt 500", """
<p>Thank you for choosing the Ridgeway Volt 500, our city and touring e-bike. This manual explains how to
charge and care for the battery, how to use the display, what the error codes mean and how often the bike
needs a service. Keep it with your proof of purchase.</p>
<h2>Safety first</h2>
<p>Always wear a helmet. Check the brakes and tyre pressure before every ride: 3.5 to 4.5 bar for the
standard 47 mm tyres. The motor assists up to 25 km/h, as UK and EU law requires; above that speed you
pedal without help. Never ride with a damaged battery, and remove the battery before you transport the bike
on a car rack.</p>
<h2>In the box</h2>
<p>The bike, the 500 Wh battery (already fitted), two keys for the battery lock, the 4 A charger and
this manual.</p>"""),
    ("Battery and charging", """
<p>The Volt 500 has a 500 Wh lithium-ion battery in the down tube. A full charge from empty takes about
4.5 hours with the 4 A charger; 0 to 80 percent takes about 2.5 hours.</p>
<h2>Charging</h2>
<p>Charge indoors at a temperature between 10 and 30 °C, on or off the bike. Plug the charger into the wall
first, then into the battery. The LED on the charger is red while charging and green when the battery is full.
Use only the Ridgeway charger.</p>
<h2>Making the battery last</h2>
<p>For storage longer than a month, keep the battery at 50 to 70 percent and charge it every 3 months.
Do not leave it in a hot car or below freezing. In winter, keep it indoors until just before the ride.
A battery normally keeps 80 percent of its capacity after 500 full charge cycles.</p>"""),
    ("Display and riding modes", """
<p>The display shows speed, battery level, the riding mode and the remaining range. Press the power button
for 2 seconds to turn the system on or off, and use + and - to change mode.</p>
<h2>Riding modes and range</h2>
<table><tr><th>Mode</th><th>Assistance</th><th>Typical range</th></tr>
<tr><td>Eco</td><td>50 %</td><td>up to 120 km</td></tr>
<tr><td>Tour</td><td>120 %</td><td>up to 85 km</td></tr>
<tr><td>Sport</td><td>200 %</td><td>up to 60 km</td></tr>
<tr><td>Turbo</td><td>300 %</td><td>up to 40 km</td></tr></table>
<p>Range depends on rider weight, hills, wind, tyre pressure and temperature: in cold weather expect up to
30 percent less. Walk mode helps you push the bike at 6 km/h: hold - for 2 seconds.</p>"""),
    ("Error codes", """
<p>When the display shows an error code, stop, turn the system off and on again. If the code returns,
follow the table below.</p>
<table><tr><th>Code</th><th>Meaning</th><th>What to do</th></tr>
<tr><td>E01</td><td>Display cannot reach the motor</td><td>Check the cable connector under the handlebar.</td></tr>
<tr><td>E03</td><td>Speed sensor signal missing</td><td>Check that the spoke magnet is 2 to 15 mm from the sensor.</td></tr>
<tr><td>E05</td><td>Battery too hot or too cold</td><td>Let the battery reach room temperature, then try again.</td></tr>
<tr><td>E07</td><td>Motor overheated</td><td>Stop for 15 minutes; on long climbs, use a lower mode.</td></tr>
<tr><td>E09</td><td>Battery communication error</td><td>Remove the battery, clean the contacts with a dry cloth, refit it.</td></tr>
<tr><td>E12</td><td>Motor or controller fault</td><td>Do not ride with assistance. Contact a Ridgeway workshop.</td></tr></table>"""),
    ("Maintenance schedule", """
<table><tr><th>When</th><th>What</th></tr>
<tr><td>Before every ride</td><td>Brakes, tyre pressure, lights</td></tr>
<tr><td>Every 2 weeks</td><td>Clean and oil the chain</td></tr>
<tr><td>After the first 6 weeks</td><td>Free first service at a Ridgeway workshop (cable stretch)</td></tr>
<tr><td>Every 1,000 km or 6 months</td><td>Check brake pads and chain wear</td></tr>
<tr><td>Every 3,000 km or once a year</td><td>E-bike service with motor and battery check and software update</td></tr></table>
<h2>Cleaning</h2>
<p>Clean the bike with a soft brush and water. Never use a pressure washer: water can enter the motor
bearings and the electrical connectors. Remove the battery before you clean the bike.</p>"""),
]

body = "".join(
    f'<section><h1>{title}</h1>{html}<footer>Ridgeway Volt 500 owner\'s manual · page {n}</footer></section>'
    for n, (title, html) in enumerate(PAGES, start=1))
src = TMP / "volt_manual.html"
src.write_text(f"""<!DOCTYPE html><html><head><meta charset="utf-8"><style>
@page {{ size: A4; margin: 22mm 20mm }}
body {{ font-family: Arial; font-size: 12pt; line-height: 1.45; color: #222 }}
section {{ page-break-after: always; position: relative; height: 240mm }}
section:last-child {{ page-break-after: auto }}
h1 {{ color: #1d5b8f; font-size: 22pt }} h2 {{ color: #1d5b8f; font-size: 14pt; margin-top: 18px }}
table {{ border-collapse: collapse; width: 100% }} th, td {{ border: 1px solid #999; padding: 6px; text-align: left }}
footer {{ position: absolute; bottom: 0; font-size: 9pt; color: #777 }}
</style></head><body>{body}</body></html>""", encoding="utf-8")

args = [EDGE, "--headless", "--disable-gpu", "--no-pdf-header-footer", f"--print-to-pdf={OUT}",
        f"--user-data-dir={TMP / 'profile'}", src.as_uri()]
for attempt in range(3):  # headless Edge sometimes hangs; try again
    try:
        subprocess.run(args, check=True, capture_output=True, timeout=60)
        break
    except subprocess.TimeoutExpired:
        print("  Edge timed out, retrying")
print("wrote", OUT.name, OUT.stat().st_size, "bytes")
