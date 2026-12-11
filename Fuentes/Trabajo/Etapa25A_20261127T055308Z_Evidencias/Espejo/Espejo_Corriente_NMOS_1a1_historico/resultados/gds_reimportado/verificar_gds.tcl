gds read /mnt/c/Users/leona/.codex/.chatgpt-projects/g-p-6a9777ed2c9c81918d1ba4a2c9b89ea9/Espejo_Corriente_NMOS/espejo_corriente.gds
load espejo_corriente
drc style drc(full)
drc check
drc catchup
puts "DRC_GDS_COUNT=[drc list count total]"
puts "DRC_GDS_DETAILS=[drc listall why]"
extract all
ext2spice lvs
ext2spice -o gds_extraido.spice
quit -noprompt
