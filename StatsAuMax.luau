-- Stats au max | GTA VI 1.0.2.1 | VISE
-- Les valeurs s'appliquent au personnage joué, en mode Histoire.
-- Rangs et niveaux Fitness documentés par viper-mods/mod-max-fitness-stats.

local native = vise.native
local call = native.call
local protagonistNames = {
    [vise.joaat("jason")] = "Jason",
    [vise.joaat("lucia")] = "Lucia",
}
local fitnessProfiles = {
    [0x072B3FF4] = { scope = 0x25350E5C },
    [0xD058819F] = { scope = 0xB3634B85 },
}

local attributes = {
    {0, 25}, {24, 100}, {30, 100}, -- santé
    {1, 10}, {25, 100}, {31, 100}, -- endurance
    {2, 25}, {26, 100}, {32, 100}, {19, 10}, -- corps à corps et force
    {3, 100}, {27, 100}, {33, 100}, -- concentration
    {29, 100}, -- masse musculaire
    {35, 100}, {20, 10}, -- tir et sang-froid
}

for _, profile in pairs(fitnessProfiles) do
    profile.fitnessKeys = {}
    for _, name in ipairs({"MUSCLE", "CARDIO", "FOCUS"}) do
        local key = buffer.create(16)
        buffer.writeu32(key, 0, 0x29BF0DEE)
        buffer.writeu32(key, 4, vise.joaat(name))
        buffer.writeu32(key, 8, profile.scope)
        buffer.writeu32(key, 12, 0xFFFFFFFF)
        table.insert(profile.fitnessKeys, key)
    end
end

local statValue = buffer.create(4)
local lastPed
local nextMeters = 0
local nextAttributes = 0
local clock = 0
local zero = "0x0000000000000000"
local lastError

local function refillMeters(ped, health)
    local maxHealth = call("ENTITY::GET_ENTITY_MAX_HEALTH", "h,b->i32", ped, false)
    if health < maxHealth then
        call("ENTITY::SET_ENTITY_HEALTH", "h,i32,u64,u64,b,b->", ped, maxHealth, zero, zero, false, false)
    end

    local stamina = call("PED::_GET_PED_STAMINA", "h->f32", ped)
    local maxStamina = call("PED::_GET_PED_MAX_STAMINA", "h->f32", ped)
    if maxStamina > 0 and stamina < maxStamina then
        call("PED::_RESTORE_PED_STAMINA", "h,f32->", ped, maxStamina)
    end

    for ability = 0, 1 do
        if call("PLAYER::IS_SPECIAL_ABILITY_ENABLED", "h,i32->b", ped, ability) then
            local focus = call("PLAYER::_GET_PLAYER_SPECIAL_ABILITY_METER", "h,i32->f32", ped, ability)
            if focus < 99.9 then
                call("PLAYER::_CHANGE_PED_SPECIAL_ABILITY_METER", "h,i32,f32,b,b->", ped, ability, 100, true, true)
            end
        end
    end
end

local function maximizeAttributes(name, ped)
    local playerIndex = call("PLAYER::GET_PLAYER_INDEX", "->i32")
    local characterHash = call("0x6BB683FC651CCE47", "i32->u32", playerIndex)
    local profile = fitnessProfiles[characterHash]
    if profile == nil then
        return
    end
    local slot = call("PLAYER::_GET_PLAYER_ID_FROM_PLAYER_CHARACTER_HASH", "u32->i32", characterHash)
    if slot < 0 then
        return
    end

    local maxed = 0
    for _, attribute in ipairs(attributes) do
        local index, target = attribute[1], attribute[2]
        local points = call("PLAYER::_GET_CHARACTER_STAT_VALUE", "i32,i32->i32", slot, index)
        if points < target then
            call("PLAYER::_SET_CHARACTER_STAT_VALUE", "i32,i32,i32->", slot, index, target)
        else
            maxed += 1
        end
    end
    call("PED::SET_PED_MAX_TIME_UNDERWATER", "h,f32->", ped, 1000)

    local fitnessMaxed = 0
    for _, key in ipairs(profile.fitnessKeys) do
        if call("STATS::STAT_ID_GET_INT", "buf,buf->b", key, statValue) then
            local level = buffer.readi32(statValue, 0)
            if level >= 0 and level < 4 then
                call("STATS::STAT_ID_SET_INT", "buf,i32->b", key, 4)
            elseif level >= 4 then
                fitnessMaxed += 1
            end
        end
    end

    local status = string.format("attributs %d/%d, niveaux Fitness %d/3", maxed, #attributes, fitnessMaxed)
    if status ~= profile.status then
        profile.status = status
        vise.log("Stats au max | " .. name .. " | " .. status)
    end
end

local function update()
    if call("DLC::GET_IS_LOADING_SCREEN_ACTIVE", "->b") or call("CAMERA::IS_SCREEN_FADED_OUT", "->b") then
        return
    end

    local character = call("0x726FFB7950D1EB82", "->u32")
    local name = protagonistNames[character]
    if name == nil then
        return
    end

    local ped = call("PLAYER::PLAYER_PED_ID", "->h")
    if not native.handle_valid(ped) then
        return
    end

    local health = call("ENTITY::GET_ENTITY_HEALTH", "h->i32", ped)
    if health <= 0 then
        return
    end

    if ped ~= lastPed or clock >= nextAttributes then
        lastPed = ped
        nextAttributes = clock + 2
        maximizeAttributes(name, ped)
    end
    refillMeters(ped, health)
end

vise.on_tick(function(dt)
    clock += if dt > 0 and dt < 1 then dt else 1 / 60
    if clock < nextMeters or not native.available() then
        return
    end
    nextMeters = clock + 0.1
    local ok, err = pcall(update)
    if not ok and err ~= lastError then
        lastError = err
        vise.log("Stats au max | " .. tostring(err))
    end
end)

vise.log("Stats au max | script charge")
