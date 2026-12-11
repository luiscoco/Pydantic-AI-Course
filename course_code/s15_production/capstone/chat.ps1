# Send one message to the workshop assistant and print the reply.
# Use: .\chat.ps1 "Can I book a service?"   or   .\chat.ps1 "..." -Session my-session-2
param([Parameter(Mandatory)][string]$Message, [string]$Session = "demo-session-1", [string]$Url = "http://localhost:8000")
$body = @{ session_id = $Session; message = $Message } | ConvertTo-Json
$r = Invoke-RestMethod "$Url/chat" -Method Post -ContentType "application/json" -Body $body
"> $Message"
"  $($r.reply)"
if ($r.booking) {
    $start = ([datetime]$r.booking.slot.start).ToString("ddd d MMM HH:mm", [cultureinfo]::InvariantCulture)
    "  booking: $($r.booking.id), $($r.booking.service), $($r.booking.slot.workshop) $start, $($r.booking.price_gbp) GBP"
}
if ($r.handoff) { "  handoff: a colleague takes over" }
