dofile("scripts/common.lua")
dofile("scripts/p4wp.lua")
dofile("scripts/t_p4c.lua")
dofile("scripts/chk.lua")
table.insert(hooks,function(f)
  if f==3600 then mem:write_u16(0xff84e8,0x0003) end
  if f>=3600 and f%100==0 then
    local s="T"..f..string.format(" time=%04x",mem:read_u16(0xff84e8))
    for _,b in ipairs({0xffb274,0xffb3f4,0xffb574,0xffb0f4}) do s=s..string.format(" [%02x hp%d]",mem:read_u8(b),mem:read_u16(b+0x6c)) end
    print(s)
  end
  if f==4400 then manager.machine:exit() end
end)
