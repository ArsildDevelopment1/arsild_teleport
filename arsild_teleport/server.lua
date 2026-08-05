local ESX = exports.es_extended:getSharedObject()

-- Discord Webhook Log Function
local function sendDiscordLog(title, description, color)
    if not Config.DiscordWebhook or Config.DiscordWebhook == '' then return end
    local embed = {
        title = title,
        description = description,
        color = color,
        footer = { text = os.date('%Y-%m-%d %H:%M:%S') }
    }
    local payload = {
        username = Config.WebhookName or 'Arsild Teleport',
        embeds = { embed }
    }
    if Config.WebhookImage and Config.WebhookImage ~= '' then
        payload.avatar_url = Config.WebhookImage
    end
    PerformHttpRequest(Config.DiscordWebhook, function(err, text, headers)
        if err ~= 200 and err ~= 204 then
            print('[arsild_teleport] Discord webhook error: ' .. tostring(err))
        end
    end, 'POST', json.encode(payload), { ['Content-Type'] = 'application/json' })
end

local function getCharIdentifier(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return nil end
    return xPlayer.identifier
end

local function getPlayerName(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return 'Unknown' end
    return xPlayer.getName()
end

RegisterNetEvent('arsild_teleport:log', function(elevatorName, floorLabel)
    local src = source
    local playerName = getPlayerName(src)
    local identifier = getCharIdentifier(src) or 'unknown'

    sendDiscordLog(
        'Elevator Used',
        string.format('**Player:** %s\n**Identifier:** %s\n**Elevator:** %s\n**Destination:** %s',
            playerName, identifier, elevatorName, floorLabel),
        3447003
    )
end)
