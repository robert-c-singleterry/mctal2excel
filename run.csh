#!/bin/csh
#
set comp_files = `ls -1 Out | wc --lines`
set num_files = 0
#
ln -s Data/isotopes59.dat       isotopes.dat
setenv DATAPATH Data
#
# FALL tallies
#
set tally = "ALL"
foreach format ( "QQQ" )
    echo
    echo "***********************************************************************************************"
    echo "Testing for ${format} format for the F${tally} Tally"
    echo "***********************************************************************************************"
    echo
    set sou_num=`cat Data/F${tally}_${format}.inp | grep ${format} | wc --lines`
    fpm run --target mctal2excel  -- ${sou_num} Data/iso.m < Data/F${tally}_${format}.inp >& ${format}_out_F${tally}.log
    foreach file ( `ls -1 Out/${format}_*_F${tally}_*.??? Out/${format}_*_F${tally}.log` )
	set only = "`basename $file`"
	echo "Differences for $only"
	diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
	echo "End Differences for $only"
        rm $only
	@ num_files = $num_files + 1
	echo
    end
    unset sou_num
end
#
# F1 tallies
#
set tally = 1
foreach format ( "AAA" "BBB" "FFF" "GGG" "HHH" )
    echo
    echo "***********************************************************************************************"
    echo "Testing for ${format} format for the F${tally} Tally"
    echo "***********************************************************************************************"
    echo
    set sou_num=`cat Data/F${tally}_${format}.inp | grep ${format} | wc --lines`
    fpm run --target mctal2excel  -- ${sou_num} Data/input.m < Data/F${tally}_${format}.inp >& ${format}_out_F${tally}.log
    foreach file ( `ls -1 Out/${format}_*_F${tally}_*.??? Out/${format}_*_F${tally}.log` )
	set only = "`basename $file`"
	echo "Differences for $only"
	diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
	echo "End Differences for $only"
        rm $only
	@ num_files = $num_files + 1
	echo
    end
    unset sou_num
end
#
# F11 tallies
#
set tally = 11
foreach format ( "CCC" "EEE" "III" "JJJ" "LLL" "MMM" "NNN" )
    echo
    echo "***********************************************************************************************"
    echo "Testing for ${format} format for the F${tally} Tally"
    echo "***********************************************************************************************"
    echo
    set sou_num=`cat Data/F${tally}_${format}.inp | grep ${format} | wc --lines`
    fpm run --target mctal2excel  -- ${sou_num} Data/input.m < Data/F${tally}_${format}.inp >& ${format}_out_F${tally}.log
    foreach file ( `ls -1 Out/${format}_*_F${tally}*.txt Out/${format}_*_F${tally}*.csv Out/${format}_*_F${tally}.log` )
	set only = "`basename $file`"
	echo "Differences for $only"
	diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
	echo "End Differences for $only"
        rm $only
	@ num_files = $num_files + 1
	echo
    end
    unset sou_num
end
#
# F21 tallies
#
set tally = 21
foreach format ( "OOO" )
    echo
    echo "***********************************************************************************************"
    echo "Testing for ${format} format for the F${tally} Tally"
    echo "***********************************************************************************************"
    echo
    set sou_num=`cat Data/F${tally}_${format}.inp | grep ${format} | wc --lines`
    fpm run --target mctal2excel  -- ${sou_num} Data/input.m < Data/F${tally}_${format}.inp >& ${format}_out_F${tally}.log
    foreach file ( `ls -1 Out/${format}_*_F${tally}*.txt Out/${format}_*_F${tally}*.csv Out/${format}_*_F${tally}.log` )
	set only = "`basename $file`"
	echo "Differences for $only"
	diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
	echo "End Differences for $only"
        rm $only
	@ num_files = $num_files + 1
	echo
    end
    unset sou_num
end
#
# F14 tallies
#
set tally = 14
foreach format ( "KKK" "NNN" )
    echo
    echo "***********************************************************************************************"
    echo "Testing for ${format} format for the F${tally} Tally"
    echo "***********************************************************************************************"
    echo
    set sou_num=`cat Data/F${tally}_${format}.inp | grep ${format} | wc --lines`
    fpm run --target mctal2excel  -- ${sou_num} Data/input.m < Data/F${tally}_${format}.inp >& ${format}_out_F${tally}.log
    foreach file ( `ls -1 Out/${format}_*_F${tally}_F.??? Out/${format}_*_F${tally}.???` )
	set only = "`basename $file`"
	echo "Differences for $only"
	diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
	echo "End Differences for $only"
        rm $only
	@ num_files = $num_files + 1
	echo
    end
    unset sou_num
end
#
# F214 tallies
#
set tally = 214
foreach format ( "PPP" )
    echo
    echo "***********************************************************************************************"
    echo "Testing for ${format} format for the F${tally} Tally"
    echo "***********************************************************************************************"
    echo
    set sou_num=`cat Data/F${tally}_${format}.inp | grep ${format} | wc --lines`
    fpm run --target mctal2excel  -- ${sou_num} Data/iso.m < Data/F${tally}_${format}.inp >& ${format}_out_F${tally}.log
    foreach file ( `ls -1 Out/${format}_*_F${tally}_F.??? Out/${format}_*_F${tally}.???` )
	set only = "`basename $file`"
	echo "Differences for $only"
	diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
	echo "End Differences for $only"
        rm $only
	@ num_files = $num_files + 1
	echo
    end
    unset sou_num
