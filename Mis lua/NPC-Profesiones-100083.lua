local npcid = 100083
local maxprof = 2
local MAX_SKILL = 450

-- Profesiones principales
local professionsSkill = {
    171, -- Alquimia
    164, -- Herrería
    333, -- Encantamiento
    202, -- Ingeniería
    182, -- Herboristería
    773, -- Inscripción
    755, -- Joyería
    165, -- Peletería
    186, -- Minería
    393, -- Desuello
    197  -- Sastrería
}

-- Contar profesiones principales
local function profCount(player)
    local count = 0

    for _, skill in ipairs(professionsSkill) do
        if player:HasSkill(skill) then
            count = count + 1
        end
    end

    return count
end

-- MENÚ PRINCIPAL
local function profession_gossip(event, player, unit)
    player:GossipClearMenu()

    player:GossipMenuAddItem(0,
        "|TInterface\\icons\\INV_Misc_ScrewDriver_02:30:30:-15:0|t Profesiones",
        0, 1)

    player:GossipMenuAddItem(0,
        "|TInterface\\icons\\achievement_reputation_01:30:30:-15:0|t Salir",
        0, 999)

    player:GossipSendMenu(1, unit)
end

local function profession_select(event, player, unit, sender, intid, code)

    -- LISTA DE PROFESIONES
    if intid == 1 then
        player:GossipClearMenu()

        local professions = {
            {"Alquimia", 10},
            {"Herrería", 13},
            {"Peletería", 16},
            {"Sastrería", 19},
            {"Ingeniería", 22},
            {"Encantamiento", 25},
            {"Joyería", 28},
            {"Inscripción", 31},
            {"Herboristería", 34},
            {"Desuello", 37},
            {"Minería", 40},
            {"Cocina", 43},
            {"Primeros auxilios", 46},
            {"Pesca", 49}
        }

        for _, profession in ipairs(professions) do
            player:GossipMenuAddItem(0, profession[1], 0, profession[2])
        end

        player:GossipMenuAddItem(0,
            "|cff00ff00Subir todas las habilidades a 450|r",
            0, 100)

        player:GossipMenuAddItem(0, "Volver", 0, 500)
        player:GossipSendMenu(1, unit)
        return
    end

    -- SUBMENÚS
    local menus = {
        [10] = {"Alquimia", 11, 12},
        [13] = {"Herrería", 14, 15},
        [16] = {"Peletería", 17, 18},
        [19] = {"Sastrería", 20, 21},
        [22] = {"Ingeniería", 23, 24},
        [25] = {"Encantamiento", 26, 27},
        [28] = {"Joyería", 29, 30},
        [31] = {"Inscripción", 32, 33},
        [34] = {"Herboristería", 35, 36},
        [37] = {"Desuello", 38, 39},
        [40] = {"Minería", 41, 42},
        [43] = {"Cocina", 44, 45},
        [46] = {"Primeros auxilios", 47, 48},
        [49] = {"Pesca", 50, 51}
    }

    if menus[intid] then
        local m = menus[intid]
        player:GossipClearMenu()

        player:GossipMenuAddItem(0,
            "Aprender " .. m[1] .. " de Gran Maestro",
            0, m[2])

        player:GossipMenuAddItem(0,
            "Olvidar " .. m[1],
            0, m[3])

        player:GossipMenuAddItem(0, "Volver", 0, 500)
        player:GossipSendMenu(1, unit)
        return
    end

    -- APRENDER PROFESIONES PRINCIPALES
    local learn = {
        [11] = {171, 51303},
        [14] = {164, 51298},
        [17] = {165, 51301},
        [20] = {197, 51308},
        [23] = {202, 51305},
        [26] = {333, 51312},
        [29] = {755, 51310},
        [32] = {773, 45380},
        [35] = {182, 50301},
        [38] = {393, 50307},
        [41] = {186, 50309}
    }

    if learn[intid] then
        local data = learn[intid]

        if player:HasSkill(data[1]) or profCount(player) < maxprof then
            player:CastSpell(player, data[2], true)
            player:GossipComplete()
        else
            player:SendBroadcastMessage(
                "|cffff0000Ya tienes las dos profesiones principales permitidas.|r"
            )
            player:GossipComplete()
        end

        return
    end

    -- OLVIDAR PROFESIONES
    local unlearn = {
        [12] = {51304, 28596, 11611, 3464, 3101, 2259},
        [15] = {51300, 29844, 9785, 3538, 3100, 2018},
        [18] = {51302, 32549, 10662, 3811, 3104, 2108},
        [21] = {51309, 26790, 12180, 3910, 3909, 3908},
        [24] = {51306, 30350, 12656, 4038, 4037, 4036},
        [27] = {51313, 28029, 13920, 7413, 7412, 7411},
        [30] = {51311, 28897, 28895, 28894, 25230, 25229},
        [33] = {45363, 45361, 45360, 45359, 45358, 45357},
        [36] = {50300, 28695, 11993, 3570, 2368, 2366},
        [39] = {50305, 32678, 10768, 8618, 8617, 8613},
        [42] = {50310, 29354, 10248, 3564, 2576, 2575},
        [45] = {51296, 33359, 18260, 3413, 3102, 2550},
        [48] = {45542, 27028, 10846, 7924, 3274, 3273},
        [51] = {51294, 33095, 18248, 7732, 7731, 7620}
    }

    if unlearn[intid] then
        for _, spell in ipairs(unlearn[intid]) do
            player:RemoveSpell(spell)
        end

        player:GossipComplete()
        return
    end

    -- PROFESIONES SECUNDARIAS
    local secondary = {
        [44] = 51295, -- Cocina
        [47] = 50299, -- Primeros auxilios
        [50] = 51293  -- Pesca
    }

    if secondary[intid] then
        player:CastSpell(player, secondary[intid], true)
        player:GossipComplete()
        return
    end

    -- SUBIR TODAS LAS HABILIDADES A 450/450
    if intid == 100 then
        local skills = {
            171, -- Alquimia
            164, -- Herrería
            333, -- Encantamiento
            202, -- Ingeniería
            182, -- Herboristería
            773, -- Inscripción
            755, -- Joyería
            165, -- Peletería
            186, -- Minería
            393, -- Desuello
            197, -- Sastrería
            185, -- Cocina
            129, -- Primeros auxilios
            356  -- Pesca
        }

        local updated = 0
        local alreadyMax = 0
        local totalPoints = 0

        for _, skillID in ipairs(skills) do
            if player:HasSkill(skillID) then
                local current = player:GetSkillValue(skillID)

                if current < MAX_SKILL then
                    local missing = MAX_SKILL - current
                    player:AdvanceSkill(skillID, missing)

                    updated = updated + 1
                    totalPoints = totalPoints + missing
                else
                    alreadyMax = alreadyMax + 1
                end
            end
        end

        player:SaveToDB()

        player:SendBroadcastMessage(
            "|cff00ff00Se han actualizado tus habilidades a 450/450.|r"
        )

        player:SendBroadcastMessage(
            "|cffffff00Habilidades completadas: " .. updated .. "|r"
        )

        player:SendBroadcastMessage(
            "|cffffff00Puntos añadidos: " .. totalPoints .. "|r"
        )

        player:SendBroadcastMessage(
            "|cff00ff00Habilidades que ya estaban al máximo: " .. alreadyMax .. "|r"
        )

        player:GossipComplete()
        return
    end

    -- VOLVER
    if intid == 500 then
        profession_gossip(event, player, unit)
        return
    end

    -- SALIR
    if intid == 999 then
        player:GossipComplete()
        return
    end
end

-- REGISTRAR EVENTOS DEL NPC
RegisterCreatureGossipEvent(npcid, 1, profession_gossip)
RegisterCreatureGossipEvent(npcid, 2, profession_select)
