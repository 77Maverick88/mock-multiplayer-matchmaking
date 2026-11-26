-- Mock Multiplayer Matchmaking for Kronos

-- ================================ SETTINGS ================================
--
-- Bot difficulty, for every bot in the match (both teams):
--   0 Casual    1 Recruit    2 Regular    3 Hardened
--   4 Veteran   5 Elite      6 Master     7 Mixed
-- Change the number, save, then restart the game.


local BOT_DIFFICULTY = 7

-- Your team in each new lobby: "random" (50/50, like retail), "jsoc" or "guild".

local PLAYER_TEAM = "random"


--
-- ==========================================================================


(function()
local BW_PLAYLISTS = {
  [19] = { name = "#SAT - Barrel - 1 Player Start ", size = 12, teams = 2, e = { "mp_sat_barrel|p_gametype_sat_mp_tdm|sat_team_death_match|1" } },
  [20] = { name = "#SAT - Hospital - 1 Player Start ", size = 12, teams = 2, e = { "mp_sat_sm_hospital|p_gametype_sat_mp_tdm|sat_team_death_match|1" } },
  [21] = { name = "#SAT - Roji - 1 Player Start ", size = 12, teams = 2, e = { "mp_sat_roji|p_gametype_sat_mp_tdm|sat_team_death_match|1" } },
  [22] = { name = "#SAT - Scar - 1 Player Start ", size = 12, teams = 2, e = { "mp_sat_scar|p_gametype_sat_mp_tdm|sat_team_death_match|1" } },
  [36] = { name = "#SAT - Den - 1 Player Start ", size = 12, teams = 2, e = { "mp_sat_den|p_gametype_sat_mp_tdm|sat_team_death_match|1" } },
  [75] = { name = "LUA_MENU_MP/WAR", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_cortex|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_den|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_enigma|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_frontier|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_homestead|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_karma|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_express|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_raid|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_village|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_roji|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_scar|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_sm_sora|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_synapse|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_the_forge|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_volt|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_whiteout|p_gametype_sat_mp_tdm|sat_team_death_match|1" } },
  [77] = { name = "LUA_MENU_MP/DOMINATION", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_cortex|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_den|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_enigma|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_frontier|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_homestead|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_karma|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_express|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_raid|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_village|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_roji|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_scar|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_sm_sora|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_synapse|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_the_forge|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_volt|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_whiteout|p_gametype_sat_mp_dom|sat_domination|1" } },
  [78] = { name = "LUA_MENU_MP/SD", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_cortex|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_den|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_enigma|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_frontier|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_homestead|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_karma|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_rm_express|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_rm_raid|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_rm_village|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_roji|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_scar|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_sm_sora|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_synapse|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_the_forge|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_volt|p_gametype_sat_mp_sd|sat_search_and_destroy|1", "mp_sat_whiteout|p_gametype_sat_mp_sd|sat_search_and_destroy|1" } },
  [81] = { name = "PLAYLIST/CONF_NAME", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_cortex|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_den|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_enigma|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_frontier|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_homestead|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_karma|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_express|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_raid|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_village|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_roji|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_scar|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_sm_sora|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_synapse|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_the_forge|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_volt|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_whiteout|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1" } },
  [82] = { name = "LUA_MENU_MP/DEATHMATCH", size = 8, teams = 0, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_cortex|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_den|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_enigma|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_frontier|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_homestead|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_karma|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_rm_express|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_rm_raid|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_rm_village|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_roji|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_scar|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_sm_sora|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_synapse|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_the_forge|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_volt|p_gametype_sat_mp_ffa|sat_free_for_all|1", "mp_sat_whiteout|p_gametype_sat_mp_ffa|sat_free_for_all|1" } },
  [83] = { name = "LUA_MENU_MP/HARDPOINT", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_cortex|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_den|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_enigma|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_frontier|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_homestead|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_karma|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_express|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_raid|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_village|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_roji|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_scar|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_sm_sora|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_synapse|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_the_forge|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_volt|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_whiteout|p_gametype_sat_mp_hardpoint|sat_hardpoint|1" } },
  [84] = { name = "PLAYLIST/HC_TDM_NAME", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_cortex|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_den|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_enigma|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_frontier|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_homestead|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_karma|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_rm_express|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_rm_raid|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_rm_village|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_roji|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_scar|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_sm_sora|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_synapse|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_the_forge|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_volt|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1", "mp_sat_whiteout|p_gametype_sat_mp_tdm_hc|sat_hardcore_team_death_match|1" } },
  [86] = { name = "PLAYLIST/HC_DOM_NAME", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_cortex|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_den|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_enigma|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_frontier|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_homestead|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_karma|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_rm_express|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_rm_raid|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_rm_village|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_roji|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_scar|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_sm_sora|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_synapse|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_the_forge|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_volt|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1", "mp_sat_whiteout|p_gametype_sat_mp_dom_hc|sat_hardcore_domination|1" } },
  [87] = { name = "PLAYLIST/HC_HARDPOINT_NAME", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_cortex|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_den|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_enigma|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_frontier|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_homestead|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_karma|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_rm_express|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_rm_raid|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_rm_village|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_roji|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_scar|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_sm_sora|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_synapse|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_the_forge|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_volt|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1", "mp_sat_whiteout|p_gametype_sat_mp_hardpoint_hc|sat_hardcore_hardpoint|1" } },
  [88] = { name = "PLAYLIST/HC_SD_NAME", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_cortex|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_den|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_enigma|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_frontier|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_homestead|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_karma|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_rm_express|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_rm_raid|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_rm_village|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_roji|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_scar|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_sm_sora|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_synapse|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_the_forge|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_volt|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1", "mp_sat_whiteout|p_gametype_sat_mp_sd_hc|sat_hardcore_search_and_destroy|1" } },
  [89] = { name = "PLAYLIST/HC_CONF_TDM_NAME", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_cortex|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_den|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_enigma|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_frontier|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_homestead|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_karma|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_rm_express|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_rm_raid|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_rm_village|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_roji|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_scar|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_sm_sora|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_synapse|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_the_forge|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_volt|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1", "mp_sat_whiteout|p_gametype_sat_mp_kill_confirmed_hc|sat_hardcore_kill_confirmed|1" } },
  [90] = { name = "PLAYLIST/HC_FFA_NAME", size = 8, teams = 0, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_cortex|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_den|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_enigma|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_frontier|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_homestead|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_karma|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_rm_express|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_rm_raid|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_rm_village|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_roji|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_scar|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_sm_sora|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_synapse|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_the_forge|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_volt|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1", "mp_sat_whiteout|p_gametype_sat_mp_ffa_hc|sat_hardcore_free_for_all|1" } },
  [93] = { name = "T10_LUA_MENU_MP/GUNFIGHT", size = 4, teams = 2, e = { "mp_sat_cortex|p_gametype_sat_mp_gunfight|sat_gunfight|1", "mp_sat_odysseus|p_gametype_sat_mp_gunfight|sat_gunfight|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_gunfight|sat_gunfight|1", "mp_sat_sm_hospital|p_gametype_sat_mp_gunfight|sat_gunfight|1", "mp_sat_sm_sora|p_gametype_sat_mp_gunfight|sat_gunfight|1" } },
  [116] = { name = "#SAT - Forge - 1 Player Start ", size = 12, teams = 2, e = { "mp_sat_the_forge|p_gametype_sat_mp_tdm|sat_team_death_match|1" } },
  [117] = { name = "#SAT - Whiteout - 1 Player Start ", size = 12, teams = 2, e = { "mp_sat_whiteout|p_gametype_sat_mp_tdm|sat_team_death_match|1" } },
  [179] = { name = "#SAT Skirmish Big Team Playtest - 1 Player Start", size = 40, teams = 2, e = { "mp_sat_ava_hightown_skr|p_gametype_sat_mp_skirmish_bt|sat_skirmish_big_team|1" } },
  [245] = { name = "LUA_MENU_MP/OVERLOAD", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_cortex|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_den|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_enigma|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_frontier|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_homestead|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_karma|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_express|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_raid|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_village|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_roji|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_scar|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_sm_sora|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_synapse|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_the_forge|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_volt|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_whiteout|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1" } },
  [248] = { name = "SAT_LUA_MENU/SKIRMISH", size = 40, teams = 2, e = { "mp_sat_ava_fort_skr|p_gametype_sat_mp_skirmish_bt|sat_skirmish_big_team|1", "mp_sat_ava_hightown_skr|p_gametype_sat_mp_skirmish_bt|sat_skirmish_big_team|1" } },
  [389] = { name = "LUA_MENU_MP/PROP", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_cortex|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_den|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_enigma|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_frontier|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_homestead|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_karma|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_rm_express|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_rm_raid|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_rm_village|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_roji|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_scar|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_sm_sora|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_synapse|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_the_forge|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_volt|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1", "mp_sat_whiteout|p_gametype_sat_mp_prop_hunt|sat_prop_hunt|1" } },
  [396] = { name = "T10_LUA_MENU_MP/FACE_OFF", size = 12, teams = 2, e = { "mp_sat_cortex|p_gametype_sat_mp_dom_fo|sat_faceoff_domination|1", "mp_sat_cortex|p_gametype_sat_mp_hvt_fo|sat_faceoff_hvt|1", "mp_sat_cortex|p_gametype_sat_mp_kill_confirmed_fo|sat_faceoff_kill_confirmed|1", "mp_sat_cortex|p_gametype_sat_mp_tdm_faceoff|sat_faceoff_team_death_match|1", "mp_sat_odysseus|p_gametype_sat_mp_dom_fo|sat_faceoff_domination|1", "mp_sat_odysseus|p_gametype_sat_mp_hvt_fo|sat_faceoff_hvt|1", "mp_sat_odysseus|p_gametype_sat_mp_kill_confirmed_fo|sat_faceoff_kill_confirmed|1", "mp_sat_odysseus|p_gametype_sat_mp_tdm_faceoff|sat_faceoff_team_death_match|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_dom_fo|sat_faceoff_domination|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_hvt_fo|sat_faceoff_hvt|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_kill_confirmed_fo|sat_faceoff_kill_confirmed|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_tdm_faceoff|sat_faceoff_team_death_match|1", "mp_sat_sm_hospital|p_gametype_sat_mp_dom_fo|sat_faceoff_domination|1", "mp_sat_sm_hospital|p_gametype_sat_mp_hvt_fo|sat_faceoff_hvt|1", "mp_sat_sm_hospital|p_gametype_sat_mp_kill_confirmed_fo|sat_faceoff_kill_confirmed|1", "mp_sat_sm_hospital|p_gametype_sat_mp_tdm_faceoff|sat_faceoff_team_death_match|1", "mp_sat_sm_sora|p_gametype_sat_mp_dom_fo|sat_faceoff_domination|1", "mp_sat_sm_sora|p_gametype_sat_mp_hvt_fo|sat_faceoff_hvt|1", "mp_sat_sm_sora|p_gametype_sat_mp_kill_confirmed_fo|sat_faceoff_kill_confirmed|1", "mp_sat_sm_sora|p_gametype_sat_mp_tdm_faceoff|sat_faceoff_team_death_match|1" } },
  [418] = { name = "T10_LUA_MENU_MP/HC_FACE_OFF", size = 12, teams = 2, e = { "mp_sat_cortex|p_gametype_sat_mp_dom_fo_hc|sat_hardcore_faceoff_domination|1", "mp_sat_cortex|p_gametype_sat_mp_hvt_fo_hc|sat_hardcore_faceoff_hvt|1", "mp_sat_cortex|p_gametype_sat_mp_kill_confirmed_fo_hc|sat_hardcore_faceoff_kill_confirmed|1", "mp_sat_cortex|p_gametype_sat_mp_tdm_hc_fo|sat_hardcore_faceoff_team_death_match|1", "mp_sat_odysseus|p_gametype_sat_mp_dom_fo_hc|sat_hardcore_faceoff_domination|1", "mp_sat_odysseus|p_gametype_sat_mp_hvt_fo_hc|sat_hardcore_faceoff_hvt|1", "mp_sat_odysseus|p_gametype_sat_mp_kill_confirmed_fo_hc|sat_hardcore_faceoff_kill_confirmed|1", "mp_sat_odysseus|p_gametype_sat_mp_tdm_hc_fo|sat_hardcore_faceoff_team_death_match|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_dom_fo_hc|sat_hardcore_faceoff_domination|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_hvt_fo_hc|sat_hardcore_faceoff_hvt|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_kill_confirmed_fo_hc|sat_hardcore_faceoff_kill_confirmed|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_tdm_hc_fo|sat_hardcore_faceoff_team_death_match|1", "mp_sat_sm_hospital|p_gametype_sat_mp_dom_fo_hc|sat_hardcore_faceoff_domination|1", "mp_sat_sm_hospital|p_gametype_sat_mp_hvt_fo_hc|sat_hardcore_faceoff_hvt|1", "mp_sat_sm_hospital|p_gametype_sat_mp_kill_confirmed_fo_hc|sat_hardcore_faceoff_kill_confirmed|1", "mp_sat_sm_hospital|p_gametype_sat_mp_tdm_hc_fo|sat_hardcore_faceoff_team_death_match|1", "mp_sat_sm_sora|p_gametype_sat_mp_dom_fo_hc|sat_hardcore_faceoff_domination|1", "mp_sat_sm_sora|p_gametype_sat_mp_hvt_fo_hc|sat_hardcore_faceoff_hvt|1", "mp_sat_sm_sora|p_gametype_sat_mp_kill_confirmed_fo_hc|sat_hardcore_faceoff_kill_confirmed|1", "mp_sat_sm_sora|p_gametype_sat_mp_tdm_hc_fo|sat_hardcore_faceoff_team_death_match|1" } },
  [428] = { name = "LUA_MENU_MP/OVERLOAD_HC", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_cortex|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_den|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_enigma|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_frontier|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_homestead|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_karma|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_rm_express|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_rm_raid|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_rm_village|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_roji|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_scar|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_sm_sora|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_synapse|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_the_forge|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_volt|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1", "mp_sat_whiteout|p_gametype_sat_mp_sabotage_attack_hc|sat_hardcore_sabotage_attack|1" } },
  [432] = { name = "T10_LUA_MENU_MP/10V10_MOSHPIT", size = 20, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_cortex|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_cortex|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_cortex|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_cortex|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_den|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_den|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_den|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_den|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_enigma|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_enigma|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_enigma|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_enigma|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_frontier|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_frontier|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_frontier|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_frontier|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_homestead|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_homestead|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_homestead|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_homestead|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_karma|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_karma|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_karma|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_karma|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_rm_express|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_rm_express|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_rm_express|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_rm_express|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_rm_raid|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_rm_raid|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_rm_raid|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_rm_raid|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_rm_village|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_rm_village|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_rm_village|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_rm_village|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_roji|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_roji|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_roji|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_roji|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_scar|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_scar|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_scar|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_scar|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_sm_sora|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_sm_sora|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_sm_sora|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_sm_sora|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_synapse|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_synapse|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_synapse|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_synapse|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_the_forge|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_the_forge|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_the_forge|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_the_forge|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_volt|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_volt|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_volt|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_volt|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1", "mp_sat_whiteout|p_gametype_sat_mp_dom_10v10|sat_domination_10v10|1", "mp_sat_whiteout|p_gametype_sat_mp_hardpoint_10v10|sat_domination_10v10|1", "mp_sat_whiteout|p_gametype_sat_mp_kill_confirmed_10v10|sat_kill_confirmed_10v10|1", "mp_sat_whiteout|p_gametype_sat_mp_tdm_10v10|sat_team_death_match_10v10|1" } },
  [433] = { name = "T10_LUA_MENU_MP/10V10_MOSHPIT_HC", size = 20, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_cortex|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_cortex|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_cortex|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_cortex|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_den|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_den|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_den|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_den|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_enigma|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_enigma|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_enigma|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_enigma|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_frontier|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_frontier|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_frontier|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_frontier|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_homestead|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_homestead|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_homestead|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_homestead|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_karma|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_karma|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_karma|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_karma|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_rm_express|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_express|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_express|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_express|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_rm_raid|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_raid|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_raid|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_raid|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_rm_village|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_village|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_village|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_rm_village|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_roji|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_roji|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_roji|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_roji|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_scar|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_scar|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_scar|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_scar|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_sm_sora|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_sm_sora|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_sm_sora|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_sm_sora|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_synapse|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_synapse|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_synapse|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_synapse|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_the_forge|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_the_forge|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_the_forge|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_the_forge|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_volt|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_volt|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_volt|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_volt|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1", "mp_sat_whiteout|p_gametype_sat_mp_dom_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_whiteout|p_gametype_sat_mp_hardpoint_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_whiteout|p_gametype_sat_mp_kill_confirmed_10v10_hc|sat_hardcore_domination_10v10|1", "mp_sat_whiteout|p_gametype_sat_mp_tdm_10v10_hc|sat_hardcore_team_death_match_10v10|1" } },
  [434] = { name = "T10_LUA_MENU_MP/OITC", size = 8, teams = 0, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_cortex|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_den|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_enigma|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_frontier|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_homestead|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_karma|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_rm_express|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_rm_raid|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_rm_village|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_roji|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_scar|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_sm_sora|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_synapse|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_the_forge|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_volt|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1", "mp_sat_whiteout|p_gametype_sat_mp_oitc|sat_one_in_the_chamber|1" } },
  [435] = { name = "LUA_MENU_MP/GUN", size = 8, teams = 0, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_cortex|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_den|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_enigma|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_frontier|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_homestead|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_karma|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_rm_express|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_rm_raid|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_rm_village|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_roji|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_scar|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_sm_sora|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_synapse|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_the_forge|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_volt|p_gametype_sat_mp_gun_game|sat_gun_game|1", "mp_sat_whiteout|p_gametype_sat_mp_gun_game|sat_gun_game|1" } },
  [436] = { name = "T10_LUA_MENU_MP/SHARP", size = 8, teams = 0, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_cortex|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_den|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_enigma|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_frontier|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_homestead|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_karma|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_rm_express|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_rm_raid|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_rm_village|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_roji|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_scar|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_sm_sora|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_synapse|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_the_forge|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_volt|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1", "mp_sat_whiteout|p_gametype_sat_mp_sharpshooter|sat_sharpshooter|1" } },
  [440] = { name = "SAT_LUA_MENU/STICKS_AND_STONES", size = 8, teams = 0, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_cortex|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_den|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_enigma|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_frontier|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_homestead|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_karma|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_rm_express|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_rm_raid|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_rm_village|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_roji|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_scar|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_sm_sora|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_synapse|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_the_forge|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_volt|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1", "mp_sat_whiteout|p_gametype_sat_mp_sticks_and_stones|sat_sticks_and_stones|1" } },
  [446] = { name = "PLAYLIST/STANDARD_MOSHPIT_NAME", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_cortex|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_cortex|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_cortex|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_cortex|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_cortex|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_den|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_den|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_den|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_den|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_den|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_enigma|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_enigma|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_enigma|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_enigma|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_enigma|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_frontier|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_frontier|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_frontier|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_frontier|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_frontier|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_homestead|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_homestead|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_homestead|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_homestead|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_homestead|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_karma|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_karma|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_karma|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_karma|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_karma|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_express|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_express|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_express|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_express|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_express|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_raid|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_raid|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_raid|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_raid|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_raid|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_rm_village|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_rm_village|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_rm_village|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_rm_village|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_rm_village|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_roji|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_roji|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_roji|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_roji|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_roji|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_scar|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_scar|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_scar|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_scar|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_scar|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_sm_sora|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_sm_sora|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_sm_sora|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_sm_sora|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_sm_sora|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_synapse|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_synapse|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_synapse|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_synapse|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_synapse|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_the_forge|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_the_forge|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_the_forge|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_the_forge|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_the_forge|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_volt|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_volt|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_volt|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_volt|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_volt|p_gametype_sat_mp_tdm|sat_team_death_match|1", "mp_sat_whiteout|p_gametype_sat_mp_dom|sat_domination|1", "mp_sat_whiteout|p_gametype_sat_mp_hardpoint|sat_hardpoint|1", "mp_sat_whiteout|p_gametype_sat_mp_kill_confirmed|sat_kill_confirmed|1", "mp_sat_whiteout|p_gametype_sat_mp_sabotage_attack|sat_sabotage_attack|1", "mp_sat_whiteout|p_gametype_sat_mp_tdm|sat_team_death_match|1" } },
  [467] = { name = "SAT_LUA_MENU/HOSPITAL_247", size = 12, teams = 2, e = { "mp_sat_sm_hospital|p_gametype_sat_mp_dom_fo|sat_faceoff_domination|1", "mp_sat_sm_hospital|p_gametype_sat_mp_kill_confirmed_fo|sat_faceoff_kill_confirmed|1", "mp_sat_sm_hospital|p_gametype_sat_mp_tdm_faceoff|sat_faceoff_team_death_match|1" } },
  [475] = { name = "PLAYLIST/DAISY_INFECTED", size = 24, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_cortex|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_den|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_enigma|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_frontier|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_homestead|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_karma|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_rm_express|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_rm_raid|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_rm_village|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_roji|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_scar|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_sm_sora|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_synapse|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_the_forge|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_volt|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1", "mp_sat_whiteout|p_gametype_sat_mp_daisy_infected|sat_infection_daisy|1" } },
  [476] = { name = "PLAYLIST/DAISY_SPECIAL_MAYHEM", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_co_rm_veiled|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_cortex|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_cortex|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_cortex|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_den|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_den|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_den|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_enigma|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_enigma|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_enigma|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_frontier|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_frontier|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_frontier|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_homestead|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_homestead|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_homestead|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_karma|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_karma|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_karma|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_rm_express|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_rm_express|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_rm_express|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_rm_raid|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_rm_raid|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_rm_raid|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_rm_village|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_rm_village|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_rm_village|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_roji|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_roji|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_roji|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_scar|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_scar|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_scar|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_sm_sora|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_sm_sora|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_sm_sora|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_synapse|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_synapse|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_synapse|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_the_forge|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_the_forge|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_the_forge|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_volt|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_volt|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_volt|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1", "mp_sat_whiteout|p_gametype_sat_mp_daisy_domination|sat_domination_daisy|1", "mp_sat_whiteout|p_gametype_sat_mp_daisy_hardpoint|sat_hardpoint_daisy|1", "mp_sat_whiteout|p_gametype_sat_mp_daisy_tdm|sat_team_death_match_daisy|1" } },
  [488] = { name = "SAT_LUA_MENU/TAKEOVER", size = 12, teams = 2, e = { "mp_sat_co_rm_veiled|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_cortex|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_den|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_enigma|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_frontier|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_homestead|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_karma|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_rm_express|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_rm_hijacked|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_rm_meltdown|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_rm_raid|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_rm_village|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_roji|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_scar|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_sm_blackheart|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_sm_sora|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_synapse|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_the_forge|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_volt|p_gametype_sat_mp_landgrab|sat_landgrab|1", "mp_sat_whiteout|p_gametype_sat_mp_landgrab|sat_landgrab|1" } },
  [505] = { name = "SAT_LUA_MENU/HOSPITAL_247_HC", size = 12, teams = 2, e = { "mp_sat_sm_hospital|p_gametype_sat_mp_dom_fo_hc|sat_hardcore_faceoff_domination|1", "mp_sat_sm_hospital|p_gametype_sat_mp_kill_confirmed_fo_hc|sat_hardcore_faceoff_kill_confirmed|1", "mp_sat_sm_hospital|p_gametype_sat_mp_tdm_hc_fo|sat_hardcore_faceoff_team_death_match|1" } },
}

local CTRL, EXEC = 0, "eb81a5136c5503e4"
local DV_MAP, DV_GT, DV_SET, DV_GET = "ef237da69bb64ef6", "e65e9a96eb2ff62b", "1e3cb005036e0c0f", "254084d7ca2317bb"
local function uleb(n) local t = {} repeat local b = n % 128; n = math.floor(n / 128); if n > 0 then b = b + 128 end; t[#t+1] = string.char(b) until n == 0; return table.concat(t) end
local HC = {}
local function H(hex, kind)
  kind = kind or 0
  local ck = hex .. ":" .. kind
  if HC[ck] then return HC[ck] end
  local h = hex:gsub("^0*", ""); h = string.rep("0", 16 - #h) .. h
  local b8 = {}
  for i = 8, 1, -1 do b8[#b8+1] = string.char(tonumber(h:sub(i*2-1, i*2), 16)) end
  local kgc = string.char(4, kind) .. table.concat(b8)
  local bc = string.char(0x28, 0, 0, 0) .. string.char(0x4d, 0, 2, 0)
  local body = string.char(0, 0, 2, 0) .. uleb(1) .. uleb(0) .. uleb(2) .. bc .. kgc
  local chunk = string.char(27) .. "LJ" .. string.char(0x84) .. uleb(0x1a) .. uleb(#body) .. body .. string.char(0)
  HC[ck] = assert(load(chunk))()
  return HC[ck]
end
local function setDvar(hx, v) pcall(function() Dvar[H(DV_SET)](H(hx, 1), v) end) end
local function getDvar(hx)
  local ok, v = pcall(function() return Dvar[H(DV_GET)](H(hx, 1)) end)
  return ok and tostring(v) or ("err " .. tostring(v))
end

local LOG_DVAR = "67730584afc6ee3d"
local logLines, logSeq, dvarSet = {}, 0, nil
local function L(s)
  logSeq = logSeq + 1
  table.insert(logLines, 1, logSeq .. "\t" .. tostring(s):gsub("[\t\n\r]", " "):sub(1, 180))
  logLines[11] = nil
  pcall(dvarSet or Dvar[H(DV_SET)], H(LOG_DVAR, 1), table.concat(logLines, "\n"))
end
do
  local cur = getDvar(LOG_DVAR)
  logSeq = tonumber(cur:match("^(%d+)\t") or "") or 0
  for line in cur:gmatch("[^\n]+") do
    if #logLines < 9 and line:match("^%d+\t") then logLines[#logLines + 1] = line end
  end
end
pcall(function()
  local orig, name = Dvar[H(DV_SET)], tostring(H(LOG_DVAR, 1))
  if type(orig) ~= "function" then return end
  dvarSet = orig
  Dvar[H(DV_SET)] = function(dv, v, ...)
    if type(v) == "string" and v:match("^%d+\t") and tostring(dv) == name then return L(v:match("^%d+\t([^\n]*)")) end
    return orig(dv, v, ...)
  end
end)
local function exec(cmd)
  local ok, e = pcall(function() return Engine[H(EXEC)](cmd, CTRL) end)
  if not ok then L("botmm: exec error " .. tostring(e)) end
end

local BM = rawget(_G, "__botmm") or {}
_G.__botmm = BM
BM.flow, BM.swallowUntil = nil, nil
BM.q, BM.lastFlush, BM.traceN, BM.traceMax = {}, 0, {}, 2
BM.callErr, BM.votePanel, BM.voteMod, BM.liSaved, BM.inputHooked = {}, nil, nil, nil, nil

local LEGACY_GT = { tdm = "war", ffa = "dm", kill_confirmed = "conf", hardpoint = "koth", sabotage_attack = "sabattack",
  daisy_infected = "infect", infected = "infect",
  gun_game = { "gun", "gungame" }, oitc = { "oic", "oneinthechamber" }, sticks_and_stones = { "sns", "sticks" },
  prop_hunt = { "prop", "prophunt" }, sharpshooter = { "sharp", "sharpshoot" }, gunfight = { "arena", "gunfight" } }
local TIMER = "b07b07b07b07b0b1"
local QUICK_PLAY_ID = 200
local QUICK_PLAY = { 432, 396, 75, 77, 83, 81, 245, 78, 82 }
local START_SEARCH = "29ae3d294defa52e"
local QP_SELECTED = "9b8567aad8aa7288"
local QP_BY_NAME = {
  teamdeathmatch = 75, domination = 77, searchanddestroy = 78, searchdestroy = 78, killconfirmed = 81,
  freeforall = 82, hardpoint = 83, overload = 245, faceoff = 396, ["10v10moshpit"] = 432,
  hcteamdeathmatch = 84, hcdomination = 86, hchardpoint = 87, hcsearchanddestroy = 88, hcsearchdestroy = 88,
  hckillconfirmed = 89, hcfreeforall = 90, hcfaceoff = 418, hcoverload = 428, hc10v10moshpit = 433,
  faceoffmoshpit = 396, hcfaceoffmoshpit = 418,
}
local TRACE = false

local function now()
  local ok, t = pcall(function() return Engine[H("6463e9b7ec03726f")]() end)
  if ok and type(t) == "number" then return t end
  return (type(os) == "table" and os.clock) and os.clock() or 0
end

local function inFrontend()
  local ok, v = pcall(function() return Engine[H("112586a3f4fb490e")]() end)
  if ok and type(v) == "boolean" then return v end
end

local function party()
  local ok, host = pcall(function() return Lobby[H("96957722ef74f5d2")]() end)
  if not (ok and type(host) == "boolean") then host = nil end
  return tonumber(getDvar("5012c838382353c1")) or 1, host
end
BM.gameHost = function()
  local ok, v = pcall(function() return LUI.DataSourceInGlobalModel.new("frontEnd.lobby.areWeGameHost"):GetValue(CTRL) end)
  if ok and type(v) == "boolean" then return v end
end
local function partyMember()
  if party() <= 1 then return false end
  local gh = BM.gameHost()
  if gh ~= nil then return not gh end
  local ok, v = pcall(function() return LUI.DataSourceInGlobalModel.new("botmm.lobbyOwner"):GetValue(CTRL) end)
  return not (ok and tostring(v) == "1")
end
BM.hostChecks = function()
  local function v(f) local ok, r = pcall(f); return ok and tostring(r) or "err" end
  local function m(path) return v(function() return LUI.DataSourceInGlobalModel.new(path):GetValue(CTRL) end) end
  return "kronos host dvar " .. getDvar("1a7df4fd209f52df") .. ", matchHost " .. v(function() return Lobby[H("1918cfc897096203")]() end)
    .. ", gameHost " .. m("frontEnd.lobby.areWeGameHost") .. ", privatePartyHost " .. m("frontEnd.lobby.isPrivatePartyHost")
    .. ", ours " .. m("botmm.lobbyOwner")
end
BM.setLobbyOwner = function(on)
  pcall(function() LUI.DataSourceInGlobalModel.new("botmm.lobbyOwner"):SetValue(CTRL, on and "1" or "0") end)
end

local function flush()
  for _ = 1, 4 do
    local s = table.remove(BM.q, 1)
    if not s then break end
    L(s)
  end
  BM.lastFlush = now()
end

local function log(s)
  if #BM.q < 4500 then BM.q[#BM.q + 1] = "botmm: " .. tostring(s) end
  if now() - BM.lastFlush > 0.1 then flush() end
end

local function split(s)
  local t = {}
  for part in (s .. "|"):gmatch("([^|]*)|") do t[#t + 1] = part end
  return t
end

local CLASSIC_ID = 9001
local CORE_MAPS = {}
do
  local seen = {}
  for _, x in ipairs((BW_PLAYLISTS[446] or { e = {} }).e) do
    local m = split(x)[1]
    if not seen[m] then seen[m] = true; CORE_MAPS[#CORE_MAPS + 1] = m end
  end
end
local function buildPlaylist(id, name, size, teams, maps, modes)
  local e = {}
  for _, m in ipairs(maps) do for _, md in ipairs(modes) do e[#e + 1] = m .. "|" .. md[1] .. "|" .. md[2] .. "|1" end end
  if #e > 0 then BW_PLAYLISTS[id] = { name = name, size = size, teams = teams, e = e } end
end
buildPlaylist(CLASSIC_ID, "BLACK OPS CLASSIC", 12, 2, CORE_MAPS, { { "war_vint", "#x456933a04ffb482f1" },
  { "dom_vint", "#x41061f5fa310e9af" }, { "koth_vint", "#x4477ec76cf96fab8a" }, { "conf_vint", "#x451949b81e6953111" } })

local SPECIAL_ID = 9100
local SPECIAL = {
  { 9101, "OVERDRIVE DOMINATION", "ctdm_dom", "#x42f496fae3cf6e4d8", 12, 2, { "mp_sat_the_forge" }, true },
  { 9102, "FFA OVERDRIVE", "ffa_ctdm", "#x4650890d1d3b3e67a", 8, 0, CORE_MAPS, true },
  { 9103, "FREEZE TAG", "freeze", "#x4351ea0fc56749f4", 12, 2, CORE_MAPS, true },
  { 9104, "KNIFE FIGHT", "arena_melee", "#x4ebf15fd6673e97c", 4, 2,
    { "mp_sat_cortex", "mp_sat_odysseus", "mp_sat_sm_blackheart", "mp_sat_sm_hospital", "mp_sat_sm_sora" }, true },
  { 9105, "HORDEPOINT", "koth_horde", "#x455560ff947c85751", 12, 2, CORE_MAPS, true },
  { 9106, "FREERUN: DESCENT", "free_run_evo", "#x4431ea3782d2042ad", 1, 0, { "mp_sat_freerun" }, false },
}
do
  local rotation = {}
  for _, sp in ipairs(SPECIAL) do
    buildPlaylist(sp[1], sp[2], sp[5], sp[6], sp[7], { { sp[3], sp[4] } })
    if sp[8] and BW_PLAYLISTS[sp[1]] then rotation[#rotation + 1] = sp[1] end
  end
  if #rotation > 0 then BW_PLAYLISTS[SPECIAL_ID] = { name = "SPECIAL MODES", size = 12, teams = 2, e = {}, rotation = rotation } end
end

local FACE_OFF_MAPS = {}
do
  local seen = {}
  for _, x in ipairs((BW_PLAYLISTS[396] or { e = {} }).e) do
    local m = split(x)[1]
    if not seen[m] then seen[m] = true; FACE_OFF_MAPS[#FACE_OFF_MAPS + 1] = m end
  end
end
buildPlaylist(9201, "FACE OFF OVERDRIVE", 12, 2, FACE_OFF_MAPS, { { "fo_ctdm", "#x45378e9f43337151d" } })
buildPlaylist(9202, "AIM HIGH FACE OFF", 12, 2, { "mp_sat_sm_hospital" }, { { "fo_war_ah", "#x474596499ea4f614d" },
  { "fo_dom_ah", "#x429fe0c443b84d04f" }, { "fo_conf_ah", "#x450eb5e37c78c8035" } })
buildPlaylist(9203, "SNIPERS ONLY FACE OFF", 12, 2, { "mp_sat_sm_hospital" }, { { "fo_war_snipers", "#x411312a7a25a02c09" },
  { "fo_dom_snipers", "#x472a9ae0f779daeb7" }, { "fo_conf_snipers", "#x413be6aeb2a661321" } })

do
  local modes, seen = {}, {}
  for _, x in ipairs((BW_PLAYLISTS[396] or { e = {} }).e) do
    local p = split(x)
    if not seen[p[2]] then seen[p[2]] = true; modes[#modes + 1] = { p[2], p[3] } end
  end
  buildPlaylist(9204, "GRWM 24/7", 12, 2, { "mp_sat_sm_chamber" }, modes)
  local noHvt = {}
  for _, m in ipairs(modes) do if not m[1]:find("hvt", 1, true) then noHvt[#noHvt + 1] = m end end
  buildPlaylist(9205, "STAKEOUT 24/7", 12, 2, { "mp_sat_co_sm_flat" }, noHvt)
end

local TEST_ID, TEST_NAME = 9900, "Stakeout 24/7"
do
  local plays = BW_PLAYLISTS[9205]
  if plays then
    BW_PLAYLISTS[TEST_ID] = { name = TEST_NAME:upper(), size = plays.size, teams = plays.teams, e = plays.e, rotation = plays.rotation }
  end
end

local ROLL_ID, ROLL_NAME = "botmm.rollId", "botmm.rollName"
local function rollGet(path)
  local ok, v = pcall(function() return LUI.DataSourceInGlobalModel.new(path):GetValue(CTRL) end)
  if ok and v ~= nil then return tostring(v) end
  return nil
end
local ROLL_SUB = "botmm.rollSub"
local QP_MIX_ID, ROLL_MIX = 9300, "botmm.rollMix"
local function rollSave(id, name)
  local ok1, e1 = pcall(function() LUI.DataSourceInGlobalModel.new(ROLL_ID):SetValue(CTRL, tostring(id or 0)) end)
  local ok2, e2 = pcall(function() LUI.DataSourceInGlobalModel.new(ROLL_NAME):SetValue(CTRL, tostring(name or "")) end)
  pcall(function() LUI.DataSourceInGlobalModel.new(ROLL_SUB):SetValue(CTRL, tostring(BM.lastSub or 0)) end)
  pcall(function() LUI.DataSourceInGlobalModel.new(ROLL_MIX):SetValue(CTRL, id == QP_MIX_ID and BM.mix or "") end)
  if not (ok1 and ok2) then log("roll save error: " .. tostring(e1) .. " / " .. tostring(e2)) end
end

BM.badGt = BM.badGt or {}
local GT_MAPS = {}
local function usable(e)
  local f = split(e)
  return not BM.badGt[f[2]] and (not GT_MAPS[f[2]] or GT_MAPS[f[2]][f[1]])
end

local function pickEntry(pl)
  local list = {}
  for _, e in ipairs(pl.e) do if usable(e) then list[#list + 1] = e end end
  if #list == 0 then list = pl.e end
  local total = 0
  for _, e in ipairs(list) do total = total + (tonumber(split(e)[4]) or 1) end
  local r = math.random() * total
  for _, e in ipairs(list) do
    local f = split(e)
    r = r - (tonumber(f[4]) or 1)
    if r <= 0 then return f end
  end
  return split(list[#list])
end

local function playable(pl)
  for _, e in ipairs(pl.e) do if usable(e) then return true end end
  return false
end

local function currentAsset()
  local ok, v = pcall(function() return Game[H("c99ee7ec93255cc0")]() end)
  return ok and v or nil
end

local function assetHash(asset)
  if type(asset) == "string" and asset:sub(1, 2) == "#x" then return asset end
  local ok, v = pcall(function() return CLUA.PushXHashAsset(asset) end)
  return ok and v or nil
end

local function isAsset(have, want)
  if want == nil or have == nil then return false end
  if type(want) == "string" then return tostring(have) == "xhash: " .. want end
  return have == want
end

local function variantNames(short)
  local core, has = "_" .. short .. "_", {}
  for _, tag in ipairs({ "daisy", "10v10", "faceoff", "fo", "hc" }) do
    if core:find("_" .. tag .. "_", 1, true) then core = core:gsub("_" .. tag .. "_", "_", 1); has[tag] = true end
  end
  if not next(has) then return {} end
  core = core:sub(2, -2)
  if core == "domination" then core = "dom" end
  local legacy = LEGACY_GT[core]
  local base = type(legacy) == "table" and legacy[1] or legacy or core
  local pre = (has.hc and "hc_" or "") .. ((has.fo or has.faceoff) and "fo_" or "")
  local forms = { pre .. base }
  if has["10v10"] then forms = { pre .. base .. "_10v10", pre .. "10v10_" .. base } end
  if has.daisy then
    local out = {}
    for _, f in ipairs(forms) do out[#out + 1] = f .. "_daisy"; out[#out + 1] = "daisy_" .. f end
    forms = out
  end
  return forms
end

local function trySetGameType(gt, asset)
  local short = gt:gsub("^p_gametype_sat_mp_", "")
  local want = assetHash(asset)
  local names = { short }
  local legacy = LEGACY_GT[short]
  if type(legacy) == "table" then for _, n in ipairs(legacy) do names[#names + 1] = n end
  elseif legacy then names[#names + 1] = legacy end
  if short:find("hardpoint", 1, true) then names[#names + 1] = (short:gsub("hardpoint", "hp")) end
  for _, n in ipairs(variantNames(short)) do names[#names + 1] = n end
  for _, n in ipairs({ "sat_mp_" .. short, asset, gt }) do if n ~= "" and n:sub(1, 1) ~= "#" then names[#names + 1] = n end end
  local fallback
  for _, name in ipairs(names) do
    local ok, e = pcall(function() GameType[H("c0631ab43ba10119")](name) end)
    local cur, have = getDvar(DV_GT), currentAsset()
    local match = isAsset(have, want)
    log("SetGameType(" .. name .. ") ok=" .. tostring(ok) .. " err=" .. tostring(e) .. " gt=" .. cur
      .. " asset=" .. tostring(have) .. " want=" .. tostring(want) .. (match and " MATCH" or ""))
    if ok and match then setDvar(DV_GT, cur); return cur end
    if ok and not fallback and cur == name then fallback = name end
  end
  if fallback then
    pcall(function() GameType[H("c0631ab43ba10119")](fallback) end)
    log("no name gave asset " .. asset .. "; using " .. fallback .. " (the mode may not stick)")
  end
  return fallback
end

local function findKey(tbl, hex)
  if type(tbl) ~= "table" then return end
  local tail = hex:sub(2)
  for k, v in pairs(tbl) do if type(v) == "function" and tostring(k):find(tail, 1, true) then return k end end
end

local function callKey(tblName, hex, ...)
  local tbl = rawget(_G, tblName)
  local k = findKey(tbl, hex)
  if not k then return nil end
  local ok, v = pcall(tbl[k], ...)
  if ok then return v end
end

local K_MR_GET, K_MR_SET = "03a9f1f51625857f", "d9550565068844cb"
local HC_RULES = {
  { "hardcoreModeOn", true, false },
  { "maxHealth", 30, 100 },
  { "healthRegen", 0, 1 },
  { "friendlyFire", 4, 0 },
  { "showKillcam", false, true },
  { "enableMinimap", false, true },
}

local function hcRead()
  local MR = rawget(_G, "MatchRules")
  local k = findKey(MR, K_MR_GET)
  if not k then return "no GetData" end
  local ok, v = pcall(MR[k], "commonOption", "hardcoreModeOn")
  return (ok and "" or "ERR ") .. tostring(v):sub(1, 30)
end

local function setHardcore(on)
  local MR = rawget(_G, "MatchRules")
  local k = findKey(MR, K_MR_SET)
  if not k then log("hardcore: MatchRules SetData not found"); return end
  if not on and hcRead() ~= "true" then return end
  local failed = {}
  for _, r in ipairs(HC_RULES) do
    local value = r[3]
    if on then value = r[2] end
    local ok, e = pcall(MR[k], "commonOption", r[1], value)
    if not ok then failed[#failed + 1] = r[1] .. ": " .. tostring(e):sub(1, 30) end
  end
  exec("xupdatepartystate")
  log("hardcore " .. tostring(on) .. ": rules set" .. (#failed > 0 and (", failed " .. table.concat(failed, "; ")) or "")
    .. "; reads " .. hcRead())
end

local setMode

local function assetFor(gt)
  for _, pl in pairs(BW_PLAYLISTS) do
    for _, e in ipairs(pl.e) do
      local f = split(e)
      if f[2] == gt then return f[3] end
    end
  end
end

local function baseGt(gt)
  return (gt:gsub("_hc", ""):gsub("_10v10", ""):gsub("_faceoff$", ""):gsub("_fo$", "")
    :gsub("_mp_daisy_", "_mp_"):gsub("_mp_domination$", "_mp_dom"))
end

local function setGameType(f)
  local name = trySetGameType(f.gt, f.asset)
  local hc = f.gt:find("_hc", 1, true) ~= nil
  local base = baseGt(f.gt)
  local asset = not name and base ~= f.gt and assetFor(base)
  if not asset then pcall(setHardcore, hc and name ~= nil); return name end
  log(f.gt .. " didn't set; using " .. base .. (hc and " with the Hardcore Mode rule" or ""))
  name = trySetGameType(base, asset)
  if name then f.gt, f.asset = base, asset; f.hardcore = hc end
  pcall(setHardcore, hc)
  return name
end

local function addBots(count)
  while count > 0 do
    local n = math.min(count, 11)
    local ok, e = pcall(function() Lobby[H("f45add213e99c39e")](0, n, BOT_DIFFICULTY) end)
    log("add bots count=" .. n .. " difficulty=" .. tostring(BOT_DIFFICULTY) .. " ok=" .. tostring(ok) .. " err=" .. tostring(e))
    count = count - n
  end
end

local function pickTeam(f)
  if f.pl.teams ~= 2 then return end
  local want = tostring(PLAYER_TEAM):lower()
  if want == "random" then
    local ms = math.floor(now() * 1000) + math.floor(((type(os) == "table" and os.clock) and os.clock() or 0) * 1000)
    want = ms % 2 == 0 and "jsoc" or "guild"
    log("team: clock ms " .. ms)
  end
  local team = ({ jsoc = 2, guild = 1 })[want]
  if not team then return end
  local ok, e = pcall(function() return Lobby[H("81c6a581d32a5c03")](CTRL, team) end)
  log("team: " .. want .. " (" .. team .. ") ok=" .. tostring(ok) .. " ret=" .. tostring(e))
  pcall(function() LUI.DataSourceInGlobalModel.new("botmm.team"):SetValue(CTRL, tostring(team)) end)
end

local function moveFriends(f)
  if f.pl.teams ~= 2 or f.coop <= 1 then return end
  local ok, team = pcall(function() return tonumber(LUI.DataSourceInGlobalModel.new("botmm.team"):GetValue(CTRL)) end)
  if not (ok and team) then log("team: friends not moved, your team isn't known"); return end
  for client = 1, f.coop - 1 do
    local okM, r = pcall(function() return Lobby[H("9741180a5eff7fe0")](client, team) end)
    log("team: friend client " .. client .. " -> " .. team .. " ok=" .. tostring(okM) .. " ret=" .. tostring(r))
  end
  local sizes = {}
  for _, t in ipairs({ 2, 1 }) do
    local okC, v = pcall(function() return Lobby[H("d2d223e122f43c16")](t, CTRL) end)
    sizes[#sizes + 1] = okC and tostring(v) or "?"
  end
  log("team sizes: JSOC " .. sizes[1] .. ", Guild " .. sizes[2])
end

local function setMap(map)
  setDvar(DV_MAP, map)
  setDvar("bcf6d292629632eb", map)
end

setMode = function(f)
  for _ = 1, 6 do
    local name = setGameType(f)
    if name then return name end
    BM.badGt[f.gt] = true
    log("gametype " .. f.gt .. " won't set in a private match; skipping it from now on")
    if not playable(f.pl) then
      local ids = {}
      for _, id in ipairs(QUICK_PLAY) do if BW_PLAYLISTS[id] and playable(BW_PLAYLISTS[id]) then ids[#ids + 1] = id end end
      if #ids == 0 then return end
      f.id = ids[math.random(#ids)]
      f.pl = BW_PLAYLISTS[f.id]
      log("switching to playlist " .. f.id .. " (" .. f.pl.name .. ")")
    end
    local e = pickEntry(f.pl)
    f.map, f.gt, f.asset = e[1], e[2], e[3]
    setMap(f.map)
  end
end

local LOBBY_STACK = { "0be991042123f73f7", "039cc1eaa62a04dc6", "0d0193ff2a7549dd9", "05bf324ba3f71422a" }
local PRIVATE_LOBBY = "0e23b61144b840fc3"
local USE_PRIVATE_MENU = false
local FILTER_MENU = "adc90e837426216a"

local function privateLobbyUp()
  return BM.privateUp == true
end

local VOTE_TIME = 20
local K_GET_MAP_NAME = "43bb743c01674954"
local K_LOBBY_MAP_NAME = "a781132808ca573a"
local K_MAP_IMAGE = "540686b6aa3667cc"

local MODE_NAMES = {
  tdm = "TEAM DEATHMATCH", hardpoint = "HARDPOINT", kill_confirmed = "KILL CONFIRMED", dom = "DOMINATION",
  sd = "SEARCH AND DESTROY", ffa = "FREE-FOR-ALL", sabotage_attack = "OVERLOAD", gun_game = "GUN GAME",
  sharpshooter = "SHARPSHOOTER", sticks_and_stones = "STICKS AND STONES", oitc = "ONE IN THE CHAMBER",
  prop_hunt = "PROP HUNT", landgrab = "TAKEOVER", gunfight = "GUNFIGHT", hvt = "KILL ORDER", infected = "INFECTED",
  domination = "DOMINATION", faceoff = "", fo = "",
  war_vint = "CLASSIC TEAM DEATHMATCH", dom_vint = "CLASSIC DOMINATION", koth_vint = "CLASSIC HARDPOINT",
  conf_vint = "CLASSIC KILL CONFIRMED",
  ctdm_dom = "OVERDRIVE DOMINATION", ffa_ctdm = "FFA OVERDRIVE", freeze = "FREEZE TAG", arena_melee = "KNIFE FIGHT",
  koth_horde = "HORDEPOINT", free_run_evo = "FREERUN: DESCENT",
  fo_ctdm = "FACE OFF OVERDRIVE", fo_war_ah = "AIM HIGH TEAM DEATHMATCH", fo_dom_ah = "AIM HIGH DOMINATION",
  fo_conf_ah = "AIM HIGH KILL CONFIRMED", fo_war_snipers = "SNIPERS ONLY TEAM DEATHMATCH",
  fo_dom_snipers = "SNIPERS ONLY DOMINATION", fo_conf_snipers = "SNIPERS ONLY KILL CONFIRMED",
}

local function modeName(gt)
  local short = gt:gsub("^p_gametype_sat_mp_", ""):gsub("^daisy_", "")
  local hc = short:find("_hc", 1, true) ~= nil
  local base = short:gsub("_hc", ""):gsub("_10v10", ""):gsub("_faceoff", ""):gsub("_fo$", "")
  local name = MODE_NAMES[base] or base:gsub("_", " "):upper()
  return (hc and "HARDCORE " or "") .. name
end

local MAP_NAMES = { mp_sat_enigma = "FATE", mp_sat_sm_hospital = "PARANOIA" }

local function mapDisplayName(map)
  local ok, v = pcall(function() return MapInfo[H("5c034961620dbc3c")](map) end)
  if not (ok and type(v) == "string") then return end
  v = v:gsub("%c", ""):gsub("%^%w", ""):match("^%s*(.-)%s*$")
  if v ~= "" and v ~= map then return v end
end

local function mapName(map)
  if MAP_NAMES[map] then return MAP_NAMES[map] end
  local shown = mapDisplayName(map)
  if shown then return shown:upper() end
  for _, try in ipairs({ { "MapInfo", K_GET_MAP_NAME }, { "MP", K_LOBBY_MAP_NAME } }) do
    local v = callKey(try[1], try[2], map)
    if type(v) == "string" and v ~= "" and v ~= map then return v:upper() end
  end
  BM.mapFallback = BM.mapFallback or {}
  if not BM.mapFallback[map] then BM.mapFallback[map] = true; log("map name lookup failed for " .. map .. "; using its id") end
  return (map:gsub("^mp_sat_", ""):gsub("^co_", ""):gsub("^rm_", ""):gsub("^sm_", ""):gsub("_skr$", ""):gsub("_", " "):upper())
end

local function call(e, names, ...)
  for _, n in ipairs(names) do
    local okF, fn = pcall(function() return e[n] end)
    if okF and type(fn) == "function" then
      local ok, err = pcall(fn, e, ...)
      if ok then return n end
      if not BM.callErr[n] then BM.callErr[n] = true; log("vote ui: " .. n .. " failed: " .. tostring(err)) end
    end
  end
  local key = table.concat(names, "/")
  if not BM.callErr[key] then BM.callErr[key] = true; log("vote ui: none of " .. key .. " worked") end
end

local function place(e, l, t, w, h)
  local s = tonumber(rawget(_G, "_1080p")) or 1
  if call(e, { "SetAnchorsAndPosition" }, 0, 1, 0, 1, l * s, (l + w) * s, t * s, (t + h) * s) then return end
  call(e, { "SetLeft" }, l * s); call(e, { "SetRight" }, (l + w) * s)
  call(e, { "SetTop" }, t * s); call(e, { "SetBottom" }, (t + h) * s)
end

local function setText(e, s)
  if e then call(e, { "setText", "SetText" }, s, 0) end
end

local function voteModule()
  if BM.voteMod then return BM.voteMod end
  local mods = rawget(_G, "modules")
  if type(mods) ~= "table" then return end
  for _, m in pairs(mods) do
    if type(m) == "table" and type(rawget(m, "LobbyMapVoteEntry")) == "function" then BM.voteMod = m; return m end
  end
end

local function pickVoteOptions(f)
  local opts, seen, byMode = {}, {}, true
  local first = split(f.pl.e[1])[1]
  for _, e in ipairs(f.pl.e) do if split(e)[1] ~= first then byMode = false end end
  local k = byMode and 2 or 1
  for _ = 1, 40 do
    if #opts == 2 then break end
    local e = pickEntry(f.pl)
    if not seen[e[k]] then seen[e[k]] = true; opts[#opts + 1] = { map = e[1], gt = e[2], asset = e[3] } end
  end
  if #opts < 2 then opts[2] = opts[1] end
  opts[3] = { random = true }
  opts.byMode = byMode
  return opts
end

local LI_ID = "68515b7cf9640127"
local LI_PARTS = {
  frame = "8f3fc81dfceb7d35", list = "7214997f83f34938", plateBack = "e6afb8dde1bef9c4",
  plate = "213d65d51a06d46a", status = "be4d2a0adc166919", icon1 = "4433962cf6e36f62",
  icon2 = "8f44c8473bded5e", header = "3a506cb501761960", line = "4b192492aedc9d82",
}

local function rawId(e)
  local ok, id = pcall(function() return e.id end)
  local s = tostring(ok and id)
  return s:match("(%x+)$") or s
end

local function rectOf(e)
  local ok, a, b, c, d = pcall(function() return e:GetUnitsRect() end)
  if ok and type(a) == "number" then return { a, b, c, d } end
end

local function alphaOf(e)
  local ok, a = pcall(function() return e:GetAlpha() end)
  return ok and tonumber(a) or 1
end

local function childrenOf(e)
  local ok, list = pcall(function() return e:getAllChildren() end)
  return ok and type(list) == "table" and list or {}
end

local function attached(e)
  local root = LUI and LUI.primaryRoot
  for _ = 1, 40 do
    if not e then return false end
    if e == root then return true end
    local ok, par = pcall(function() return e:getParent() end)
    e = ok and par or nil
  end
  return false
end

local function findLobbyInfo()
  if BM.lobbyInfo and attached(BM.lobbyInfo) then return BM.lobbyInfo end
  BM.lobbyInfo = nil
  local root = LUI and LUI.primaryRoot
  if not root then return end
  local queue, n = { root }, 0
  while #queue > 0 and n < 4000 do
    local e = table.remove(queue, 1)
    n = n + 1
    if rawId(e):find(LI_ID, 1, true) then BM.lobbyInfo = e; return e end
    for _, c in ipairs(childrenOf(e)) do queue[#queue + 1] = c end
  end
end

local function placeIn(e, pr, r)
  place(e, r[1] - pr[1], r[2] - pr[2], r[3] - r[1], r[4] - r[2])
end

local function setImageFor(el, map)
  local img = callKey("MP", K_MAP_IMAGE, map)
  if img == nil or img == "ui_shared_transparent" then img = "sat_loading_mp_" .. map:gsub("^mp_sat_", "") .. "_bg" end
  if img == nil or not el then return end
  local mat = img
  if type(img) == "string" and type(rawget(_G, "RegisterMaterial")) == "function" then mat = RegisterMaterial(img) end
  call(el, { "setImage", "SetImage" }, mat, 0)
  call(el, { "SetAlpha" }, 1, 0)
end

local function fillRow(row, o, byMode)
  if o.random then
    setText(row.MapName, "CLASSIFIED")
    setText(row.GameType, byMode and "RANDOM MODE" or "RANDOM MAP")
    if byMode then
      local found, queue = {}, { { row, 0 } }
      while #queue > 0 and #found < 30 do
        local e, d = unpack(table.remove(queue, 1))
        for _, n in ipairs({ "getText", "GetText" }) do
          local ok, t = pcall(function() return e[n](e) end)
          if ok and type(t) == "string" then
            found[#found + 1] = rawId(e):sub(-6) .. "=" .. t:sub(1, 20)
            if t:upper():find("RANDOM", 1, true) then setText(e, "RANDOM MODE") end
            break
          end
        end
        if d < 4 then for _, c in ipairs(childrenOf(e)) do queue[#queue + 1] = { c, d + 1 } end end
      end
      log("classified row texts: " .. table.concat(found, " "))
    end
    if row.MapImage then call(row.MapImage, { "SetAlpha" }, 0, 0) end
  else
    setText(row.MapName, o.name)
    setText(row.GameType, o.mode)
    setImageFor(row.MapImage, o.map)
  end
  setText(row.VoteCount, "0")
  call(row, { "SetHandleMouse" }, true)
end

local function restoreLobbyInfo()
  local s = BM.liSaved
  BM.liSaved = nil
  if not s then return end
  for _, it in pairs(s.items) do
    if it.rect then placeIn(it.e, s.rect, it.rect) end
    call(it.e, { "SetAlpha" }, it.alpha, 0)
  end
  for _, el in ipairs(s.added) do call(el, { "RemoveFromParent", "closeTree" }) end
end

local function removeVotePanel()
  pcall(restoreLobbyInfo)
  local p = BM.votePanel
  BM.votePanel = nil
  if p then call(p, { "RemoveFromParent", "closeTree" }) end
end

local function addStrip(parent, pr, v, r)
  local added = {}
  local okB, back = pcall(function() return LUI.UIImage.new() end)
  if okB and back then
    call(parent, { "addElement" }, back)
    placeIn(back, pr, r)
    call(back, { "SetRGBFromInt" }, 0x9fb7bd, 0)
    call(back, { "SetAlpha" }, 0.85, 0)
    added[#added + 1] = back
  end
  local okT, header = pcall(function() return LUI.UIText.new() end)
  if okT and header then
    call(parent, { "addElement" }, header)
    placeIn(header, pr, { r[1] + 10, r[2] + 5, r[3] - 80, r[4] - 3 })
    call(header, { "SetRGBFromInt" }, 0x0b1418, 0)
    v.header = header
    added[#added + 1] = header
  end
  local okV, votes = pcall(function() return LUI.UIText.new() end)
  if okV and votes then
    call(parent, { "addElement" }, votes)
    placeIn(votes, pr, { r[3] - 72, r[2] + 5, r[3] - 8, r[4] - 3 })
    call(votes, { "SetRGBFromInt" }, 0x0b1418, 0)
    setText(votes, "VOTES")
    added[#added + 1] = votes
  end
  return added
end

local function buildNativeVote(v)
  removeVotePanel()
  local li = findLobbyInfo()
  local liRect = li and rectOf(li)
  if not liRect then
    if not v.needUi then log("vote ui: lobby info box not found") end
    return false
  end
  local parts = {}
  for _, c in ipairs(childrenOf(li)) do
    local id = rawId(c)
    for name, hex in pairs(LI_PARTS) do if id:find(hex, 1, true) then parts[name] = c end end
  end
  for _, need in ipairs({ "frame", "list", "header", "plate" }) do
    if not parts[need] then log("vote ui: lobby info part " .. need .. " missing"); return false end
  end
  local rows = childrenOf(parts.list)
  if #rows < 3 then log("vote ui: only " .. #rows .. " native vote rows"); return false end
  local s = { rect = liRect, items = {}, added = {} }
  for name, e in pairs(parts) do s.items[name] = { e = e, rect = rectOf(e), alpha = alphaOf(e) } end
  BM.liSaved = s
  local R = function(name) return s.items[name] and s.items[name].rect end
  local r1, r2 = rectOf(rows[1]), rectOf(rows[2])
  local rowH, pitch = r1[4] - r1[2], r2[2] - r1[2]
  local plate, list, header, frame = R("plate"), R("list"), R("header"), R("frame")
  local listTop = plate[4] - (rowH + 2 * pitch)
  local strip = { list[1], listTop - 32, list[3], listTop - 6 }
  local dy = header[2] - (strip[2] - 8 - ((R("line") or { 0, header[2] + 34 })[2] - header[2]))
  placeIn(parts.list, liRect, { list[1], listTop, list[3], listTop + (list[4] - list[2]) })
  placeIn(parts.header, liRect, { header[1], header[2] - dy, header[3], header[4] - dy })
  if parts.line then local r = R("line"); placeIn(parts.line, liRect, { r[1], r[2] - dy, r[3], r[4] - dy }) end
  placeIn(parts.frame, liRect, { frame[1], frame[2] - dy, frame[3], frame[4] })
  call(parts.list, { "SetAlpha" }, 1, 0)
  for _, name in ipairs({ "plate", "plateBack", "status", "icon1", "icon2" }) do
    if parts[name] then call(parts[name], { "SetAlpha" }, 0, 0) end
  end
  s.added = addStrip(li, liRect, v, strip)
  s.li, s.parts, s.inner = li, parts, { list[1], strip[2], list[3], plate[4] }
  v.rows = {}
  for i = 1, 3 do
    call(rows[i], { "SetAlpha" }, 1, 0)
    call(rows[i], { "SetHandleMouse" }, true)
    fillRow(rows[i], v.opts[i], v.opts.byMode)
    v.rows[i] = rows[i]
  end
  local nr = rectOf(parts.list)
  log("vote ui: native box, rows " .. rowH .. "/" .. pitch .. ", moved up " .. dy .. ", list now at "
    .. (nr and (nr[2] .. "-" .. nr[4]) or "?"))
  return true
end

local function addText(parent, pr, r, text, color)
  local ok, t = pcall(function() return LUI.UIText.new() end)
  if not ok or not t then return end
  call(parent, { "addElement" }, t)
  placeIn(t, pr, r)
  call(t, { "SetRGBFromInt" }, color, 0)
  setText(t, text)
  return t
end

local function showWinnerInBox(f)
  local s = BM.liSaved
  if not (s and s.li and s.inner) then return false end
  for _, el in ipairs(s.added) do call(el, { "RemoveFromParent", "closeTree" }) end
  s.added = {}
  call(s.parts.list, { "SetAlpha" }, 0, 0)
  local li, pr, r = s.li, s.rect, s.inner
  local plateBottom = r[2] + 74
  local okB, back = pcall(function() return LUI.UIImage.new() end)
  if okB and back then
    call(li, { "addElement" }, back)
    placeIn(back, pr, { r[1], r[2], r[3], plateBottom })
    call(back, { "SetRGBFromInt" }, 0x9fb7bd, 0)
    call(back, { "SetAlpha" }, 0.85, 0)
    s.added[#s.added + 1] = back
  end
  local dark = 0x0b1418
  for _, t in ipairs({
    addText(li, pr, { r[1] + 12, r[2] + 6, r[3] - 12, r[2] + 23 }, "MATCH IS ABOUT TO BEGIN...", dark),
    addText(li, pr, { r[1] + 12, r[2] + 25, r[3] - 12, r[2] + 53 }, mapName(f.map), dark),
    addText(li, pr, { r[1] + 12, r[2] + 54, r[3] - 12, r[2] + 70 }, modeName(f.gt), dark),
  }) do s.added[#s.added + 1] = t end
  local okI, img = pcall(function() return LUI.UIImage.new() end)
  if okI and img then
    call(li, { "addElement" }, img)
    placeIn(img, pr, { r[1], plateBottom + 8, r[3], r[4] })
    setImageFor(img, f.map)
    s.added[#s.added + 1] = img
  end
  s.hidden, s.restore = false, nil
  log("lobby info: winner shown in the grown box")
  return true
end

local PLAY_PAGE = "fa33f32901703730"

local function inPlayPage(e)
  local box = BM.liSaved and BM.liSaved.li
  for _ = 1, 40 do
    if not e then return false end
    if e == box or rawId(e):find(PLAY_PAGE, 1, true) then return true end
    local ok, p = pcall(function() return e:getParent() end)
    e = ok and p or nil
  end
  return false
end

local function lobbyActive()
  local root = LUI and LUI.primaryRoot
  local ok, f = pcall(function() return root:getFirstInFocus() end)
  if not (ok and f) then return true end
  return inPlayPage(f)
end

BM.lobbyActive = lobbyActive

local function syncVoteVisibility()
  local s = BM.liSaved
  if not (s and s.parts and s.parts.header) then return end
  local hidden = not lobbyActive()
  if hidden == (s.hidden or false) then return end
  s.hidden = hidden
  local ours = { s.parts.list }
  for _, el in ipairs(s.added or {}) do ours[#ours + 1] = el end
  if hidden then
    s.restore = {}
    for _, el in ipairs(ours) do s.restore[#s.restore + 1] = { el, alphaOf(el) }; call(el, { "SetAlpha" }, 0, 0) end
  else
    for _, it in ipairs(s.restore or {}) do call(it[1], { "SetAlpha" }, it[2], 0) end
    s.restore = nil
  end
  log("lobby info: vote box " .. (hidden and "hidden (another menu is up)" or "shown again"))
end
BM.syncVoteVisibility = syncVoteVisibility

local function showWinnerOnPlate(f)
  if showWinnerInBox(f) then return end
  restoreLobbyInfo()
  local li = findLobbyInfo()
  if not li then return end
  for _, c in ipairs(childrenOf(li)) do
    if rawId(c):find(LI_PARTS.plate, 1, true) then
      local okN, n = pcall(function() return c.MapName end)
      if okN and n then setText(n, mapName(f.map)); call(n, { "SetAlpha" }, 1, 0) end
      local okG, g = pcall(function() return c.GameType end)
      if okG and g then setText(g, modeName(f.gt)); call(g, { "SetAlpha" }, 1, 0) end
      local okM, m = pcall(function() return c.MapImage end)
      if okM and m then setImageFor(m, f.map) end
      log("lobby info: winner shown on the plate")
      return
    end
  end
end

local function buildVotePanel(v)
  local root = LUI and LUI.primaryRoot
  local m = voteModule()
  if not root or not m then log("vote ui: no root or no LobbyMapVoteEntry module"); return end
  local okP, panel = pcall(function() return LUI.UIElement.new() end)
  if not okP or panel == nil then log("vote ui: UIElement.new failed: " .. tostring(panel)); return end
  place(panel, 0, 0, 1920, 1080)
  call(root, { "addElement" }, panel)
  BM.votePanel = panel
  local L0, W, HH, RH, GAP = 100, 392, 26, 76, 5
  local T0 = 845 - (HH + GAP + 3 * RH + 2 * GAP)
  addStrip(panel, { 0, 0, 1920, 1080 }, v, { L0, T0, L0 + W, T0 + HH })
  v.rows = {}
  for i, o in ipairs(v.opts) do
    local okE, row = pcall(m.LobbyMapVoteEntry, panel, { controllerIndex = CTRL })
    if okE and row then
      place(row, L0, T0 + HH + GAP + (i - 1) * (RH + GAP), W, RH)
      call(panel, { "addElement" }, row)
      fillRow(row, o, v.opts.byMode)
      v.rows[i] = row
    else
      log("vote ui: row " .. i .. " failed: " .. tostring(row))
    end
  end
end

local EV_MOUSE_ENTER = "1e4193a8fed4ece2"
local EV_MOUSE_LEAVE = "6791d5ba5dddfd6b"
local EV_GAIN_FOCUS = "b0a3c7cac3e03af5"
local EV_LOSE_FOCUS = "4d1c5e597aae67d3"
local EV_SET_FOCUS = "60b58af5345f2c1c"
local EV_BUTTON_OVER = "51573f49a6333a48"

local function sendEvents(e, names)
  if not e then return end
  local results = {}
  for _, hex in ipairs(names) do
    local ok, err = pcall(function()
      e:processEvent({ name = H(hex), controller = CTRL, controllerIndex = CTRL, focusType = 1,
        canGetFocus = true, immediate = true, isDispatchToParent = true })
    end)
    results[#results + 1] = ok and "ok" or tostring(err):sub(1, 40)
  end
  return table.concat(results, ",")
end

local function focusOn(e) return sendEvents(e, { EV_MOUSE_ENTER, EV_GAIN_FOCUS, EV_BUTTON_OVER }) end
local function focusOff(e) return sendEvents(e, { EV_MOUSE_LEAVE, EV_LOSE_FOCUS }) end

local function highlightRows(v)
  local row = v.rows and v.rows[v.sel]
  if not row or v.focused == row then return end
  local off = focusOff(v.focused or v.prevFocus)
  v.focused = row
  local on = focusOn(row)
  for i, r in pairs(v.rows) do call(r, { "SetAlpha" }, i == v.sel and 1 or 0.7, 0) end
  if not v.focusLogged then v.focusLogged = true; log("map vote: focus off " .. tostring(off) .. " on " .. tostring(on)) end
end

local function currentFocus()
  local root = LUI and LUI.primaryRoot
  if not root then return end
  local ok, e = pcall(function() return root:getFirstInFocus() end)
  if ok then return e end
end

local function castVote(v, i)
  if v.winner or not v.opts[i] then return end
  if v.myVote then v.votes[v.myVote] = v.votes[v.myVote] - 1 end
  v.myVote, v.sel = i, i
  v.votes[i] = v.votes[i] + 1
  highlightRows(v)
  for j, row in pairs(v.rows or {}) do setText(row.VoteCount, tostring(v.votes[j])) end
  log("map vote: you voted for " .. i)
end

local VOTE_KEYS = { ["1"] = 1, ["2"] = 2, ["3"] = 3 }
local CONFIRM_KEYS = { ENTER = true, KP_ENTER = true, SPACE = true, BUTTON_A = true }

local function voteInput(self, ev)
  local f = BM.flow
  local v = f and f.vote
  if not v or v.winner then return end
  if ev.name ~= nil and tostring(ev.name):find(EV_GAIN_FOCUS:sub(1, 15), 1, true) then
    for i, row in pairs(v.rows or {}) do
      if self == row then v.sel = i; highlightRows(v) end
    end
    return
  end
  if ev ~= BM.laEvt then BM.laEvt, BM.laVal = ev, (not BM.lobbyActive) or BM.lobbyActive() end
  if not BM.laVal then return end
  if ev.key == "MOUSE1" then
    if ev.down == true then
      for i, row in pairs(v.rows or {}) do
        if self == row then castVote(v, i); return true end
      end
    end
    return
  end
  if ev.button == "left" and ev.key == nil and type(ev.x) == "number" and type(ev.y) == "number" and ev ~= BM.lastVoteEvt then
    BM.lastVoteEvt = ev
    for i, row in pairs(v.rows or {}) do
      local r = rectOf(row)
      if r and ev.x >= r[1] and ev.x <= r[3] and ev.y >= r[2] and ev.y <= r[4] then
        if v.myVote ~= i then castVote(v, i) end
        return true
      end
    end
    if not v.clickLogged then
      v.clickLogged = true
      local r = v.rows and v.rows[1] and rectOf(v.rows[1])
      log("map vote: click at " .. ev.x .. "," .. ev.y .. " outside the rows (row 1 at "
        .. (r and table.concat(r, ",") or "?") .. ")")
    end
    return
  end
  if ev.qualifier == nil or ev.down == nil then return end
  local key, button = tostring(ev.key), tostring(ev.button)
  local isUp, isDown = button == "up", button == "down"
  local direct, confirm = VOTE_KEYS[key], CONFIRM_KEYS[key] or button == "primary"
  if not (isUp or isDown or direct or confirm) then return end
  if ev ~= BM.lastVoteEvt and ev.down == true then
    BM.lastVoteEvt = ev
    if direct then castVote(v, direct)
    elseif confirm then castVote(v, v.sel or 1)
    else
      v.sel = ((v.sel or 1) - 1 + (isDown and 1 or -1)) % 3 + 1
      highlightRows(v)
    end
  end
  return true
end

local EV_BUTTON_ACTION = "7eefe998522ec8"
local PRIVATE_TILE = { "e005326e765debe5", "d5bc0e494081436f" }
local OPEN_PRIVATE = "8d6c500994a5cc9a"

local function textsOf(e)
  local out, queue = {}, { { e, 0 } }
  while #queue > 0 and #out < 16 do
    local x, d = unpack(table.remove(queue, 1))
    for _, n in ipairs({ "getText", "GetText" }) do
      local ok, t = pcall(function() return x[n](x) end)
      if ok and type(t) == "string" and t ~= "" then out[#out + 1] = t:upper(); break end
    end
    if d < 3 then for _, c in ipairs(childrenOf(x)) do queue[#queue + 1] = { c, d + 1 } end end
  end
  return table.concat(out, "|")
end

local function isPrivateTile(e)
  local id, hit = rawId(e), false
  for _, h in ipairs(PRIVATE_TILE) do if id:find(h, 1, true) then hit = true end end
  if not hit then return false end
  local t = textsOf(e)
  return t:find("PRIVATE MATCH", 1, true) ~= nil and not t:find("QUICK PLAY", 1, true)
end

local FIND_MENU = "60097c664034fd52"
local PLAYLIST_TILES = {
  { "STANDARD MOSHPIT", 446 }, { "TAKEOVER", 488 }, { "#X473776A7F", 475 },
  { "PARANOIA 24", 467 }, { "INFECTED", 475 },
  { "#X47261E7AA", TEST_ID }, { "SPECIAL MAYHEM", TEST_ID }, { TEST_NAME:upper(), TEST_ID },
  { "VAULT TOWN", CLASSIC_ID }, { "BLACK OPS CLASSIC", CLASSIC_ID },
}
local HASH_LABELS = { { "#X47261E7AA", TEST_NAME }, { "#X473776A7F", "Infected" }, { "VAULT TOWN", "Black Ops Classic" } }
local TILE_BY_NAME = {
  prophunt = 389, sharpshooter = 436, gungame = 435, sticksandstones = 440, oneinthechamber = 434,
  gunfight = 93, paranoia247 = 467, hcparanoia247 = 505, paranoia247hc = 505, paranoia247hardcore = 505,
}
local PLAYLIST_CATEGORY = {}
for cat, ids in pairs({ [1] = { 446, 488, 476, 475, 484, 467 }, [3] = { 433, 505, 556, 418, 84, 89, 86, 87, 428, 88, 90 },
  [4] = { 389, 436, 435, 440, 434, 93 } }) do
  for _, id in ipairs(ids) do PLAYLIST_CATEGORY[id] = cat end
end
PLAYLIST_CATEGORY[CLASSIC_ID], PLAYLIST_CATEGORY[TEST_ID] = 1, 1
local TILE_NAMES = { [TEST_ID] = TEST_NAME:upper(), [475] = "INFECTED" }

local CACHE_NAMES = { [476] = TEST_NAME, [475] = "Infected", [484] = "Black Ops Classic" }
local function renamePlaylistCache()
  local t = now()
  if t < (BM.cacheNamesAt or 0) then return end
  BM.cacheNamesAt = t + 1
  local PU = rawget(_G, "PlaylistUtils")
  local cache = type(PU) == "table" and rawget(PU, "PLAYLIST_DATASOURCE_BY_ID_CACHE")
  if type(cache) ~= "table" then return end
  BM.cacheNamed, BM.cacheNote = BM.cacheNamed or {}, BM.cacheNote or {}
  for id, want in pairs(CACHE_NAMES) do
    local ds = cache[id]
    local function note(key, msg) if not BM.cacheNote[key] then BM.cacheNote[key] = true; log("playlist names: " .. id .. " " .. msg) end end
    local v = type(ds) == "table" and ds.name
    if type(v) == "string" then
      if v ~= want then ds.name = want end
    elseif v then
      local ok, cur = pcall(function() return v:GetValue(CTRL) end)
      if ok and cur ~= want then
        if BM.cacheNamed[id] then note("back" .. id, "name set back to '" .. tostring(cur):gsub("%c", "") .. "'") end
        pcall(function() v:SetValue(CTRL, want) end)
      end
      v = ok and cur or v
    end
    if v and not BM.cacheNamed[id] then
      BM.cacheNamed[id] = true
      log("playlist names: " .. id .. " name (" .. type(ds.name) .. ") '" .. tostring(v):gsub("%c", "") .. "' -> " .. want)
    end
  end
end

local function renameText(text)
  if type(text) ~= "string" or #text > 48 then return text end
  local c = BM.renameCache and BM.renameCache[text]
  if c == nil then
    if not BM.renameCache or BM.renameCount > 400 then BM.renameCache, BM.renameCount = {}, 0 end
    local up = text:gsub("%c", ""):upper()
    c = false
    for _, h in ipairs(HASH_LABELS) do if up:sub(1, #h[1]) == h[1] then c = text:match("^%c*") .. h[2] end end
    BM.renameCache[text], BM.renameCount = c, BM.renameCount + 1
  end
  return c or text
end

local function relabelTiles()
  local t = now()
  if not BM.findAt or t < BM.findAt then return end
  BM.findAt = t + 1
  if BM.findMenu and not attached(BM.findMenu) then
    BM.findMenu, BM.findTries = nil, 0
    if not BM.inFilter then BM.findAt = nil; return end
  end
  if not BM.findMenu then
    local parent = BM.findParent and attached(BM.findParent) and BM.findParent
    if parent then
      for _, c in ipairs(childrenOf(parent)) do if rawId(c):find(FIND_MENU, 1, true) then BM.findMenu = c end end
    end
    if not BM.findMenu and t >= (BM.fullSearchAt or 0) then
      BM.fullSearchAt = t + (parent and 3 or 1)
      local queue, n = { LUI.primaryRoot }, 0
      while #queue > 0 and n < 4000 do
        local e = table.remove(queue, 1)
        n = n + 1
        if rawId(e):find(FIND_MENU, 1, true) then BM.findMenu = e; break end
        for _, c in ipairs(childrenOf(e)) do queue[#queue + 1] = c end
      end
      BM.findTries = (BM.findTries or 0) + 1
    end
    if not BM.findMenu then
      if (BM.findTries or 0) >= 5 and not BM.inFilter then BM.findAt = nil else BM.findAt = t + 0.2 end
      return
    end
    local ok, par = pcall(function() return BM.findMenu:getParent() end)
    BM.findParent = ok and par or nil
    BM.inFilter, BM.findSince, BM.findRenamed = nil, t, nil
  end
  local queue, n = { { BM.findMenu, 0 } }, 0
  while #queue > 0 and n < 800 do
    local x, d = unpack(table.remove(queue, 1))
    n = n + 1
    local ok, tx = pcall(function() return x:getText() end)
    if ok and type(tx) == "string" and tx ~= "" then
      local out = renameText(tx)
      if out ~= tx then
        BM.renameLogs = (BM.renameLogs or 0) + 1
        if BM.renameLogs <= 6 then log("tile labels: '" .. tx:gsub("%c", "") .. "' renamed " .. string.format("%.2f", t - BM.findSince) .. " s after the menu was found") end
        BM.findRenamed = true
        setText(x, out)
      end
    end
    if d < 8 then for _, c in ipairs(childrenOf(x)) do queue[#queue + 1] = { c, d + 1 } end end
  end
  if not BM.findRenamed and t < BM.findSince + 3 then BM.findAt = t + 0.2 end
end

local function inFindMenu(e)
  for _ = 1, 40 do
    if not e then return false end
    if rawId(e):find(FIND_MENU, 1, true) then return true end
    local ok, p = pcall(function() return e:getParent() end)
    e = ok and p or nil
  end
  return false
end

local function playlistTile(e)
  local id = rawId(e)
  local hit = id:match("^%d+$") ~= nil
  for _, h in ipairs(PRIVATE_TILE) do if id:find(h, 1, true) then hit = true end end
  if not hit then return nil end
  local found, foundLabel
  for t in (textsOf(e) .. "|"):gmatch("([^|]*)|") do
    local label, pid = t:gsub("%c", ""):match("^%s*(.-)%s*$"), nil
    if label == "QUICK PLAY" or label == "PRIVATE MATCH" then return nil end
    for _, pt in ipairs(PLAYLIST_TILES) do
      if label:sub(1, #pt[1]) == pt[1] and BW_PLAYLISTS[pt[2]] then pid = pt[2] end
    end
    if not pid and #label >= 3 then
      local key = label:lower():gsub("[^%w]", ""):gsub("^hardcore", "hc")
      pid = TILE_BY_NAME[key] or QP_BY_NAME[key] or (BM.playlistByName and BM.playlistByName(key))
      if pid and not BW_PLAYLISTS[pid] then pid = nil end
    end
    if pid then
      if found and found ~= pid then return nil end
      found, foundLabel = pid, label
    end
  end
  if found and inFindMenu(e) then return found, TILE_NAMES[found] or foundLabel end
end

local function focusedTile(grid)
  local queue = { { grid, 0 } }
  while #queue > 0 do
    local x, d = unpack(table.remove(queue, 1))
    if x ~= grid and rawId(x):match("^%d+$") then
      local ok, r = pcall(function() return x:isInFocus() end)
      if ok and r then return x end
    elseif d < 3 then
      for _, c in ipairs(childrenOf(x)) do queue[#queue + 1] = { c, d + 1 } end
    end
  end
  return grid
end

local function pressHook(self, ev)
  if ev.key == "MOUSE1" and ev.down == true and ev.inside == true then
    if ev ~= BM.pressEvt then BM.pressEvt, BM.pressN = ev, 0 end
    if BM.pressN == -1 then return true end
    if isPrivateTile(self) then
      BM.pressN = -1
      log("Private Match clicked; opening the private match lobby")
      BM.openPrivate = true
      return true
    end
    local id, name = playlistTile(self)
    if id then
      BM.pressN = -1
      log("playlist tile " .. id .. " clicked")
      BM.openPlaylist, BM.tileName = id, name
      return true
    end
  elseif ev.button == "primary" and ev.down == true and ev.qualifier ~= nil then
    if ev == BM.pressEvt then return BM.pressSwallow end
    BM.pressEvt, BM.pressSwallow = ev, nil
    local root = LUI and LUI.primaryRoot
    local ok, f = pcall(function() return root:getFirstInFocus() end)
    local okP, p = pcall(function() return f:getParent() end)
    if ok and f and (isPrivateTile(f) or (okP and p and isPrivateTile(p))) then
      log("Private Match selected; opening the private match lobby")
      BM.openPrivate, BM.pressSwallow = true, true
      return true
    end
    if ok and f then
      local id, name = playlistTile(f)
      if not id and okP and p then id, name = playlistTile(p) end
      if not id then id, name = playlistTile(focusedTile(f)) end
      if id then
        log("playlist tile " .. id .. " selected")
        BM.openPlaylist, BM.pressSwallow, BM.tileName = id, true, name
        return true
      end
    end
  end
end

local function classifyEvent(ev)
  local k = {}
  if ev.name ~= nil then
    local n = tostring(ev.name)
    k.btn = n:find(EV_BUTTON_ACTION, 1, true) ~= nil
    k.vote = n:find(EV_GAIN_FOCUS:sub(1, 15), 1, true) ~= nil
  end
  if ev.key == "MOUSE1" or ev.qualifier ~= nil or ev.button == "left" then k.press, k.vote = true, true end
  return k
end

local function wrapProcess(tbl, label)
  local n = 0
  for _, name in ipairs({ "processEvent", "processEventNoDispatch" }) do
    local orig = rawget(tbl, name)
    if type(orig) == "function" and not BM.wrappedFns[orig] then
      local wrapped = function(self, event, ...)
        if type(event) == "table" then
          if event ~= BM.cEvt then BM.cEvt, BM.cKind = event, classifyEvent(event) end
          local k = BM.cKind
          if k.btn and event ~= BM.lastBtnEvt then
            BM.lastBtnEvt = event
            if not BM.flow and isPrivateTile(self) then
              log("Private Match pressed; opening the private match lobby")
              BM.openPrivate = true
              return true
            end
          end
          if k.press and not BM.flow then
            local ok, swallow = pcall(pressHook, self, event)
            if ok and swallow then return true end
          end
          if k.vote and BM.flow and BM.flow.vote then
            local ok, swallow = pcall(voteInput, self, event)
            if ok and swallow then return true end
          end
        end
        return orig(self, event, ...)
      end
      BM.wrappedFns[wrapped] = true
      tbl[name] = wrapped
      n = n + 1
    end
  end
  return n
end

local function hookVoteInput()
  BM.wrappedFns = BM.wrappedFns or {}
  local total, seen = 0, {}
  local function scan(t, label, depth)
    if type(t) ~= "table" or seen[t] then return end
    seen[t] = true
    total = total + wrapProcess(t, label)
    if depth <= 0 then return end
    for k, v in pairs(t) do
      if type(k) == "string" and type(v) == "table" and k ~= "_G" and k ~= "__botmm" then scan(v, label .. "." .. k, depth - 1) end
    end
  end
  scan(rawget(_G, "LUI"), "LUI", 2)
  for k, v in pairs(_G) do
    if type(k) == "string" and type(v) == "table" and k ~= "_G" and k ~= "LUI" and k ~= "__botmm" then scan(v, k, 1) end
  end
  if total > 0 then log("vote input: wrapped " .. total .. " processEvent functions") end
end

local function startVote(f)
  pcall(hookVoteInput)
  local v = { opts = pickVoteOptions(f), votes = { 0, 0, 0 }, start = now(), botVotes = {} }
  for _, o in ipairs(v.opts) do
    if not o.random then o.name, o.mode = mapName(o.map), modeName(o.gt) end
  end
  local bots = math.min(f.pl.size, 32) - 1
  for _ = 1, bots do
    local r = math.random()
    v.botVotes[#v.botVotes + 1] = { at = 1 + math.random() * (VOTE_TIME - 3), pick = r < 0.42 and 1 or r < 0.84 and 2 or 3 }
  end
  f.vote = v
  log((v.opts.byMode and "mode vote: " or "map vote: ") .. v.opts[1].map .. " " .. v.opts[1].gt .. " / "
    .. v.opts[2].map .. " " .. v.opts[2].gt .. " / random, " .. bots .. " bot votes")
  local ok, native = pcall(buildNativeVote, v)
  if not ok then log("vote ui error: " .. tostring(native)); pcall(restoreLobbyInfo) end
  if not (ok and native) then v.needUi = true; log("vote ui: waiting for the lobby info box") end
  v.prevFocus = currentFocus()
  v.sel = 1
  pcall(highlightRows, v)
end

local RIG_AT = 1.5

local function rigVotes(v)
  local m, moved = v.myVote, 0
  while true do
    local j
    for i = 1, 3 do if i ~= m and (not j or v.votes[i] > v.votes[j]) then j = i end end
    if not j or v.votes[j] < v.votes[m] or v.votes[j] == 0 then break end
    v.votes[j], v.votes[m], moved = v.votes[j] - 1, v.votes[m] + 1, moved + 1
  end
  if moved > 0 then log("map vote: " .. moved .. " bot(s) switched to your pick") end
end

local function updateVote(f)
  local v = f.vote
  if not v then return true end
  local t = now() - v.start
  if v.needUi and not v.winner and now() - (v.uiTry or 0) > 1 then
    v.uiTry = now()
    local ok, native = pcall(buildNativeVote, v)
    if ok and native then
      v.needUi, v.focused = false, nil
      pcall(highlightRows, v)
      for i, row in pairs(v.rows or {}) do setText(row.VoteCount, tostring(v.votes[i])) end
    elseif not ok then
      log("vote ui error: " .. tostring(native)); pcall(restoreLobbyInfo)
    end
  end
  for _, b in ipairs(v.botVotes) do
    if not b.done and t >= b.at then
      b.done = true
      if v.myVote and math.random() < 0.5 then b.pick = v.myVote end
      v.votes[b.pick] = v.votes[b.pick] + 1
    end
  end
  local left = math.max(0, VOTE_TIME - t)
  if v.myVote and not v.rigged and left <= RIG_AT then v.rigged = true; rigVotes(v) end
  pcall(function()
    setText(v.header, string.format("TIME REMAINING: %.1f", left))
    for i, row in pairs(v.rows or {}) do setText(row.VoteCount, tostring(v.votes[i])) end
  end)
  if left > 0 then return false end
  if not v.winner then
    local best, ties = -1, {}
    for i = 1, 3 do
      if v.votes[i] > best then best, ties = v.votes[i], { i } elseif v.votes[i] == best then ties[#ties + 1] = i end
    end
    v.winner = ties[math.random(#ties)]
    if v.myVote then rigVotes(v); v.winner = v.myVote end
    local o = v.opts[v.winner]
    if o.random then
      local k, a, b = 1, v.opts[1].map, v.opts[2].map
      if v.opts.byMode then k, a, b = 2, v.opts[1].gt, v.opts[2].gt end
      for _ = 1, 40 do
        local e = pickEntry(f.pl)
        o = { map = e[1], gt = e[2], asset = e[3] }
        if e[k] ~= a and e[k] ~= b then break end
      end
    end
    f.map, f.gt, f.asset = o.map, o.gt, o.asset
    log("map vote: votes " .. table.concat(v.votes, "/") .. ", winner " .. v.winner .. " -> " .. f.map .. " " .. f.gt)
    pcall(function()
      setText(v.header, "MATCH IS ABOUT TO BEGIN...")
      for i, row in pairs(v.rows or {}) do call(row, { "SetAlpha" }, i == v.winner and 1 or 0.35, 0) end
      focusOff(v.focused)
      if v.prevFocus and #childrenOf(v.prevFocus) <= 3 then sendEvents(v.prevFocus, { EV_GAIN_FOCUS, EV_BUTTON_OVER }) end
      local row = v.rows and v.rows[v.winner]
      if row and v.opts[v.winner].random then setText(row.MapName, mapName(f.map)); setText(row.GameType, modeName(f.gt)) end
    end)
  end
  return true
end

local endFlow
local STEPS = {
  { name = "create private party", after = 1.5, notRolling = true, run = function(f)
      BM.swallowUntil = nil
      BM.setLobbyOwner(true)
      if f.coop > 1 then BM.privateUp = true; log("co-op: no private match, Kronos's party lobby instead"); return end
      exec("xstopmatchmaking")
      exec("xsetupprivatematchparty")
      if USE_PRIVATE_MENU then
        local uri = {}
        for _, h in ipairs(LOBBY_STACK) do uri[#uri + 1] = H(h) end
        uri[#uri + 1] = H(PRIVATE_LOBBY)
        local ok, e = pcall(function() MenuNavigator.QueueURIXHash(uri, CTRL) end)
        log("private lobby menu ok=" .. tostring(ok) .. " err=" .. tostring(e))
      else
        exec("exec private_match_mp_globals.cfg")
        exec("xupdatepartystate")
      end
    end },
  { name = "set map and mode", after = 2.0, ready = privateLobbyUp, timeout = 10, run = function(f)
      local PD = Lobby and Lobby.PartyUIData
      if BM.rawSetPlaylist and PD and PLAYLIST_CATEGORY[f.id] then
        pcall(BM.rawSetPlaylist, PD.PLAYLIST_CATEGORY, PLAYLIST_CATEGORY[f.id])
      end
      setMap(f.map)
      f.gtName = setMode(f)
      setMap(f.map)
      log("lobby map=" .. getDvar(DV_MAP) .. " gt=" .. getDvar(DV_GT))
    end },
  { name = "co-op lobby", after = 1.0, notRolling = true, coop = true, run = function(f)
      log("co-op: " .. party() .. " player(s) in the party")
      setMap(f.map)
      f.gtName = setMode(f)
    end },
  { name = "add bots", after = 1.5, notRolling = true, run = function(f)
      BM.botNames = nil
      pickTeam(f)
      moveFriends(f)
      local n = party()
      addBots(math.min(f.pl.size, 32) - n)
    end },
  { name = "friends on your team", after = 0.5, rollingOnly = true, coop = true, run = moveFriends },
  { name = "map vote", after = 1.0, run = startVote },
  { name = "apply vote", after = 0, ready = updateVote, quiet = true, timeout = VOTE_TIME + 15, run = function(f)
      setMap(f.map)
      f.gtName = setMode(f)
      setMap(f.map)
      log("lobby map=" .. getDvar(DV_MAP) .. " gt=" .. getDvar(DV_GT))
    end },
  { name = "show winner", after = 2.0, run = function(f)
      local ok, e = pcall(showWinnerOnPlate, f)
      if not ok then log("lobby info error: " .. tostring(e)) end
      local p = BM.votePanel
      BM.votePanel = nil
      if p then call(p, { "RemoveFromParent", "closeTree" }) end
    end },
  { name = "start match", after = 3.0, run = function(f)
      if getDvar(DV_MAP) ~= f.map then
        log("map changed to " .. getDvar(DV_MAP) .. ", setting it back")
        setMap(f.map)
      end
      if f.gtName and (getDvar(DV_GT) ~= f.gtName or not isAsset(currentAsset(), assetHash(f.asset))) then
        log("mode changed to " .. getDvar(DV_GT) .. ", setting it back")
        pcall(function() GameType[H("c0631ab43ba10119")](f.gtName) end)
      end
      log("starting map=" .. getDvar(DV_MAP) .. " gt=" .. getDvar(DV_GT) .. " asset=" .. tostring(currentAsset())
        .. " want=" .. tostring(assetHash(f.asset)))
      if getDvar(DV_GT) == "" then log("no gametype set; not starting the match"); endFlow(); return end
      BM.rolling = { id = f.id }
      rollSave(f.id, BM.tileFor == f.id and BM.tileName or "")
      log("roll saved: " .. tostring(rollGet(ROLL_ID)) .. " / " .. tostring(rollGet(ROLL_NAME)))
      exec("xpartygo")
    end },
}

endFlow = function(keepUi)
  BM.flow, BM.swallowUntil = nil, nil
  BM.namingUntil = keepUi and now() + 60 or nil
  if not keepUi then pcall(removeVotePanel) end
end

local function stopBotMatches(why)
  if BM.flow or BM.rolling then log(why .. "; bot match stopped") end
  BM.rolling, BM.rollAt = nil, nil
  if rollGet(ROLL_ID) and rollGet(ROLL_ID) ~= "0" then rollSave(0, "") end
  endFlow()
end

local beginFlow

local TAB_TAG = { [1] = "OPEN", [3] = "STANDARD", [4] = "STANDARD" }
local function headerWants(id, name)
  local group = PLAYLIST_CATEGORY[id] == 4 and "PARTY GAMES"
    or ((name:find("^HC ") or name:find("^HARDCORE")) and "HARDCORE") or "CORE"
  return { TAB_TAG[PLAYLIST_CATEGORY[id]] or "STANDARD", name, group, name }
end

local function fixHeader()
  local f = BM.flow
  if not (f and BM.tileName and BM.tileFor == f.id) then return end
  local t = now()
  if BM.headerTexts and t >= (BM.headerAt or 0) then
    BM.headerAt = t + 1
    if not attached(BM.headerTexts[1][1]) then BM.headerTexts = nil end
  end
  if BM.headerTexts then
    for _, w in ipairs(BM.headerTexts) do
      local ok, cur = pcall(function() return w[1]:getText() end)
      if ok and type(cur) == "string" and cur ~= w[2] then setText(w[1], w[2]) end
    end
    return
  end
  if t < (BM.headerAt or 0) then return end
  BM.headerAt = t + 1
  local li = findLobbyInfo()
  if not li then return end
  for _, c in ipairs(childrenOf(li)) do
    if rawId(c):find(LI_PARTS.header, 1, true) then
      local texts, queue = {}, { { c, 0 } }
      while #queue > 0 and #texts < 4 do
        local x, d = unpack(table.remove(queue, 1))
        local ok, tx = pcall(function() return x:getText() end)
        if ok and type(tx) == "string" and tx ~= "" then texts[#texts + 1] = x end
        if d < 3 then for _, k in ipairs(childrenOf(x)) do queue[#queue + 1] = { k, d + 1 } end end
      end
      if texts[2] then
        local wants, list = headerWants(f.id, BM.tileName), {}
        for i, x in ipairs(texts) do list[i] = { x, wants[i] }; setText(x, wants[i]) end
        if #texts == 4 then BM.headerTexts = list end
        if #texts ~= BM.headerLogged then
          BM.headerLogged = #texts
          log("lobby header: set to " .. table.concat(wants, " | ", 1, #texts))
        end
      end
      return
    end
  end
end

local BOT_NAMES = {
  "Niko_2006", "deer_roadkill", "LizardRiddle", "9brAveDiaz", "KetchupBot", "coldsquid", "OnOxOld_cedar",
  "Xx_hEAd", "pOtatO_sea_86", "XDdouble_TTTx91", "PlasmaCutter", "SgtWaffles", "nightowl_77", "Brisket",
  "MothmanIRL", "quietstorm", "Tw1stedPretzel", "sockpuppet_9", "LemonPledge", "RustyNailz", "zer0chill",
  "ghostpepper", "Captain_Couch", "turbo_turtle", "BigSalad", "frostbyte_04", "NoScopeNana", "duckhunt3r",
  "Soggy_Cereal", "VelvetThunder", "mr_pickles", "OrbitalToast", "crunchwrap", "LowBattery_", "Stinkbug",
  "FuzzyLogic", "Grimbles", "the_real_kev", "PixelPirate", "wombat_wizard", "HotSauceBoss", "M1ghtyMouse",
  "spaghettiyeti", "DrBanana", "Clutch_Cobra", "boneless_47", "yeehaw_99", "SilentGoose", "TacoTuesday",
  "NeonNarwhal", "pebble_pusher", "Shrimpy", "AFK_Andy", "blueberry_jam", "Kn1fe_Party", "CosmicCarl",
}
local LOBBY_LIST = "7aad6db5fd00e55c"
local NO_DATA_TEXT = "b3fb5c90491bf903"

local function rowParts(row)
  local text, level
  local queue = { { row, 0 } }
  while #queue > 0 do
    local x, d = unpack(table.remove(queue, 1))
    if not text and rawId(x):find(NO_DATA_TEXT, 1, true) then text = x end
    local ok, t = pcall(function() return x:getText() end)
    if ok and type(t) == "string" and t:match("^%d+$") and not level then level = t end
    if d < 3 then for _, c in ipairs(childrenOf(x)) do queue[#queue + 1] = { c, d + 1 } end end
  end
  return text, level
end

local function botText(text)
  local ok, cur = pcall(function() return text:getText() end)
  return ok and type(cur) == "string" and (cur:upper():find("NO PLAYER DATA", 1, true) ~= nil or BM.ourName[cur] == true), cur
end

local function lobbyList()
  local list = BM.lobbyList
  if list and attached(list) then return list end
  list = nil
  local queue, i = { LUI.primaryRoot }, 1
  while queue[i] and i <= 6000 do
    local e = queue[i]
    i = i + 1
    if rawId(e):find(LOBBY_LIST, 1, true) then list = e; break end
    for _, c in ipairs(childrenOf(e)) do queue[#queue + 1] = c end
  end
  BM.lobbyList = list
  return list
end

local function nameBots()
  if not (BM.flow or now() < (BM.namingUntil or 0)) then return end
  local t = now()
  if t < (BM.namesAt or 0) then return end
  BM.namesAt = t + 1
  if not BM.botNames then
    local pool = {}
    for i, n in ipairs(BOT_NAMES) do pool[i] = n end
    for i = #pool, 2, -1 do local j = math.random(i); pool[i], pool[j] = pool[j], pool[i] end
    BM.botNames, BM.nextName, BM.byLevel, BM.ourName = pool, 1, {}, {}
    for _, n in ipairs(pool) do BM.ourName[n] = true end
  end
  local list = lobbyList()
  if not list then BM.namesAt = t + 3; return end
  local used, named, deepest = {}, 0, 0
  local queue = { { list, 0 } }
  while #queue > 0 do
    local x, d = unpack(table.remove(queue, 1))
    local text, level
    if d > 0 and tonumber(rawId(x)) then
      local container = false
      for _, c in ipairs(childrenOf(x)) do if tonumber(rawId(c)) then container = true; break end end
      if not container then text, level = rowParts(x) end
    end
    if text and level then
      local isBot, cur = botText(text)
      if isBot then
        local names = BM.byLevel[level] or {}
        BM.byLevel[level] = names
        used[level] = (used[level] or 0) + 1
        if not names[used[level]] then
          names[used[level]] = BM.botNames[(BM.nextName - 1) % #BM.botNames + 1]
          BM.nextName = BM.nextName + 1
        end
        local name = names[used[level]]
        if cur ~= name then setText(text, name) end
        named, deepest = named + 1, math.max(deepest, d)
      end
    elseif d < 5 then
      for _, c in ipairs(childrenOf(x)) do queue[#queue + 1] = { c, d + 1 } end
    end
  end
  if deepest > 1 and not BM.teamNamesLogged then
    BM.teamNamesLogged = true
    log("bot names: " .. named .. " rows named, team view rows at depth " .. deepest)
  end
end

local function unnamedBots()
  local n, queue, i = 0, { lobbyList() }, 1
  while queue[i] do
    local e = queue[i]
    i = i + 1
    local ok, t = pcall(function() return e:getText() end)
    if ok and type(t) == "string" and t:upper():find("NO PLAYER DATA", 1, true) then n = n + 1 end
    for _, c in ipairs(childrenOf(e)) do queue[#queue + 1] = c end
  end
  return n
end

local MAP_CANDIDATES = { "cortex", "odysseus", "sm_abyss", "sm_blackheart", "sm_chamber", "sm_freeway", "sm_hospital",
  "sm_liminal", "sm_nexus", "sm_onsen", "sm_sora", "sm_zero", "co_sm_flat", "barrel", "beacon", "buzzkill", "coolant",
  "flushed", "rift", "shipyard", "tilted", "co_rm_firingrange2", "co_rm_grind", "co_rm_hacienda_alt", "co_rm_veiled",
  "den", "enigma", "frontier", "homestead", "homestead_halloween", "karma", "rm_cosmodrome", "rm_express", "rm_frenetic",
  "rm_gridlock", "rm_hijacked", "rm_meltdown", "rm_mountain", "rm_nightclub", "rm_nt2025", "rm_raid", "rm_slums",
  "rm_socotra2", "rm_vertigo", "rm_village", "roji", "scar", "synapse", "the_forge", "volt", "whiteout", "sur_115",
  "sur_castle", "sur_lighthouse" }

local function mapIdsByName()
  if BM.mapIds then return BM.mapIds end
  local ids, n = {}, 0
  for _, m in ipairs(MAP_CANDIDATES) do
    local shown = mapDisplayName("mp_sat_" .. m)
    if shown then ids[shown:upper()] = "mp_sat_" .. m; n = n + 1 end
  end
  if n > 0 then BM.mapIds = ids end
  return ids
end

local FO_DOM = { "ABYSS", "BLACKHEART", "CORTEX", "FLAGSHIP", "LIMINAL", "NEXUS", "ODYSSEUS", "ONSEN", "PARANOIA",
  "STAKEOUT", "TORQUE", "TURBO TILT", "YAKEI", "ZENITH" }
local FACE_OFF_MAPS_BY_MODE = {
  tdm_faceoff = { "ABYSS", "BLACKHEART", "CORTEX", "FLAGSHIP", "INFERNO", "LIMINAL", "LOST", "NEXUS", "ODYSSEUS", "ONSEN",
    "PARANOIA", "ROADKILL", "STAKEOUT", "TORQUE", "TURBO TILT", "YAKEI", "ZENITH" },
  dom_fo = FO_DOM,
  kill_confirmed_fo = FO_DOM,
  hvt_fo = { "ABYSS", "BLACKHEART", "CORTEX", "FLAGSHIP", "LIMINAL", "NEXUS", "ODYSSEUS", "ONSEN", "PARANOIA", "TORQUE",
    "TURBO TILT", "YAKEI", "ZENITH" },
}

local function expandFaceOff()
  local pl = BW_PLAYLISTS[396]
  if BM.faceOffExpanded or not pl then return end
  local ids = mapIdsByName()
  if not next(ids) then log("face off: map names can't be looked up yet; keeping the catalogue's maps"); return end
  BM.faceOffExpanded = true
  local assets = {}
  for _, x in ipairs(pl.e) do local f = split(x); assets[f[2]] = f[3] end
  local e, missing, seen = {}, {}, {}
  for short, names in pairs(FACE_OFF_MAPS_BY_MODE) do
    local gt = "p_gametype_sat_mp_" .. short
    if assets[gt] then
      for _, name in ipairs(names) do
        if ids[name] then e[#e + 1] = ids[name] .. "|" .. gt .. "|" .. assets[gt] .. "|1"
        elseif not seen[name] then seen[name] = true; missing[#missing + 1] = name end
      end
    end
  end
  if #e > 0 then pl.e = e else log("face off: no names matched (one looked up: " .. tostring(next(ids)) .. ")") end
  log("face off: " .. #e .. " map/mode pairs" .. (#missing > 0 and ("; no map found for " .. table.concat(missing, ", ")) or ""))
end

local FIND_PATH = { "0af63a34c86018bb1", FIND_MENU }
local function hookPrivateRedirect()
  local PM = rawget(_G, "PLAY_MENU")
  if type(PM) ~= "table" or BM.privateHooked == PM then return end
  local orig = PM[H(OPEN_PRIVATE)]
  if type(orig) ~= "function" then return end
  BM.privateHooked, BM.openPrivateNative = PM, orig
  PM[H(OPEN_PRIVATE)] = function(menu, c, ...)
    if getDvar(DV_GT):match("^zm") then return orig(menu, c, ...) end
    if BM.flow or BM.openPlaylist or (BM.swallowUntil and now() < BM.swallowUntil) or (BM.findMenu and attached(BM.findMenu)) then
      log("Kronos's Private Match redirect dropped (flow starting or Find a Match open)")
      return
    end
    if partyMember() then log("Find a Match: in a friend's party, so their game picks"); return end
    local ok, e = pcall(function() MenuNavigator.QueueURIXHash({ H(FIND_PATH[1]), H(FIND_PATH[2]) }, c or CTRL) end)
    log("Find a Match (Kronos sent it to Private Match) ok=" .. tostring(ok) .. " err=" .. tostring(e))
  end
  log("Kronos's Private Match redirect caught")
end

local function tick()
  flush()
  local n, host = party()
  local ps = n .. " player(s), host " .. tostring(host)
  if ps ~= BM.partyState then
    if BM.partyState and TRACE == "party" and not BM.trace then BM.trace = true; log("tracing on: party changed") end
    local gh = BM.gameHost()
    if n > 1 and (BM.partyN or 1) <= 1 and not BM.flow and not BM.rolling and gh ~= nil then
      if gh then
        BM.setLobbyOwner(true)
        BM.findPending, BM.openFindAt = true, now() + 2
        log("party: a friend joined Kronos's party lobby; this game hosts")
      else
        BM.setLobbyOwner(false)
        log("party: joined someone else's lobby; their game starts the matches")
      end
    end
    BM.partyState, BM.partyN = ps, n
    log("party: " .. ps .. " (" .. BM.hostChecks() .. ")")
  end
  local map = getDvar(DV_MAP)
  if map:match("^zm_") and BM.lastMap and not BM.lastMap:match("^zm_") then stopBotMatches("switched to Zombies") end
  BM.lastMap = map
  pcall(hookPrivateRedirect)
  if BM.findPending and BM.openFindAt and now() >= BM.openFindAt then
    BM.openFindAt = now() + 1
    if BM.flow or party() <= 1 or partyMember() or not inFrontend() then
      BM.findPending, BM.openFindAt = nil, nil
    else
      local top
      for _, c in ipairs(childrenOf(LUI.primaryRoot)) do
        if rawId(c) == "flowManager" then local kids = childrenOf(c); top = kids[#kids] end
      end
      local onLobby = top and rawId(top):find(LOBBY_STACK[4]:sub(2), 1, true)
      if BM.findOpened and not onLobby then
        BM.findPending, BM.findOpened, BM.openFindAt = nil, nil, nil
        log("party: Find a Match is up for the host")
      elseif onLobby then
        local ok, e = pcall(function() MenuNavigator.QueueURIXHash({ H(FIND_PATH[1]), H(FIND_PATH[2]) }, CTRL) end)
        log("party: Find a Match opened for the host ok=" .. tostring(ok) .. " err=" .. tostring(e))
        BM.findOpened, BM.openFindAt = true, now() + 3
      end
    end
  end
  if not BM.inputHooked then BM.inputHooked = true; pcall(hookVoteInput) end
  pcall(syncVoteVisibility)
  pcall(fixHeader)
  pcall(nameBots)
  pcall(renamePlaylistCache)
  pcall(relabelTiles)
  if BM.openPrivate then
    BM.openPrivate = nil
    local okP, eP = pcall(function() return (BM.openPrivateNative or PLAY_MENU[H(OPEN_PRIVATE)])(nil, CTRL) end)
    log("private match: Create / Join popup ok=" .. tostring(okP) .. " err=" .. tostring(eP))
    if okP then return end
    exec("xsetupprivatematchparty")
    local ok, e = pcall(function()
      local uri = {}
      for _, h in ipairs(LOBBY_STACK) do uri[#uri + 1] = H(h) end
      uri[#uri + 1] = H(PRIVATE_LOBBY)
      MenuNavigator.QueueURIXHash(uri, CTRL)
    end)
    log("open private match lobby ok=" .. tostring(ok) .. " err=" .. tostring(e))
  end
  if BM.openPlaylist then
    local id = BM.openPlaylist
    BM.openPlaylist = nil
    BM.tileFor, BM.headerTexts, BM.headerLogged = id, nil, nil
    local ok, e = pcall(function()
      local uri = {}
      for _, h in ipairs(LOBBY_STACK) do uri[#uri + 1] = H(h) end
      MenuNavigator.QueueURIXHash(uri, CTRL)
    end)
    log("back to the lobby ok=" .. tostring(ok) .. " err=" .. tostring(e))
    local PD = Lobby and Lobby.PartyUIData
    if not (BM.setPlaylist and PD and pcall(BM.setPlaylist, PD.PLAYLIST_ID, id)) then beginFlow(id) end
    if BM.setPlaylist and PD and PLAYLIST_CATEGORY[id] then pcall(BM.setPlaylist, PD.PLAYLIST_CATEGORY, PLAYLIST_CATEGORY[id]) end
    return
  end
  local f = BM.flow
  if not f then
    if BM.rollAt and now() >= BM.rollAt then
      if inFrontend() == false then BM.rollAt = nil; log("in a match; the next one is set up back in the lobby"); return end
      if now() < (BM.botCheckAt or 0) then return end
      BM.botCheckAt = now() + 1
      if not lobbyList() then return end
      BM.listAt = BM.listAt or now()
      local bots = unnamedBots()
      if bots == 0 and now() < BM.listAt + 6 then return end
      BM.rollAt = nil
      if bots == 0 then stopBotMatches("back from the match without the bots (left early)"); return end
      log("next match on playlist " .. BM.rolling.id .. " (same party, " .. bots .. " bots)")
      beginFlow(BM.rolling.id, true)
    end
    return
  end
  while STEPS[f.step] and ((STEPS[f.step].notRolling and f.rolling) or (STEPS[f.step].rollingOnly and not f.rolling)
    or (STEPS[f.step].coop and f.coop <= 1)) do
    f.step = f.step + 1
  end
  local step = STEPS[f.step]
  if not step then log("flow done"); endFlow(true); return end
  if now() - f.at < step.after then return end
  if step.ready and not step.ready(f) then
    if not step.quiet and (not f.waitLogged or now() - f.waitLogged > 5) then
      f.waitLogged = now()
      log("step " .. f.step .. ": waiting for " .. step.name .. "")
    end
    if now() - f.at > step.after + (step.timeout or 30) then log("gave up waiting for " .. step.name); endFlow() end
    return
  end
  f.waitLogged = nil
  log("step " .. f.step .. ": " .. step.name)
  local ok, e = pcall(step.run, f)
  if not ok then log("step " .. step.name .. " failed: " .. tostring(e)); endFlow(); return end
  f.step, f.at = f.step + 1, now()
end

local function startTimer()
  if BM.host then return true end
  local getter = Engine and Engine[H("3ee6f69fea944b13")]
  local host = type(getter) == "function" and getter()
  if host == nil or type(host.CreateEventTimer) ~= "function" then return false end
  BM.host = host
  host:CreateEventTimer(H(TIMER), 250, { immediate = false, callbackFunc = function()
    local ok, e = pcall(tick)
    if not ok then log("tick error " .. tostring(e)) end
  end })
  log("timer started")
  return true
end

local function hookNav()
  local MN = rawget(_G, "MenuNavigator")
  if type(MN) ~= "table" or type(MN.QueueURIXHash) ~= "function" or BM.navHooked == MN then return end
  BM.navHooked = MN
  local orig = MN.QueueURIXHash
  MN.QueueURIXHash = function(uri, ctrl, ...)
    local parts = {}
    if type(uri) == "table" then for _, v in ipairs(uri) do parts[#parts + 1] = tostring(v) end else parts[1] = tostring(uri) end
    if BM.swallowUntil and now() < BM.swallowUntil then
      log("swallowed navigation: " .. table.concat(parts, " "))
      return
    end
    local desc = table.concat(parts, " ")
    if desc:find(PRIVATE_LOBBY:sub(2), 1, true) then BM.privateUp = true end
    local traceOn = (TRACE == "private" and PRIVATE_LOBBY:sub(2)) or (TRACE == true and FIND_MENU)
    if traceOn and not BM.trace and desc:find(traceOn, 1, true) then BM.trace = true; log("tracing on: " .. desc) end
    if desc:find(FIND_MENU, 1, true) then BM.findAt, BM.findMenu, BM.findTries, BM.inFilter = now() + 0.3, nil, 0, nil
    elseif desc:find(FILTER_MENU, 1, true) then BM.inFilter = true
    else BM.inFilter = nil end
    if BM.trace then log("navigate: " .. desc) end
    return orig(uri, ctrl, ...)
  end
  log("navigation hooked")
end

local function pickRotation(pl, rolling)
  local last = BM.lastSub and BW_PLAYLISTS[BM.lastSub]
  local any, fresh = {}, {}
  for _, sub in ipairs(pl.rotation) do
    local sp = BW_PLAYLISTS[sub]
    if sp and playable(sp) and not (rolling and last and (sp.size ~= last.size or sp.teams ~= last.teams)) then
      any[#any + 1] = sub
      if sub ~= BM.lastSub then fresh[#fresh + 1] = sub end
    end
  end
  local list = #fresh > 0 and fresh or any
  if #list == 0 then return end
  BM.lastSub = list[math.random(#list)]
  log("rotation: " .. pl.name .. " -> " .. BW_PLAYLISTS[BM.lastSub].name)
  return BW_PLAYLISTS[BM.lastSub]
end

local function seedRandom()
  if BM.seeded then return end
  BM.seeded = true
  math.randomseed(math.floor((now() + ((type(os) == "table" and os.clock) and os.clock() or 0)) * 1000) % 2147483647)
end

function beginFlow(id, rolling)
  pcall(hookNav)
  if partyMember() then log("playlist " .. tostring(id) .. ": in a friend's party, their game starts the matches"); return end
  seedRandom()
  if id == 396 then pcall(expandFaceOff) end
  local pl = BW_PLAYLISTS[id]
  if pl.rotation then
    pl = pickRotation(pl, rolling)
    if not pl then log("playlist " .. id .. ": nothing in its rotation can be played"); return end
  end
  local f = pickEntry(pl)
  if BM.flow then log("replacing the unfinished flow for playlist " .. BM.flow.id) end
  BM.rollAt = nil
  if rolling then BM.privateUp, BM.liSaved, BM.votePanel = true, nil, nil else BM.swallowUntil, BM.privateUp = now() + 3, false end
  local coop
  if rolling then coop = tonumber(rollGet("botmm.coopRun") or "") end
  if not coop then
    coop = (party())
    pcall(function() LUI.DataSourceInGlobalModel.new("botmm.coopRun"):SetValue(CTRL, tostring(coop)) end)
  end
  BM.flow = { id = id, pl = pl, map = f[1], gt = f[2], asset = f[3], step = 1, at = now(), rolling = rolling,
    coop = coop }
  log("playlist " .. id .. " (" .. pl.name .. ") -> map=" .. f[1] .. " gt=" .. f[2] .. " asset=" .. f[3]
    .. " size=" .. pl.size .. " teams=" .. pl.teams)
  if not startTimer() then log("no frontend timer host, can't run the flow"); endFlow() end
end

local function hookQuickPlayFilter()
  local PU = rawget(_G, "PlaylistUtils")
  if type(PU) ~= "table" or BM.qpHooked == PU then return end
  for k, fn in pairs(PU) do
    if type(fn) == "function" and tostring(k):find(QP_SELECTED, 1, true) then
      BM.qpHooked = PU
      PU[k] = function(ctrl, data, ...)
        local r = (function(...) return { n = select("#", ...), ... } end)(fn(ctrl, data, ...))
        if type(r[1]) == "table" then BM.qpNames, BM.qpCall = r[1], { fn, ctrl, data } end
        return unpack(r, 1, r.n)
      end
      log("Quick Play filter call hooked")
      return
    end
  end
end

local function playlistByName(key)
  local alt = key:match("^hc(.+)$")
  alt = alt and alt .. "hc"
  for id, pl in pairs(BW_PLAYLISTS) do
    local k = tostring(pl.name):gsub("^.*/", ""):lower():gsub("[^%w]", ""):gsub("name$", "")
    if k == key or k == alt then return id end
  end
end
BM.playlistByName = playlistByName

local function quickPlaySelection()
  if BM.qpCall then
    local ok, names = pcall(BM.qpCall[1], BM.qpCall[2], BM.qpCall[3])
    if ok and type(names) == "table" then BM.qpNames = names end
  end
  local names = BM.qpNames
  if type(names) ~= "table" then log("Quick Play filter not seen yet"); return end
  local ids, seen = {}, {}
  for _, name in ipairs(names) do
    local key = tostring(name):lower():gsub("[^%w]", "")
    local id = QP_BY_NAME[key] or TILE_BY_NAME[key] or playlistByName(key)
    seen[#seen + 1] = tostring(name) .. (id and "" or " (unknown)")
    if id and BW_PLAYLISTS[id] then ids[#ids + 1] = id end
  end
  log("Quick Play filter: " .. table.concat(seen, ", "))
  return #ids > 0 and ids or nil
end

local function makeMix(ids)
  local e = {}
  for _, id in ipairs(ids) do
    if id == 396 then pcall(expandFaceOff) end
    local total = 0
    for _, x in ipairs(BW_PLAYLISTS[id].e) do total = total + (tonumber(split(x)[4]) or 1) end
    for _, x in ipairs(BW_PLAYLISTS[id].e) do
      local p = split(x)
      e[#e + 1] = table.concat({ p[1], p[2], p[3], string.format("%.6f", (tonumber(p[4]) or 1) / total) }, "|")
    end
  end
  local pl = BW_PLAYLISTS[ids[1]]
  BW_PLAYLISTS[QP_MIX_ID] = { name = "QUICK PLAY", size = pl.size, teams = pl.teams, e = e }
  BM.mix = table.concat(ids, ",")
end

local function quickPlayFlow()
  local ids = quickPlaySelection()
  if not ids then
    ids = {}
    for _, id in ipairs(QUICK_PLAY) do if BW_PLAYLISTS[id] then ids[#ids + 1] = id end end
  end
  seedRandom()
  local pick = ids[math.random(#ids)]
  local p, mix = BW_PLAYLISTS[pick], {}
  for _, id in ipairs(ids) do
    local pl = BW_PLAYLISTS[id]
    if not (p.rotation or pl.rotation) and pl.size == p.size and pl.teams == p.teams and playable(pl) then mix[#mix + 1] = id end
  end
  if #mix < 2 then beginFlow(pick); return end
  makeMix(mix)
  log("Quick Play mix: " .. BM.mix)
  beginFlow(QP_MIX_ID)
end

local function describe(v, depth)
  if type(v) ~= "table" then return tostring(v):sub(1, 40) end
  if (depth or 0) > 0 then return "{..}" end
  local out, n = {}, 0
  for k, x in pairs(v) do
    if n >= 6 then out[#out + 1] = "..."; break end
    local t = type(x)
    if t == "number" or t == "string" or t == "boolean" or t == "userdata" then
      out[#out + 1] = tostring(k):sub(1, 24) .. "=" .. tostring(x):sub(1, 24); n = n + 1
    end
  end
  return "{" .. table.concat(out, " ") .. "}"
end

local function argstr(...)
  local n, out = select("#", ...), {}
  for i = 1, math.min(n, 4) do out[#out + 1] = describe((select(i, ...))) end
  return "(" .. table.concat(out, ", ") .. (n > 4 and ", ..." or "") .. ")"
end
BM.argstr = argstr

local function traceTable(tbl, label)
  if type(tbl) ~= "table" then log("trace: " .. label .. " missing"); return end
  local keys = {}
  for k, fn in pairs(tbl) do if type(fn) == "function" then keys[#keys + 1] = k end end
  for _, k in ipairs(keys) do
    local fn, key = tbl[k], label .. "." .. tostring(k)
    tbl[k] = function(...)
      local n = BM.traceN[key] or 0
      if not (BM.trace and n < BM.traceMax) then return fn(...) end
      BM.traceN[key] = n + 1
      local okA, args = pcall(argstr, ...)
      local r = (function(...) return { n = select("#", ...), ... } end)(fn(...))
      local okR, rets = pcall(argstr, unpack(r, 1, r.n))
      log("call " .. key .. tostring(args) .. " -> " .. tostring(rets))
      return unpack(r, 1, r.n)
    end
  end
  log("trace: wrapped " .. #keys .. " functions in " .. label)
end

pcall(function()
  local k
  for kk in pairs(Lobby) do if tostring(kk):find("0be6e03a0292da533", 1, true) then k = kk end end
  if not k then log("playlist setter not found"); return end
  local origSet = Lobby[k]
  Lobby[k] = function(field, val, ...)
    local PD = Lobby.PartyUIData
    local r = { origSet(field, val, ...) }
    if BM.trace then
      local name = tostring(field)
      if PD then for fk, fv in pairs(PD) do if fv == field then name = tostring(fk) end end end
      log("party data set " .. name .. " = " .. tostring(val))
    end
    if PD and field == PD.PLAYLIST_ID and not getDvar(DV_GT):match("^zm") then
      local id = tonumber(val)
      if BW_PLAYLISTS[id] then
        log("playlist picked: " .. tostring(val))
        beginFlow(id)
      elseif id == QUICK_PLAY_ID then
        log("Quick Play picked")
        pcall(quickPlayFlow)
      end
    end
    return unpack(r)
  end
  BM.setPlaylist, BM.rawSetPlaylist = Lobby[k], origSet
  log("playlist setter hooked")
end)

pcall(function()
  local key = H(EXEC)
  local orig = Engine[key]
  if type(orig) ~= "function" then log("exec not found"); return end
  local count = 0
  Engine[key] = function(cmd, ...)
    local s = tostring(cmd)
    if count < 300 then count = count + 1; log("exec: " .. s:sub(1, 150)) end
    local low = s:lower()
    if low:find("private_match_mp_globals", 1, true) then
      BM.privateUp = true
      if TRACE == "private" and not BM.trace then BM.trace = true; log("tracing on: private party up") end
    end
    if low:find("xstopprivatematchlobby", 1, true) or low:find("leavepubliclobby", 1, true) then
      BM.privateUp = false
      BM.setLobbyOwner(false)
      stopBotMatches("left the lobby")
    end
    if not BM.flow and low:find("matchmaking", 1, true) and not low:find("stop", 1, true)
      and not getDvar(DV_GT):match("^zm") and not partyMember() then
      log("blocked matchmaking start, running a Quick Play bot match instead")
      pcall(quickPlayFlow)
      return true
    end
    return orig(cmd, ...)
  end
  log("exec hooked")
end)

if TRACE then
  traceTable(Lobby, "Lobby")
  for _, name in ipairs({ "PLAY_MENU", "PLAYER_DATA", "Stats", "PlaylistUtils" }) do
    pcall(traceTable, rawget(_G, name), name)
  end
end

pcall(function()
  local k
  for kk in pairs(Lobby) do if tostring(kk):find(START_SEARCH, 1, true) then k = kk end end
  if not k then log("search start call not found"); return end
  local orig = Lobby[k]
  Lobby[k] = function(...)
    if BM.swallowUntil and now() < BM.swallowUntil then
      log("blocked matchmaking search" .. argstr(...))
      return
    end
    return orig(...)
  end
  log("search start call hooked")
end)
pcall(hookNav)
pcall(hookQuickPlayFilter)
pcall(startTimer)

if not BM.rolling then
  local ok, e = pcall(function()
    local raw, name = rollGet(ROLL_ID), rollGet(ROLL_NAME)
    log("roll dvars: id=" .. tostring(raw) .. " name=" .. tostring(name))
    local id = tonumber(raw or "")
    if id == QP_MIX_ID then
      local mix = {}
      for x in tostring(rollGet(ROLL_MIX) or ""):gmatch("%d+") do
        if BW_PLAYLISTS[tonumber(x)] then mix[#mix + 1] = tonumber(x) end
      end
      if #mix > 0 then makeMix(mix) end
    end
    if id and BW_PLAYLISTS[id] then
      BM.rolling = { id = id }
      BM.lastSub = tonumber(rollGet(ROLL_SUB) or "")
      if name and name ~= "" then BM.tileName, BM.tileFor = name, id end
    end
  end)
  if not ok then log("roll dvars: error " .. tostring(e)) end
end
if BM.rolling then BM.rollAt = now() + 5 end

log("rolling: " .. (BM.rolling and ("yes, playlist " .. BM.rolling.id) or "no") .. " (in frontend: " .. tostring(inFrontend()) .. ")")
log("loaded, " .. (function() local n = 0 for _ in pairs(BW_PLAYLISTS) do n = n + 1 end return n end)() .. " MP playlists")
end)()
