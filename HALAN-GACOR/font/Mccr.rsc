
/ip hotspot user profile
set [ find default=yes ] mac-cookie-timeout=0s name="profil rusak" \
    shared-users=unlimited
add insert-queue-before=bottom keepalive-timeout=5s name="3 orang" \
    parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M shared-users=3
add insert-queue-before=bottom keepalive-timeout=5s name="1 orang" \
    parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M
add insert-queue-before=bottom keepalive-timeout=5s name="2 orang" \
    parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M shared-users=2
add insert-queue-before=bottom keepalive-timeout=5s name="4 orang" \
    parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M shared-users=4
add insert-queue-before=bottom keepalive-timeout=5s name="5 orang" \
    parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M shared-users=5
add insert-queue-before=bottom keepalive-timeout=5s mac-cookie-timeout=1d \
    name=1-hari on-login=":put (\",rem,5000,1d,5000,,Disable,\"); {:local date\
    \_[ /system clock get date ];:local year [ :pick \$date 7 11 ];:local mont\
    h [ :pick \$date 0 3 ];:local comment [ /ip hotspot user get [/ip hotspot \
    user find where name=\"\$user\"] comment]; :local ucode [:pic \$comment 0 \
    2]; :if (\$ucode = \"vc\" or \$ucode = \"up\" or \$comment = \"\") do={ /s\
    ys sch add name=\"\$user\" disable=no start-date=\$date interval=\"1d\"; :\
    delay 2s; :local exp [ /sys sch get [ /sys sch find where name=\"\$user\" \
    ] next-run]; :local getxp [len \$exp]; :if (\$getxp = 15) do={ :local d [:\
    pic \$exp 0 6]; :local t [:pic \$exp 7 16]; :local s (\"/\"); :local exp (\
    \"\$d\$s\$year \$t\"); /ip hotspot user set comment=\$exp [find where name\
    =\"\$user\"];}; :if (\$getxp = 8) do={ /ip hotspot user set comment=\"\$da\
    te \$exp\" [find where name=\"\$user\"];}; :if (\$getxp > 15) do={ /ip hot\
    spot user set comment=\$exp [find where name=\"\$user\"];}; /sys sch remov\
    e [find where name=\"\$user\"]}}" parent-queue="PELANGGAN HOTSPOT" \
    rate-limit=5M/5M
add insert-queue-before=bottom keepalive-timeout=5s name=1-bulan on-login=":pu\
    t (\",rem,0,30d,0,,Disable,\"); {:local date [ /system clock get date ];:l\
    ocal year [ :pick \$date 7 11 ];:local month [ :pick \$date 0 3 ];:local c\
    omment [ /ip hotspot user get [/ip hotspot user find where name=\"\$user\"\
    ] comment]; :local ucode [:pic \$comment 0 2]; :if (\$ucode = \"vc\" or \$\
    ucode = \"up\" or \$comment = \"\") do={ /sys sch add name=\"\$user\" disa\
    ble=no start-date=\$date interval=\"30d\"; :delay 2s; :local exp [ /sys sc\
    h get [ /sys sch find where name=\"\$user\" ] next-run]; :local getxp [len\
    \_\$exp]; :if (\$getxp = 15) do={ :local d [:pic \$exp 0 6]; :local t [:pi\
    c \$exp 7 16]; :local s (\"/\"); :local exp (\"\$d\$s\$year \$t\"); /ip ho\
    tspot user set comment=\$exp [find where name=\"\$user\"];}; :if (\$getxp \
    = 8) do={ /ip hotspot user set comment=\"\$date \$exp\" [find where name=\
    \"\$user\"];}; :if (\$getxp > 15) do={ /ip hotspot user set comment=\$exp \
    [find where name=\"\$user\"];}; /sys sch remove [find where name=\"\$user\
    \"]}}" parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M
add insert-queue-before=bottom keepalive-timeout=5s name="7 orang" \
    parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M shared-users=7
add insert-queue-before=bottom keepalive-timeout=5s name=1-minggu on-login=":p\
    ut (\",rem,0,7d,0,,Disable,\"); {:local date [ /system clock get date ];:l\
    ocal year [ :pick \$date 7 11 ];:local month [ :pick \$date 0 3 ];:local c\
    omment [ /ip hotspot user get [/ip hotspot user find where name=\"\$user\"\
    ] comment]; :local ucode [:pic \$comment 0 2]; :if (\$ucode = \"vc\" or \$\
    ucode = \"up\" or \$comment = \"\") do={ /sys sch add name=\"\$user\" disa\
    ble=no start-date=\$date interval=\"7d\"; :delay 2s; :local exp [ /sys sch\
    \_get [ /sys sch find where name=\"\$user\" ] next-run]; :local getxp [len\
    \_\$exp]; :if (\$getxp = 15) do={ :local d [:pic \$exp 0 6]; :local t [:pi\
    c \$exp 7 16]; :local s (\"/\"); :local exp (\"\$d\$s\$year \$t\"); /ip ho\
    tspot user set comment=\$exp [find where name=\"\$user\"];}; :if (\$getxp \
    = 8) do={ /ip hotspot user set comment=\"\$date \$exp\" [find where name=\
    \"\$user\"];}; :if (\$getxp > 15) do={ /ip hotspot user set comment=\$exp \
    [find where name=\"\$user\"];}; /sys sch remove [find where name=\"\$user\
    \"]}}" parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M
add insert-queue-before=bottom keepalive-timeout=5s name="6 orang" \
    parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M shared-users=6
add insert-queue-before=bottom keepalive-timeout=5s mac-cookie-timeout=51w3d \
    name="user macet02" parent-queue="PELANGGAN HOTSPOT" rate-limit=300K/300K \
    shared-users=2
add insert-queue-before=bottom keepalive-timeout=5s name="8 orang" \
    parent-queue="PELANGGAN HOTSPOT" rate-limit=5M/5M shared-users=8 \
    transparent-proxy=yes
add insert-queue-before=bottom keepalive-timeout=5s mac-cookie-timeout=51w3d \
    name="user macet" parent-queue="PELANGGAN HOTSPOT" rate-limit=1M/1M
add insert-queue-before=bottom keepalive-timeout=5s mac-cookie-timeout=51w3d \
    name="user macet01" parent-queue="PELANGGAN HOTSPOT" rate-limit=300K/300K
