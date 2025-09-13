fx_version "cerulean"
author "yonko"

game "gta5"

shared_script {
    "@ox_lib/init.lua",
    "config.lua",
}


client_script{
    "client.lua",
}

server_script{
    "server.lua",
}

lua54 "yes"