local ESX = setmetatable({}, {
	__index = function(self, index)
		local ok, obj = pcall(function() return exports.es_extended:getSharedObject() end)
		if ok and obj then
			return obj[index]
		end
		return rawget(self, index)
	end
})

---@diagnostic disable-next-line: duplicate-set-field
function client.setPlayerData(key, value)
	PlayerData[key] = value
	if ESX.SetPlayerData then
		ESX.SetPlayerData(key, value)
	end
end

---@diagnostic disable-next-line: duplicate-set-field
function client.setPlayerStatus(values)
	for name, value in pairs(values) do
		if value > 0 then TriggerEvent('esx_status:add', name, value) else TriggerEvent('esx_status:remove', name, -value) end
	end
end

RegisterNetEvent('esx:onPlayerLogout', client.onLogout)

AddEventHandler('esx:setPlayerData', function(key, value)
	if not PlayerData.loaded or GetInvokingResource() ~= 'es_extended' then return end

	if key == 'job' then
		key = 'groups'
		value = { [value.name] = value.grade }
	elseif key == 'isDead' or key == 'dead' then
		local isDead = (value == true or value == 1 or value == '1')
		PlayerData.dead = isDead
		PlayerData.isDead = isDead
		OnPlayerData('dead', isDead)
		return
	end

	PlayerData[key] = value
	OnPlayerData(key, value)
end)

local Weapon = require 'modules.weapon.client'

RegisterNetEvent('esx_policejob:handcuff', function()
	PlayerData.cuffed = not PlayerData.cuffed
	client.player:setr('invBusy', PlayerData.cuffed)

	if not PlayerData.cuffed then return end

	Weapon.Disarm()
end)

RegisterNetEvent('esx_policejob:unrestrain', function()
	PlayerData.cuffed = false
	client.player:setr('invBusy', false)
end)

RegisterNetEvent('esx:onPlayerDeath', function()
	PlayerData.dead = true
	PlayerData.isDead = true
	OnPlayerData('dead', true)
end)

local function onRevive()
	PlayerData.dead = false
	PlayerData.isDead = false
	OnPlayerData('dead', false)
end

RegisterNetEvent('esx:onPlayerSpawn', onRevive)
RegisterNetEvent('playerSpawned', onRevive)
RegisterNetEvent('esx_ambulancejob:revive', onRevive)
RegisterNetEvent('esx:revive', onRevive)
