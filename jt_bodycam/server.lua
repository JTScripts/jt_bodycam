ESX = exports["es_extended"]:getSharedObject()

print("jt_bodycam Vesion 1.0.0 Loaded!")

ESX.RegisterUsableItem('bodycam', function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local job = xPlayer.job.name
    local lastname = xPlayer.get('lastName') or "Unknown"

    TriggerClientEvent('jt_bodycam:toggle', source, job, lastname)
end)
