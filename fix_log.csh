#!/bin/csh
#
foreach file ( `ls -1 *.log` )
    tail --lines=+2 $file > $file.new
    rm $file
    mv $file.new $file
end
#
sed -i '/Project is up to date/d' DDD_out_xs.log
#
