setfreq m16

do
    readadc b.6, b1
    pwm b.7, b1, 2
loop