p4=0
function setp4(v) p4=v end
table.insert(hooks,function(f) mem:write_u8(0xff8019,p4) end)