end
#
# F6 tallies
#
set tally = 6
foreach format ( "GGG" "HHH" )
    echo
    echo "***********************************************************************************************"
    echo "Testing for ${format} format for the F${tally} Tally"
    echo "***********************************************************************************************"
    echo
    set sou_num=`cat Data/F${tally}_${format}.inp | grep ${format} | wc --lines`
    fpm run --target mctal2excel  -- ${sou_num} Data/input.m < Data/F${tally}_${format}.inp >& ${format}_out_F${tally}.log
    foreach file ( `ls -1 Out/${format}_*_F${tally}*.???` )
	set only = "`basename $file`"
	echo "Differences for $only"
	diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
	echo "End Differences for $only"
        rm $only
	@ num_files = $num_files + 1
	echo
    end
    unset sou_num
end
#
# F16 tallies
#
set tally = 16
foreach format ( "GGG" "HHH" )
    echo
    echo "***********************************************************************************************"
    echo "Testing for ${format} format for the F${tally} Tally"
    echo "***********************************************************************************************"
    echo
    set sou_num=`cat Data/F${tally}_${format}.inp | grep ${format} | wc --lines`
    fpm run --target mctal2excel  -- ${sou_num} Data/input.m < Data/F${tally}_${format}.inp >& ${format}_out_F${tally}.log
    foreach file ( `ls -1 Out/${format}_*_F${tally}*.???` )
	set only = "`basename $file`"
	echo "Differences for $only"
	diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
	echo "End Differences for $only"
        rm $only
	@ num_files = $num_files + 1
	echo
    end
    unset sou_num
end
#
# F26 tallies
#
set tally = 26
foreach format ( "KKK" "NNN" )
    echo
    echo "***********************************************************************************************"
    echo "Testing for ${format} format for the F${tally} Tally"
    echo "***********************************************************************************************"
    echo
    set sou_num=`cat Data/F${tally}_${format}.inp | grep ${format} | wc --lines`
    fpm run --target mctal2excel  -- ${sou_num} Data/input.m < Data/F${tally}_${format}.inp >& ${format}_out_F${tally}.log
    foreach file ( `ls -1 Out/${format}_*_F${tally}*.???` )
	set only = "`basename $file`"
	echo "Differences for $only"
	diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
	echo "End Differences for $only"
        rm $only
	@ num_files = $num_files + 1
	echo
    end
    unset sou_num
end
#
echo
echo "***********************************************************************************************"
echo "Testing for cross section output"
echo "***********************************************************************************************"
echo
#
touch DDD_out_xs.log
#
foreach line1 ( "`grep -i tally Data/cross_section.m`" )
    set argv =  ( ${line1} )
    set mctal_tally = "$2"
#
    foreach line2 ( "`cat Data/genxs_tallies.dat`" )
	set argv =  ( ${line2} )
	set potential_tally = "$1"
	set input_flag      = "$2"
	set file_name       = "$3"
#
	if ( ${mctal_tally} == ${potential_tally} ) then
#
	    echo
	    echo "***********************************************************************************************"
	    echo " Processing MCTAL Tally ${mctal_tally} to file DDD_${file_name}.csv with flag ${input_flag}"
	    echo "***********************************************************************************************"
#
	    if ( ${input_flag} == "1" ) then
		foreach suffix ( "csv" "txt" )
		    set only = "DDD_${file_name}.${suffix}"
		    fpm run --target mctal2excel  -- 1 Data/cross_section.m >>& DDD_out_xs.log << EOF1
${only}
1
2
1
n
0
${mctal_tally}
EOF1
		    echo
		    echo "Differences for $only"
		    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
		    echo "End Differences for $only"
		    rm $only
		    @ num_files = $num_files + 1
		end
	    else if ( ${input_flag} == "2" ) then
		foreach suffix ( "csv" "txt" )
		    set only = "DDD_${file_name}.${suffix}"
		    fpm run --target mctal2excel  -- 1 Data/cross_section.m >>& DDD_out_xs.log << EOF2
${only}
1
1
0
0
${mctal_tally}
EOF2
		    echo
		    echo "Differences for $only"
		    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
		    echo "End Differences for $only"
		    rm $only
		    @ num_files = $num_files + 1
		end
	    else if ( ${input_flag} == "3" ) then
		foreach suffix ( "csv" "txt" )
		    set only = "DDD_${file_name}.${suffix}"
		    fpm run --target mctal2excel  -- 1 Data/cross_section.m >>& DDD_out_xs.log << EOF3
${only}
1
0
0
0
${mctal_tally}
EOF3
		    echo
		    echo "Differences for $only"
		    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
		    echo "End Differences for $only"
		    rm $only
		    @ num_files = $num_files + 1
		end
	    endif
#
	endif
#
    end
#
end
#
set only = "DDD_out_xs.log"
echo
echo "Differences for $only"
diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $only Out/$only
echo "End Differences for $only"
rm $only
@ num_files = $num_files + 1
#
echo
echo "The number of files compared: $num_files out of $comp_files"
#
rm isotopes.dat
unsetenv DATAPATH
#
exit
