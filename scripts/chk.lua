-- print status every 500 frames: stage state, players status/hp
table.insert(hooks,function(f)
  if f%500==0 then
    local s=string.format("F%d 4d0=%02x 4cd=%02x",f,mem:read_u8(0xff84d0),mem:read_u8(0xff84cd))
    for _,b in ipairs({0xffb274,0xffb3f4,0xffb574,0xffb0f4}) do
      s=s..string.format(" [%02x c%d hp%d x%d]",mem:read_u8(b),mem:read_u8(b+3),mem:read_u8(b+0x6c),mem:read_u16(b+8))
    end
    print(s)
  end
end)
