open_project ../vivado_proj/probe_minized/probe_minized.xpr

#reset_run synth_1

launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1

puts "======================================"
puts " BITSTREAM GENERATION FINISHED"
puts "======================================"
