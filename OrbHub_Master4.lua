--[[
    ⚡ Orb Hub | Master Hub v3
    Key: orbhub
    Discord: https://discord.gg/AG9bjcurht
    Credits: Made By Tox | Testers: TTV and Satoru
    100+ Games
--]]

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local CoreGui          = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Lighting         = game:GetService("Lighting")
local HttpGet          = function(url) return game:HttpGet(url) end

local lp = Players.LocalPlayer

repeat task.wait() until game:IsLoaded()
task.wait(1)

pcall(function()
    for _, n in ipairs({"OrbHub_KeyUI","OrbHub_Master3"}) do
        local o = CoreGui:FindFirstChild(n)
        if o then o:Destroy() end
    end
end)

local VALID_KEY    = "orbhub"
local DISCORD_LINK = "https://discord.gg/AG9bjcurht"

-------------------------------------------------------------------------
-- GAME LIST (100+ games)
-------------------------------------------------------------------------
local GAME_LIST = {
    -- ORB HUB ORIGINALS
    { name="Blade Ball",          icon="⚔️",  cat="Orb Hub", key="orbhub1", color=Color3.fromRGB(41,128,255),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/orbhub/refs/heads/main/OrbHub.lua" },
    { name="Swing Obby",          icon="🌀",  cat="Orb Hub", key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/swingobby-orbhub/refs/heads/main/SwingObby_OrbHub.lua" },
    { name="Driving Empire",      icon="🚗",  cat="Orb Hub", key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/drivingempire-orbhub/refs/heads/main/DrivingEmpire_OrbHub.lua" },
    { name="Rivals",              icon="🥊",  cat="Orb Hub", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/matthew1231a7-crypto/rivals-orbhub/refs/heads/main/Rivals_OrbHub.lua" },
    { name="Knockout",            icon="👊",  cat="Orb Hub", key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/orbhub-knockout/refs/heads/main/Knockout_OrbHub.lua" },
    { name="Fly Brainrots",       icon="✈️",  cat="Orb Hub", key="orbhub",  color=Color3.fromRGB(6,182,212),   url="https://raw.githubusercontent.com/matthew1231a7-crypto/flybrainrot-orbhub/refs/heads/main/FlyBrainrot_OrbHub.lua" },
    { name="Cut Grass",           icon="✂️",  cat="Orb Hub", key="orbhub",  color=Color3.fromRGB(34,197,94),   url="https://raw.githubusercontent.com/matthew1231a7-crypto/cutgrass-orbhub/refs/heads/main/CutGrass_OrbHub.lua" },
    { name="Steal Brainrot",      icon="🧠",  cat="Orb Hub", key="orbhub",  color=Color3.fromRGB(236,72,153),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/stealbrainrot-orbhub/refs/heads/main/StealBrainrot_OrbHub.lua" },
    { name="Bloxstrike",          icon="🔫",  cat="Orb Hub", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/matthew1231a7-crypto/bloxstrike-orbhub/refs/heads/main/Bloxstrike_OrbHub.lua" },
    { name="Sword Factory",       icon="🗡️",  cat="Orb Hub", key="orbhub",  color=Color3.fromRGB(139,92,246),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/swordfactory-orbhub/refs/heads/main/SwordFactory_OrbHub.lua" },
    { name="Arcade Basketball",   icon="🏀",  cat="Orb Hub", key="toxsonfr",color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/Toxson-Arcade-Basketball/refs/heads/main/ArcadeBB_v2.lua" },

    -- POPULAR GAMES (Universal Scripts)
    { name="Blox Fruits",         icon="🍎",  cat="Popular", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/Wendy-Roblox/BloxFruits/main/Script.lua" },
    { name="Pet Simulator X",     icon="🐾",  cat="Popular", key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Pet%20Simulator%20X/Script.lua" },
    { name="Adopt Me",            icon="🐶",  cat="Popular", key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Murder Mystery 2",    icon="🔪",  cat="Popular", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Da Hood",             icon="🏙️",  cat="Popular", key="orbhub",  color=Color3.fromRGB(45,55,72),    url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Arsenal",             icon="💣",  cat="Popular", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Jailbreak",           icon="🚔",  cat="Popular", key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Tower of Hell",       icon="🗼",  cat="Popular", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="King Legacy",         icon="👑",  cat="Popular", key="orbhub",  color=Color3.fromRGB(251,191,36),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Anime Adventures",    icon="⛩️",  cat="Popular", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Shindo Life",         icon="🌀",  cat="Popular", key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Dragon Ball Rage",    icon="🔥",  cat="Popular", key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Anime Dimensions",    icon="🎌",  cat="Popular", key="orbhub",  color=Color3.fromRGB(236,72,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Project Slayers",     icon="⚔️",  cat="Popular", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Demon Slayer RPG 2",  icon="🌊",  cat="Popular", key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Anime Fighting Sim",  icon="👊",  cat="Popular", key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Fruit Battlegrounds", icon="🍊",  cat="Popular", key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Type Soul",           icon="👻",  cat="Popular", key="orbhub",  color=Color3.fromRGB(99,102,241),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Grand Piece Online",  icon="🏴‍☠️", cat="Popular", key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Deepwoken",           icon="🌊",  cat="Popular", key="orbhub",  color=Color3.fromRGB(6,182,212),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Arcane Odyssey",      icon="🔮",  cat="Popular", key="orbhub",  color=Color3.fromRGB(139,92,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- FPS / SHOOTERS
    { name="Phantom Forces",      icon="🎯",  cat="FPS",     key="orbhub",  color=Color3.fromRGB(107,114,128), url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Bad Business",        icon="💼",  cat="FPS",     key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Big Paintball",       icon="🎨",  cat="FPS",     key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Counter Blox",        icon="🔫",  cat="FPS",     key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Entry Point",         icon="🕵️",  cat="FPS",     key="orbhub",  color=Color3.fromRGB(45,55,72),    url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Criminality",         icon="🔫",  cat="FPS",     key="orbhub",  color=Color3.fromRGB(107,114,128), url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- OBBY / PARKOUR
    { name="Obby But Youre Big",  icon="🏃",  cat="Obby",    key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Flood Escape 2",      icon="🌊",  cat="Obby",    key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Speed Run 4",         icon="⚡",  cat="Obby",    key="orbhub",  color=Color3.fromRGB(251,191,36),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="The Dropper",         icon="⬇️",  cat="Obby",    key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Death Ball",          icon="💀",  cat="Obby",    key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- SIMULATORS
    { name="Bee Swarm Simulator", icon="🐝",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(251,191,36),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Mining Simulator 2",  icon="⛏️",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(107,114,128), url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Fishing Simulator",   icon="🎣",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Gym League",          icon="💪",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Weight Lifting Sim",  icon="🏋️",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Fruit Picking Sim",   icon="🍓",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(236,72,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Pet Ranch Simulator", icon="🐄",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Clicker Simulator",   icon="🖱️",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Anime Clicker Sim",   icon="⛩️",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Lumberjack Sim",      icon="🪓",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(34,197,94),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Treasure Hunt Sim",   icon="💎",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(251,191,36),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Dragon Adventures",   icon="🐉",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="My Restaurant",       icon="🍔",  cat="Sim",     key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Work at Pizza Place",  icon="🍕", cat="Sim",     key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- TYCOONS
    { name="Retail Tycoon 2",     icon="🏪",  cat="Tycoon",  key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Theme Park Tycoon 2", icon="🎡",  cat="Tycoon",  key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Prison Tycoon",       icon="🔒",  cat="Tycoon",  key="orbhub",  color=Color3.fromRGB(107,114,128), url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Hospital Tycoon",     icon="🏥",  cat="Tycoon",  key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Restaurant Tycoon 2", icon="🍽️",  cat="Tycoon",  key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Car Dealership Tycoon",icon="🚘", cat="Tycoon",  key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Lumber Tycoon 2",     icon="🌲",  cat="Tycoon",  key="orbhub",  color=Color3.fromRGB(34,197,94),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- FIGHTING
    { name="Untitled Boxing Game",icon="🥊",  cat="Fight",   key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="The Strongest Batt.", icon="💥",  cat="Fight",   key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Slap Battles",        icon="👋",  cat="Fight",   key="orbhub",  color=Color3.fromRGB(236,72,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="BedWars",             icon="🛏️",  cat="Fight",   key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Build a Boat",        icon="⛵",  cat="Fight",   key="orbhub",  color=Color3.fromRGB(6,182,212),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Combat Warriors",     icon="⚔️",  cat="Fight",   key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Muscle Legends",      icon="💪",  cat="Fight",   key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Super Power Training",icon="🦸",  cat="Fight",   key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- HORROR
    { name="Doors",               icon="🚪",  cat="Horror",  key="orbhub",  color=Color3.fromRGB(45,55,72),    url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Piggy",               icon="🐷",  cat="Horror",  key="orbhub",  color=Color3.fromRGB(236,72,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Apeirophobia",        icon="😱",  cat="Horror",  key="orbhub",  color=Color3.fromRGB(45,55,72),    url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="The Mimic",           icon="👹",  cat="Horror",  key="orbhub",  color=Color3.fromRGB(107,114,128), url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Bear Alpha",          icon="🐻",  cat="Horror",  key="orbhub",  color=Color3.fromRGB(139,92,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Flee the Facility",   icon="🏃",  cat="Horror",  key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- ROLEPLAY
    { name="Brookhaven",          icon="🏘️",  cat="RP",      key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Bloxburg",            icon="🏠",  cat="RP",      key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="MeepCity",            icon="🌆",  cat="RP",      key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Royale High",         icon="👑",  cat="RP",      key="orbhub",  color=Color3.fromRGB(236,72,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Livetopia",           icon="🎪",  cat="RP",      key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- RACING
    { name="Vehicle Simulator",   icon="🏎️",  cat="Race",    key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Speed City",          icon="⚡",  cat="Race",    key="orbhub",  color=Color3.fromRGB(251,191,36),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Drag Racing",         icon="🏁",  cat="Race",    key="orbhub",  color=Color3.fromRGB(107,114,128), url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Midnight Racing",     icon="🌙",  cat="Race",    key="orbhub",  color=Color3.fromRGB(45,55,72),    url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- SPORTS
    { name="Roblox Football",     icon="🏈",  cat="Sports",  key="orbhub",  color=Color3.fromRGB(34,197,94),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Soccer League",       icon="⚽",  cat="Sports",  key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Super Golf",          icon="⛳",  cat="Sports",  key="orbhub",  color=Color3.fromRGB(34,197,94),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Swimming Race",       icon="🏊",  cat="Sports",  key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- BRAINROTS
    { name="Punch a Brainrot",    icon="🧠",  cat="Brainrot",key="orbhub",  color=Color3.fromRGB(236,72,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Find the Brainrots",  icon="🔍",  cat="Brainrot",key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Collect the Brainrot",icon="📦",  cat="Brainrot",key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Run from Brainrots",  icon="🏃",  cat="Brainrot",key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Brainrot Tower",      icon="🗼",  cat="Brainrot",key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },

    -- MISC
    { name="Natural Disaster",    icon="🌪️",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(107,114,128), url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Hide and Seek",       icon="🙈",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Freeze Tag",          icon="🧊",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(6,182,212),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Laser Tag",           icon="🔴",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Zombie Attack",       icon="🧟",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(34,197,94),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Sky Wars",            icon="☁️",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(59,130,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Super Bomb Survival", icon="💣",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Giant Survival",      icon="🦣",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(107,114,128), url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Survive the Killer",  icon="🔪",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(45,55,72),    url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Wacky Wizards",       icon="🧙",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Saber Simulator",     icon="⚔️",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(6,182,212),   url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
    { name="Sword Simulator",     icon="🗡️",  cat="Misc",    key="orbhub",  color=Color3.fromRGB(139,92,246),  url="https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source" },
}

-------------------------------------------------------------------------
-- CATEGORIES for filtering
-------------------------------------------------------------------------
local CATEGORIES = {"All","Orb Hub","Popular","FPS","Obby","Sim","Tycoon","Fight","Horror","RP","Race","Sports","Brainrot","Misc"}

-------------------------------------------------------------------------
-- UTILS
-------------------------------------------------------------------------
local function new(class, props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        if k ~= "Parent" then pcall(function() obj[k] = v end) end
    end
    if props.Parent then obj.Parent = props.Parent end
    return obj
end

local function drag(frame, handle)
    handle = handle or frame
    local d, ds, sp
    handle.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            d=true; ds=i.Position; sp=frame.Position
            i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then d=false end end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if d and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
            local delta=i.Position-ds
            frame.Position=UDim2.new(sp.X.Scale,sp.X.Offset+delta.X,sp.Y.Scale,sp.Y.Offset+delta.Y)
        end
    end)
end

local function animGrad(g)
    task.spawn(function()
        local t=0
        while true do t=t+0.01; g.Offset=Vector2.new(math.sin(t)*0.5,0); task.wait(0.03) end
    end)
end

-------------------------------------------------------------------------
-- KEY SCREEN
-------------------------------------------------------------------------
local KeyGui = new("ScreenGui",{Name="OrbHub_KeyUI",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=999,Parent=CoreGui})
local Blur = Instance.new("BlurEffect"); Blur.Size=22; Blur.Parent=Lighting

new("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(3,5,10),BackgroundTransparency=0.1,BorderSizePixel=0,Parent=KeyGui})

-- Background orbs
for _,orb in ipairs({
    {x=0.2,y=0.3,c=Color3.fromRGB(41,128,255),s=200},
    {x=0.8,y=0.7,c=Color3.fromRGB(139,92,246),s=160},
    {x=0.5,y=0.5,c=Color3.fromRGB(6,182,212),s=120},
}) do
    local g=new("Frame",{Size=UDim2.new(0,orb.s,0,orb.s),Position=UDim2.new(orb.x,-orb.s/2,orb.y,-orb.s/2),BackgroundColor3=orb.c,BackgroundTransparency=0.88,BorderSizePixel=0,Parent=KeyGui})
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=g})
end

local KC=new("Frame",{Size=UDim2.new(0,360,0,320),Position=UDim2.new(0.5,-180,0.5,-160),BackgroundColor3=Color3.fromRGB(10,13,20),BorderSizePixel=0,Parent=KeyGui})
new("UICorner",{CornerRadius=UDim.new(0,16),Parent=KC})
local kStroke=new("UIStroke",{Color=Color3.fromRGB(41,128,255),Thickness=1.5,Transparency=0.6,Parent=KC})

local KBar=new("Frame",{Size=UDim2.new(1,0,0,4),BorderSizePixel=0,Parent=KC})
new("UICorner",{CornerRadius=UDim.new(0,16),Parent=KBar})
local kBG=Instance.new("UIGradient",KBar)
kBG.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(41,128,255)),ColorSequenceKeypoint.new(0.33,Color3.fromRGB(139,92,246)),ColorSequenceKeypoint.new(0.66,Color3.fromRGB(236,72,153)),ColorSequenceKeypoint.new(1,Color3.fromRGB(41,128,255))})
animGrad(kBG)

new("TextLabel",{Size=UDim2.new(1,0,0,40),Position=UDim2.new(0,0,0,18),BackgroundTransparency=1,Text="⚡ Orb Hub",TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=26,Parent=KC})
new("TextLabel",{Size=UDim2.new(1,0,0,16),Position=UDim2.new(0,0,0,58),BackgroundTransparency=1,Text=#GAME_LIST.." scripts  •  Free forever",TextColor3=Color3.fromRGB(50,65,100),Font=Enum.Font.Gotham,TextSize=11,Parent=KC})
new("Frame",{Size=UDim2.new(0.88,0,0,1),Position=UDim2.new(0.06,0,0,82),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.94,BorderSizePixel=0,Parent=KC})

local KDisc=new("TextButton",{Size=UDim2.new(0.88,0,0,36),Position=UDim2.new(0.06,0,0,92),BackgroundColor3=Color3.fromRGB(88,101,242),BackgroundTransparency=0.2,TextColor3=Color3.new(1,1,1),Text="📋  Copy Discord — Join for key",Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0,Parent=KC})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=KDisc})
KDisc.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    KDisc.Text="✅  Copied!"; KDisc.BackgroundColor3=Color3.fromRGB(34,197,94)
    task.wait(2); KDisc.Text="📋  Copy Discord — Join for key"; KDisc.BackgroundColor3=Color3.fromRGB(88,101,242)
end)

new("TextLabel",{Size=UDim2.new(0.88,0,0,16),Position=UDim2.new(0.06,0,0,138),BackgroundTransparency=1,Text="KEY",TextColor3=Color3.fromRGB(41,128,255),Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,Parent=KC})

local KBox=new("TextBox",{Size=UDim2.new(0.88,0,0,42),Position=UDim2.new(0.06,0,0,156),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.96,TextColor3=Color3.fromRGB(255,255,255),PlaceholderText="Enter your key...",PlaceholderColor3=Color3.fromRGB(40,55,85),Text="",Font=Enum.Font.GothamBold,TextSize=15,ClearTextOnFocus=false,BorderSizePixel=0,Parent=KC})
new("UICorner",{CornerRadius=UDim.new(0,9),Parent=KBox})
local kBoxS=new("UIStroke",{Color=Color3.fromRGB(41,128,255),Thickness=1.5,Transparency=0.5,Parent=KBox})
KBox.Focused:Connect(function() TweenService:Create(kBoxS,TweenInfo.new(0.2),{Transparency=0,Thickness=2}):Play() end)
KBox.FocusLost:Connect(function() TweenService:Create(kBoxS,TweenInfo.new(0.2),{Transparency=0.5,Thickness=1.5}):Play() end)

local KStat=new("TextLabel",{Size=UDim2.new(0.88,0,0,18),Position=UDim2.new(0.06,0,0,204),BackgroundTransparency=1,Text="",TextColor3=Color3.fromRGB(239,68,68),Font=Enum.Font.GothamBold,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,Parent=KC})

local KSub=new("TextButton",{Size=UDim2.new(0.88,0,0,44),Position=UDim2.new(0.06,0,0,226),BackgroundColor3=Color3.fromRGB(41,128,255),TextColor3=Color3.new(1,1,1),Text="Unlock Hub  →",Font=Enum.Font.GothamBold,TextSize=15,BorderSizePixel=0,Parent=KC})
new("UICorner",{CornerRadius=UDim.new(0,9),Parent=KSub})
local subG=Instance.new("UIGradient",KSub); subG.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(41,128,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(99,60,220))}); subG.Rotation=90

new("TextLabel",{Size=UDim2.new(0.88,0,0,16),Position=UDim2.new(0.06,0,0,284),BackgroundTransparency=1,Text="Made by Tox  •  Testers: TTV & Satoru",TextColor3=Color3.fromRGB(30,42,68),Font=Enum.Font.GothamBold,TextSize=10,Parent=KC})

local keyPassed=false
local function shakeKC()
    local orig=KC.Position
    for i=1,8 do KC.Position=orig+UDim2.new(0,(i%2==0 and 7 or -7),0,0); task.wait(0.04) end
    KC.Position=orig
end
local function checkKey()
    local e=KBox.Text:lower():gsub("%s+","")
    if e==VALID_KEY then
        keyPassed=true; KStat.TextColor3=Color3.fromRGB(34,197,94); KStat.Text="✅  Access granted!"; KSub.Text="✅  Verified"
        TweenService:Create(KSub,TweenInfo.new(0.2),{BackgroundColor3=Color3.fromRGB(34,197,94)}):Play()
        TweenService:Create(KC,TweenInfo.new(0.35,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{BackgroundTransparency=1,Position=UDim2.new(0.5,-180,1.5,0)}):Play()
        task.wait(0.4); Blur:Destroy(); KeyGui:Destroy()
    else
        shakeKC(); KStat.TextColor3=Color3.fromRGB(239,68,68); KStat.Text="❌  Wrong key!"
        TweenService:Create(kStroke,TweenInfo.new(0.1),{Color=Color3.fromRGB(239,68,68)}):Play()
        task.wait(0.5); TweenService:Create(kStroke,TweenInfo.new(0.3),{Color=Color3.fromRGB(41,128,255)}):Play()
    end
end
KSub.MouseButton1Click:Connect(checkKey)
KBox.FocusLost:Connect(function(e) if e then checkKey() end end)
repeat task.wait(0.05) until keyPassed

-------------------------------------------------------------------------
-- MAIN HUB
-------------------------------------------------------------------------
local HubGui=new("ScreenGui",{Name="OrbHub_Master3",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=1,Parent=CoreGui})

local TogBtn=new("TextButton",{Size=UDim2.new(0,44,0,44),Position=UDim2.new(0,12,0.5,-22),BackgroundColor3=Color3.fromRGB(10,13,20),Text="⚡",TextSize=19,BorderSizePixel=0,Parent=HubGui})
new("UICorner",{CornerRadius=UDim.new(0,10),Parent=TogBtn})
new("UIStroke",{Color=Color3.fromRGB(41,128,255),Thickness=1.5,Parent=TogBtn})
drag(TogBtn)

local Win=new("Frame",{Size=UDim2.new(0,460,0,580),Position=UDim2.new(0.5,-230,0.5,-290),BackgroundColor3=Color3.fromRGB(9,11,18),BorderSizePixel=0,Visible=true,Parent=HubGui})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=Win})
new("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.92,Parent=Win})

local WBar=new("Frame",{Size=UDim2.new(1,0,0,4),BorderSizePixel=0,Parent=Win})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=WBar})
local wBG=Instance.new("UIGradient",WBar)
wBG.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(41,128,255)),ColorSequenceKeypoint.new(0.33,Color3.fromRGB(139,92,246)),ColorSequenceKeypoint.new(0.66,Color3.fromRGB(236,72,153)),ColorSequenceKeypoint.new(1,Color3.fromRGB(41,128,255))})
animGrad(wBG)

-- Header
local WHead=new("Frame",{Size=UDim2.new(1,0,0,52),BackgroundTransparency=1,Parent=Win})
drag(Win,WHead)
new("TextLabel",{Size=UDim2.new(0,180,0,30),Position=UDim2.new(0,16,0,10),BackgroundTransparency=1,Text="⚡ Orb Hub",TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=21,TextXAlignment=Enum.TextXAlignment.Left,Parent=WHead})
new("TextLabel",{Size=UDim2.new(0,220,0,14),Position=UDim2.new(0,16,0,38),BackgroundTransparency=1,Text=#GAME_LIST.." games  •  Made by Tox",TextColor3=Color3.fromRGB(35,48,78),Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,Parent=WHead})

-- Close btn
local CloseBtn=new("TextButton",{Size=UDim2.new(0,26,0,26),Position=UDim2.new(1,-38,0,13),BackgroundColor3=Color3.fromRGB(239,68,68),BackgroundTransparency=0.75,TextColor3=Color3.fromRGB(239,68,68),Text="✕",Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0,Parent=WHead})
new("UICorner",{CornerRadius=UDim.new(0,6),Parent=CloseBtn})

-- Divider
new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,0,52),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.93,BorderSizePixel=0,Parent=Win})

-- Search bar
local SearchFrame=new("Frame",{Size=UDim2.new(0.94,0,0,34),Position=UDim2.new(0.03,0,0,58),BackgroundColor3=Color3.fromRGB(14,18,28),BorderSizePixel=0,Parent=Win})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=SearchFrame})
new("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.92,Parent=SearchFrame})
new("TextLabel",{Size=UDim2.new(0,24,1,0),Position=UDim2.new(0,8,0,0),BackgroundTransparency=1,Text="🔍",TextSize=14,Parent=SearchFrame})
local SearchBox=new("TextBox",{Size=UDim2.new(1,-40,1,0),Position=UDim2.new(0,32,0,0),BackgroundTransparency=1,TextColor3=Color3.fromRGB(200,210,230),PlaceholderText="Search games...",PlaceholderColor3=Color3.fromRGB(40,55,85),Text="",Font=Enum.Font.Gotham,TextSize=13,ClearTextOnFocus=false,BorderSizePixel=0,Parent=SearchFrame})

-- Category tabs (scrollable horizontal)
local CatScroll=new("ScrollingFrame",{Size=UDim2.new(0.94,0,0,28),Position=UDim2.new(0.03,0,0,97),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(0,0,0,0),Parent=Win})
new("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,4),Parent=CatScroll})

local activeCat = "All"
local catBtns = {}

for _,cat in ipairs(CATEGORIES) do
    local isActive = cat=="All"
    local CB=new("TextButton",{
        Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,
        BackgroundColor3=isActive and Color3.fromRGB(41,128,255) or Color3.fromRGB(14,18,28),
        BackgroundTransparency=isActive and 0.1 or 0.4,
        TextColor3=isActive and Color3.new(1,1,1) or Color3.fromRGB(60,80,120),
        Text=" "..cat.." ",Font=Enum.Font.GothamBold,TextSize=10,
        BorderSizePixel=0,Parent=CatScroll,
    })
    new("UICorner",{CornerRadius=UDim.new(0,6),Parent=CB})
    new("UIPadding",{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8),Parent=CB})
    catBtns[cat]=CB
end

-- Divider
new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,0,130),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.93,BorderSizePixel=0,Parent=Win})

-- Game list
local List=new("ScrollingFrame",{Size=UDim2.new(1,0,1,-202),Position=UDim2.new(0,0,0,132),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=Color3.fromRGB(41,128,255),AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),Parent=Win})
new("UIListLayout",{HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,4),Parent=List})
new("UIPadding",{PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),Parent=List})

-- Bottom bar
local BBar=new("Frame",{Size=UDim2.new(1,0,0,68),Position=UDim2.new(0,0,1,-68),BackgroundColor3=Color3.fromRGB(7,9,14),BorderSizePixel=0,Parent=Win})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=BBar})
new("TextLabel",{Size=UDim2.new(1,-24,0,18),Position=UDim2.new(0,12,0,8),BackgroundTransparency=1,Text="Made by Tox  •  Testers: TTV & Satoru",TextColor3=Color3.fromRGB(50,70,110),Font=Enum.Font.GothamBold,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,Parent=BBar})
local BotDisc=new("TextButton",{Size=UDim2.new(1,-24,0,26),Position=UDim2.new(0,12,0,30),BackgroundColor3=Color3.fromRGB(88,101,242),BackgroundTransparency=0.8,TextColor3=Color3.fromRGB(100,130,200),Text="📋  discord.gg/AG9bjcurht",Font=Enum.Font.GothamBold,TextSize=11,BorderSizePixel=0,Parent=BBar})
new("UICorner",{CornerRadius=UDim.new(0,6),Parent=BotDisc})
BotDisc.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    BotDisc.Text="✅  Copied!"; BotDisc.TextColor3=Color3.fromRGB(34,197,94)
    task.wait(2); BotDisc.Text="📋  discord.gg/AG9bjcurht"; BotDisc.TextColor3=Color3.fromRGB(100,130,200)
end)
new("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,-69),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.94,BorderSizePixel=0,Parent=Win})

-- Loading popup
local LoadPop=new("Frame",{Size=UDim2.new(1,0,1,-68),BackgroundColor3=Color3.fromRGB(9,11,18),BackgroundTransparency=0.05,Visible=false,ZIndex=5,Parent=Win})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=LoadPop})
new("TextLabel",{Size=UDim2.new(1,0,0,50),Position=UDim2.new(0,0,0.36,0),BackgroundTransparency=1,Text="⚡",TextSize=40,ZIndex=5,Parent=LoadPop})
local LoadTitle=new("TextLabel",{Size=UDim2.new(0.85,0,0,28),Position=UDim2.new(0.075,0,0.5,0),BackgroundTransparency=1,Text="Loading...",TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=18,ZIndex=5,Parent=LoadPop})
local LoadSub=new("TextLabel",{Size=UDim2.new(0.85,0,0,20),Position=UDim2.new(0.075,0,0.62,0),BackgroundTransparency=1,Text="Please wait...",TextColor3=Color3.fromRGB(50,68,105),Font=Enum.Font.Gotham,TextSize=13,ZIndex=5,Parent=LoadPop})
local PBG=new("Frame",{Size=UDim2.new(0.7,0,0,4),Position=UDim2.new(0.15,0,0.72,0),BackgroundColor3=Color3.fromRGB(20,28,45),BorderSizePixel=0,ZIndex=5,Parent=LoadPop})
new("UICorner",{CornerRadius=UDim.new(1,0),Parent=PBG})
local PFill=new("Frame",{Size=UDim2.new(0,0,1,0),BackgroundColor3=Color3.fromRGB(41,128,255),BorderSizePixel=0,ZIndex=5,Parent=PBG})
new("UICorner",{CornerRadius=UDim.new(1,0),Parent=PFill})

