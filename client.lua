ESX = exports["es_extended"]:getSharedObject()

lib.registerContext({
  id = 'money_laund',
  title = ynk_config.menu.title,
  options = {
    {
      title = ynk_config.menu.titleOp,
      description = ynk_config.menu.descOp,
      onSelect = function()
            local input = lib.inputDialog('Blanchir de l\'argent', {
                {type = 'number', label = 'Montant', description = 'Montant d\'argent que vous voulez blanchir', icon = 'money'},
            })
          if input and tonumber(input[1]) and input[1] > 0 then

              local player = PlayerPedId()
       
              local createdCam = CreateCam(ynk_config.camInfos.name, true)
              AttachCamToEntity(createdCam, player, ynk_config.camInfos.camOffSet.x, ynk_config.camInfos.camOffSet.y, ynk_config.camInfos.camOffSet.z, true)
              PointCamAtEntity(createdCam, player, 0.0, 0.0, 0.6, true)
              
              RenderScriptCams(true, false, 5000, true, true)

              lib.progressCircle({
                  duration = ynk_config.progress.duration,
                  position = ynk_config.progress.position,
                  anim = {dict = 'misscarsteal4@actor', clip = 'actor_berating_loop'}
              })

              TriggerServerEvent("laundMoney", tonumber(input[1]))
              lib.notify({
                  title = 'Succès',
                  description = "Vous avez confirmé le montant : " .. input[1],
                  type = 'success'
              })
             
              RenderScriptCams(false, false, 5000, true, true)

              if DoesCamExist(createdCam) then
                 DestroyCam(createdCam, false)
              end
          else
                lib.notify({
                    title = 'Échec',
                    description = "Vous n'avez pas confirmé ou vous n'avez pas entré un chiffre valide",
                    type = 'error'
                })
          end
      end,
    }
  }
})

for k, v in pairs(ynk_config.infos) do
  Wait(1000)
  local pedhash = GetHashKey(v.name)
  RequestModel(pedhash)
  while not HasModelLoaded(pedhash) do
    Wait(100)
  end

  local pedcreated = CreatePed(ynk_config.infos.type, pedhash, v.location.x, v.location.y, v.location.z, 0.0, true, false)
  Wait(1000)

  exports.ox_target:addLocalEntity(pedcreated, {
    {
      name = 'open_launder_menu',
      icon = 'fa-solid fa-money-bill',
      label = 'Parler au blanchisseur',
      distance = 2.0,
      onSelect = function (data)
        local success = lib.skillCheck({'easy', 'easy', {areaSize = 60, speedMultiplier = 1}, 'easy'}, {'s'})
          if success then
              lib.showContext('money_laund')
          else
              lib.notify({
                  title = 'Échec',
                  description = "Vous avez raté le test de compétence",
                  type = 'error'
              })
          end
      end
    }
  })
end
