ESX = exports["es_extended"]:getSharedObject()


RegisterNetEvent("laundMoney")
AddEventHandler("laundMoney", function (amount)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end

    local pourcentage = 20

    local black_money = xPlayer.getAccount('black_money').money

    if amount > black_money then
        return
    end

    xPlayer.removeAccountMoney(black_money, amount)

    local clean = math.floor(amount * ((100 - pourcentage) / 100))
    print("vous allez recevoir : "..clean)
    xPlayer.addMoney(clean)
end)