-------------------------------------------------------------------------
-- BUILD ROWS + FILTERING
-------------------------------------------------------------------------
local allRows = {}

local function buildRows(filter, search)
    filter = filter or "All"
    search = search and search:lower() or ""

    -- Show/hide rows based on filter
    for _, rowData in ipairs(allRows) do
        local matchCat  = filter=="All" or rowData.cat==filter
        local matchSearch = search=="" or rowData.name:lower():find(search,1,true)
        rowData.frame.Visible = matchCat and matchSearch
    end
end

for i=1,#GAME_LIST do
    local e=GAME_LIST[i]
    local eName=e.name; local eIcon=e.icon; local eColor=e.color; local eUrl=e.url; local eKey=e.key; local eCat=e.cat

    local Row=new("TextButton",{Size=UDim2.new(0.93,0,0,60),BackgroundColor3=Color3.fromRGB(13,17,27),BorderSizePixel=0,Text="",Parent=List})
    new("UICorner",{CornerRadius=UDim.new(0,10),Parent=Row})
    new("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.95,Parent=Row})

    -- Left accent
    local LA=new("Frame",{Size=UDim2.new(0,3,0.6,0),Position=UDim2.new(0,0,0.2,0),BackgroundColor3=eColor,BorderSizePixel=0,Parent=Row})
    new("UICorner",{CornerRadius=UDim.new(0,3),Parent=LA})

    -- Icon
    local IC=new("Frame",{Size=UDim2.new(0,36,0,36),Position=UDim2.new(0,10,0.5,-18),BackgroundColor3=eColor,BackgroundTransparency=0.85,BorderSizePixel=0,Parent=Row})
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=IC})
    new("UIStroke",{Color=eColor,Thickness=1,Transparency=0.5,Parent=IC})
    new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=eIcon,TextSize=17,Parent=IC})

    -- Name
    new("TextLabel",{Size=UDim2.new(0.45,0,0,20),Position=UDim2.new(0,54,0,9),BackgroundTransparency=1,Text=eName,TextColor3=Color3.fromRGB(225,230,245),Font=Enum.Font.GothamBold,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,Parent=Row})

    -- Cat + key pill
    local PillRow=new("Frame",{Size=UDim2.new(0,200,0,16),Position=UDim2.new(0,54,0,32),BackgroundTransparency=1,Parent=Row})
    local CatPill=new("Frame",{Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.9,Parent=PillRow})
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=CatPill})
    new("UIPadding",{PaddingLeft=UDim.new(0,5),PaddingRight=UDim.new(0,5),Parent=CatPill})
    new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=eCat,TextColor3=Color3.fromRGB(120,140,180),Font=Enum.Font.GothamBold,TextSize=8,Parent=CatPill})

    -- Load btn
    local LBtn=new("TextButton",{Size=UDim2.new(0,76,0,28),Position=UDim2.new(1,-86,0.5,-14),BackgroundColor3=eColor,BackgroundTransparency=0.15,TextColor3=Color3.new(1,1,1),Text="Load →",Font=Enum.Font.GothamBold,TextSize=11,BorderSizePixel=0,Parent=Row})
    new("UICorner",{CornerRadius=UDim.new(0,7),Parent=LBtn})

    Row.MouseEnter:Connect(function()
        TweenService:Create(Row,TweenInfo.new(0.12),{BackgroundColor3=Color3.fromRGB(16,21,34)}):Play()
        TweenService:Create(LBtn,TweenInfo.new(0.12),{BackgroundTransparency=0}):Play()
    end)
    Row.MouseLeave:Connect(function()
        TweenService:Create(Row,TweenInfo.new(0.12),{BackgroundColor3=Color3.fromRGB(13,17,27)}):Play()
        TweenService:Create(LBtn,TweenInfo.new(0.12),{BackgroundTransparency=0.15}):Play()
    end)

    local function doLoad()
        LoadTitle.Text=eIcon.."  "..eName; LoadSub.Text="Downloading..."; LoadSub.TextColor3=Color3.fromRGB(50,68,105)
        PFill.Size=UDim2.new(0,0,1,0); LoadPop.Visible=true
        task.spawn(function()
            TweenService:Create(PFill,TweenInfo.new(0.6),{Size=UDim2.new(0.5,0,1,0)}):Play()
            task.wait(0.3)
            local src; local ok1=pcall(function() src=HttpGet(eUrl) end)
            if not ok1 or not src then
                LoadSub.Text="❌  Download failed"; LoadSub.TextColor3=Color3.fromRGB(239,68,68)
                TweenService:Create(PFill,TweenInfo.new(0.2),{Size=UDim2.new(0,0,1,0)}):Play()
                task.wait(2.5); LoadPop.Visible=false; return
            end
            TweenService:Create(PFill,TweenInfo.new(0.3),{Size=UDim2.new(0.85,0,1,0)}):Play()
            LoadSub.Text="Running..."; task.wait(0.2)
            Win.Visible=false; LoadPop.Visible=false
            local ok2,err2=pcall(function() loadstring(src)() end)
            if not ok2 then
                Win.Visible=true; LoadPop.Visible=true
                LoadTitle.Text="❌  Failed"; LoadSub.Text=tostring(err2):sub(1,50); LoadSub.TextColor3=Color3.fromRGB(239,68,68)
                TweenService:Create(PFill,TweenInfo.new(0.2),{Size=UDim2.new(0,0,1,0)}):Play()
                task.wait(3); LoadPop.Visible=false
            end
        end)
    end
    LBtn.MouseButton1Click:Connect(doLoad)
    Row.MouseButton1Click:Connect(doLoad)

    table.insert(allRows, {frame=Row, name=eName, cat=eCat})
