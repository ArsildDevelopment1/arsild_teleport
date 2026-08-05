CreateThread(function()
    for i, elevator in ipairs(Config.Elevators) do
        for _, panel in ipairs(elevator.panels) do
            -- Build floor options for this elevator group
            local menuOptions = {}
            for _, floor in ipairs(elevator.locations) do
                menuOptions[#menuOptions + 1] = {
                    title = floor.label,
                    icon = 'fa-solid fa-building',
                    onSelect = function()
                        DoScreenFadeOut(500)
                        Wait(600)

                        local ped = PlayerPedId()
                        SetEntityCoords(ped, floor.coords.x, floor.coords.y, floor.coords.z, false, false, false, true)
                        if floor.heading then
                            SetEntityHeading(ped, floor.heading)
                        end

                        DoScreenFadeIn(500)
                        lib.notify({ description = 'Arrived at ' .. floor.label, type = 'success' })

                        TriggerServerEvent('arsild_teleport:log', elevator.name, floor.label)
                    end
                }
            end

            exports.ox_target:addSphereZone({
                coords = panel.coords,
                radius = panel.radius or 2.0,
                debug = false,
                options = {
                    {
                        name = 'elevator_' .. i .. '_' .. panel.coords.x,
                        label = 'Use Elevator - ' .. elevator.name,
                        icon = 'fa-solid fa-elevator',
                        onSelect = function()
                            lib.registerContext({
                                id = 'elevator_' .. i,
                                title = elevator.name,
                                options = menuOptions
                            })
                            lib.showContext('elevator_' .. i)
                        end
                    }
                }
            })
        end
    end
end)
