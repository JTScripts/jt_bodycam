fx_version 'cerulean'
game 'gta5'

author 'JT_Scripts'
description 'Advanced Bodycam Script'
version '1.0.0'

shared_script '@ox_lib/init.lua'

ui_page 'html/ui.html'

files {
    'html/ui.html',
    'html/style.css',
    'html/script.js',
    'html/beep.mp3',
    'html/icons/*.png'
}

client_scripts {
    'config.lua',
    'client.lua'
}

server_scripts {
    'config.lua',
    'server.lua'
}
