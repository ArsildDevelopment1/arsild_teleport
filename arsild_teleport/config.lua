Config = {}

-- Discord Webhook Logging
Config.DiscordWebhook = '' -- Paste your webhook URL here
Config.WebhookName = 'Arsild Teleport'
Config.WebhookImage = '' -- Paste your server logo URL here (leave empty to use default)

-- Elevator Groups
-- Each group = one elevator. Players interact with any panel in the group and see all floors.
-- panels = where the target zones are (the elevator buttons in the world)
-- locations = the floors the player can teleport to
Config.Elevators = {
    {
        name = 'Vault Elevator',
        panels = {
            { coords = vec3(967.4081, 7.3991, 81.1562), radius = 2.0 },
            { coords = vec3(967.7575, 15.7275, 59.8404), radius = 2.0 },
            { coords = vec3(964.8975, 58.5084, 112.5529), radius = 2.0 },
        },
        locations = {
            { label = 'Lockers',   coords = vec3(967.7575, 15.7275, 59.8404), heading = 0.0 },
            { label = 'Roof',      coords = vec3(964.8975, 58.5084, 112.5529), heading = 0.0 },
            { label = 'Garage',      coords = vec3(967.4081, 7.3991, 81.1562), heading = 0.0 },
        }
    },
    -- Add more elevators here:
    -- {
    --     name = 'Building Elevator',
    --     panels = {
    --         { coords = vec3(x, y, z), radius = 2.0 },
    --         { coords = vec3(x, y, z), radius = 2.0 },
    --     },
    --     locations = {
    --         { label = 'Floor 1', coords = vec3(x, y, z), heading = 0.0 },
    --         { label = 'Floor 2', coords = vec3(x, y, z), heading = 0.0 },
    --         { label = 'Floor 3', coords = vec3(x, y, z), heading = 0.0 },
    --     }
    -- },
}
