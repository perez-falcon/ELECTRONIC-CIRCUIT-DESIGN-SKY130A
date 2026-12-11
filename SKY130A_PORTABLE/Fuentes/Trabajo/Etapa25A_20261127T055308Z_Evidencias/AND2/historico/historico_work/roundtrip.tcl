gds read /mnt/c/Users/leona/.codex/.chatgpt-projects/g-p-6a9777ed2c9c81918d1ba4a2c9b89ea9/AND2_SKY130/AND2_COMPACT.gds
load AND2_COMPACT
select top cell
box
puts "BBOX=[box values]"
box values -1000 -1000 1000 1000
drc on
drc style drc(full)
drc check
drc catchup
puts "GDS_DRC_COUNT=[drc list count total]"
puts "GDS_DRC_DETAILS=[drc listall why]"
extract all
ext2spice lvs
ext2spice
quit -noprompt
