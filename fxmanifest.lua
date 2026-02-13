server_script "QSDPL.lua"
client_script "QSDPL.lua"
fx_version "adamant"

game "gta5"
lua54 "yes"

ui_page "nui/index.html"
file "nui/**"

server_scripts {
	"@oxmysql/lib/MySQL.lua",
	"@vrp/lib/utils.lua",
	"config.lua",
	"loader/server.lua",
	"Lua/server.lua",
}

client_scripts {
	"@vrp/client/Tunnel.lua",
	"@vrp/client/Proxy.lua",
    "@parea/area.lua",
	"config.lua",
	"loader/client.lua"
}
