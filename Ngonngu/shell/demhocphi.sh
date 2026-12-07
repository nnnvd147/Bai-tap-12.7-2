
#!/bin/bash

echo "DANH SACH KHOA HOC CO HOC PHI TREN 1.000.000 VND"
echo "------------------------------------------"

awk -F',' 'NR > 1 && $4 > 1000000 {
    print $2, "-", $4, "VND"
    dem++
}
END {
    print "------------------------------------------"
    print "Tong so khoa hoc:", dem+0
}' data/khoahoc.csv

