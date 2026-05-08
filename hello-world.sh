#!/usr/bin/env fish
set -x random (head -c 4 /dev/random | od -An -t u);
while true;
    clear;
    echo -e "hello world" | banner -f large | lolcat -b --seed $random;
    sleep 1;
    set -x random (math $random+1);
end