end

-- Category click logic
for _,cat in ipairs(CATEGORIES) do
    catBtns[cat].MouseButton1Click:Connect(function()
        activeCat=cat
        for _,c in ipairs(CATEGORIES) do
            local isA=c==cat
            TweenService:Create(catBtns[c],TweenInfo.new(0.15),{
                BackgroundColor3=isA and Color3.fromRGB(41,128,255) or Color3.fromRGB(14,18,28),
                BackgroundTransparency=isA and 0.1 or 0.4,
                TextColor3=isA and Color3.new(1,1,1) or Color3.fromRGB(60,80,120),
            }):Play()
        end
        buildRows(activeCat, SearchBox.Text)
    end)
end

-- Search logic
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    buildRows(activeCat, SearchBox.Text)
end)

-------------------------------------------------------------------------
-- TOGGLE / CLOSE
-------------------------------------------------------------------------
local isOpen=true
CloseBtn.MouseButton1Click:Connect(function()
    isOpen=false
    TweenService:Create(Win,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Size=UDim2.new(0,460,0,0),Position=UDim2.new(0.5,-230,0.5,0)}):Play()
    task.wait(0.25); Win.Visible=false
end)
TogBtn.MouseButton1Click:Connect(function()
    isOpen=not isOpen
    if isOpen then
        Win.Visible=true; Win.Size=UDim2.new(0,460,0,0); Win.Position=UDim2.new(0.5,-230,0.5,0)
        TweenService:Create(Win,TweenInfo.new(0.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,460,0,580),Position=UDim2.new(0.5,-230,0.5,-290)}):Play()
    else
        TweenService:Create(Win,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{Size=UDim2.new(0,460,0,0),Position=UDim2.new(0.5,-230,0.5,0)}):Play()
        task.wait(0.25); Win.Visible=false
    end
end)

Win.Size=UDim2.new(0,460,0,0); Win.Position=UDim2.new(0.5,-230,0.5,0)
TweenService:Create(Win,TweenInfo.new(0.4,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,460,0,580),Position=UDim2.new(0.5,-230,0.5,-290)}):Play()
