table.insert(hooks,function(f)
  local v=0
  if f>=2400 and f<2406 then v=0x80 end
  if f>=3100 and f<3300 then v=0x01 end   -- right
  if f>=3300 and f<3400 then v=0x04 end   -- down
  if f>=3400 and f<3420 then v=0x10 end   -- attack
  if f>=3430 and f<3450 then v=0x10 end
  if f>=3460 and f<3480 then v=0x20 end   -- jump
  if f>=3500 and f<3700 then v=0x02 end   -- left
  setp4(v)
  if f>=2390 and f<2395 then mem:write_u8(0xffb267,1) end
  if f%100==0 and f>=2900 then
    print(f,"P4 x=",mem:read_u16(0xffb0f4+8),"y=",mem:read_u16(0xffb0f4+0x10),"st=",mem:read_u8(0xffb0f4),"chr=",mem:read_u8(0xffb0f4+3),"hp=",mem:read_u16(0xffb0f4+0x6c),
      "| P3 x=",mem:read_u16(0xffb574+8),"chr=",mem:read_u8(0xffb574+3))
  end
end)
