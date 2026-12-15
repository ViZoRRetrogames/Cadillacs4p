table.insert(hooks,function(f)
  local v=0
  if f>=760 and f<766 then v=0x80 end
  if f>=940 and f<946 then v=0x01 end
  if f>=1000 and f<1006 then v=0x10 end
  if f>=2300 and f<2500 then v=0x01 end
  setp4(v)
  if f>=650 and f<655 then mem:write_u8(0xffb267,1) end
end)
