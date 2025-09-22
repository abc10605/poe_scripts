$clientTxtPath = "C:\Program Files (x86)\Grinding Gear Games\Path of Exile\logs\Client.txt"
$discordWebhookUrl = "https://discord.com/api/webhooks/your_webhook_id/your_webhook_token"

Get-Content -Path $clientTxtPath -Encoding UTF8 -Wait -Tail 0 | ForEach-Object {
    $line = $_
    if ($line -match '(@From.*)$') {
        $message = $matches[1]
    } elseif ($line -match '(Spawning discoverable Hideout.*)$') {
        $message = $matches[1]
    } else {
        $message = $null
    }

    if ($message) {
        $discordMessage = [PSCustomObject]@{
            content = $message
        }
        $json = $discordMessage | ConvertTo-Json -Compress
        $bytes = [System.Text.Encoding]::UTF8.GetBytes($json)
        Invoke-RestMethod -Uri $discordWebhookUrl -Method Post -Body $bytes -ContentType 'application/json'
    }
}
