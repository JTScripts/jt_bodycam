local bodycamActive = false
local pendingJob = nil
local pendingLastname = nil

RegisterNetEvent('jt_bodycam:toggle')
AddEventHandler('jt_bodycam:toggle', function(job, lastname)

    if bodycamActive then
        
        lib.progressCircle({
            duration = 1500,
            position = 'bottom',
            label = 'Bodycam wird abgenommen...',
            useWhileDead = false,
            canCancel = false,
            disable = {
                move = true,
                car = true,
                combat = true
            },
            anim = {
                dict = 'clothingtie',
                clip = 'try_tie_negative_a'
            }
        })

        bodycamActive = false
        SendNUIMessage({ action = "hide" })
        return
    end


    pendingJob = job
    pendingLastname = lastname

    SetNuiFocus(true, true)
    SendNUIMessage({
        action = "askUnit"
    })
end)


RegisterNUICallback("unitSelected", function(data, cb)
    local unit = tonumber(data.unit)
    cb("ok")

    SetNuiFocus(false, false)


    lib.progressCircle({
        duration = 1500,
        position = 'bottom',
        label = 'Bodycam wird angelegt...',
        useWhileDead = false,
        canCancel = false,
        disable = {
            move = true,
            car = true,
            combat = true
        },
        anim = {
            dict = 'clothingtie',
            clip = 'try_tie_positive_a'
        }
    })

    bodycamActive = true

    SendNUIMessage({
        action = "show",
        job = pendingJob,
        lastname = pendingLastname,
        unit = unit
    })
end)
