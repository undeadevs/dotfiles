function myclid -a dsn db
    if test "$dsn" = "bsjwork"
        mycli "$(mycli --list-dsn --verbose | grep "^$dsn : " | awk '{print $3}')/$db?ssl_mode=DISABLED"
    else
        mycli "$(mycli --list-dsn --verbose | grep "^$dsn : " | awk '{print $3}')/$db"
    end
end
