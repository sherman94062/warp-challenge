BEGIN { FS="|"; max=0 }
!/^#/ && NF>=8 {
  dest=$3; status=$4; dur=$6; sec=$8
  gsub(/ /, "", dest)
  gsub(/ /, "", status)
  gsub(/ /, "", dur)
  gsub(/ /, "", sec)
  if (dest == "Mars" && status == "Completed" && dur+0 > max+0) {
    max = dur+0
    code = sec
  }
}
END { print code, "duration:", max }

