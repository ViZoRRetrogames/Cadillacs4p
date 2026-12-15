local MODE=os.getenv("MODE") or "4p"
if MODE=="solo4" then dofile("scripts/base.lua") else dofile("scripts/common.lua") end
dofile("scripts/p4wp.lua")
if os.getenv("PALSCAN") then dofile("/tmp/palscan.lua") end
if MODE=="4p" then dofile("scripts/t_sel2.lua") end
if MODE=="solo4" then
  table.insert(hooks,function(f) local v=0 if f>=610 and f<616 then v=0x40 end if f>=680 and f<686 then v=0x80 end if f>=1000 and f<1006 then v=0x10 end if f<1800 then setp4(v) end end)
end
local R={F(":IN1","P1 Right"),F(":IN1","P2 Right"),F(":IN2","P3 Right")}
local L={F(":IN1","P1 Left"),F(":IN1","P2 Left"),F(":IN2","P3 Left")}
local B={F(":IN1","P1 Button 1"),F(":IN1","P2 Button 1"),F(":IN2","P3 Button 1")}
local SNAP=os.getenv("SNAP") or ""
local snapset={} for n in SNAP:gmatch("%d+") do snapset[tonumber(n)]=true end
local lastst=""
table.insert(hooks,function(f)
  if f<1800 then return end
  local ph=f%400
  local right=ph<200 local left=ph>=200 and ph<230 local btn=ph>=240 and f%10<3
  if MODE~="solo4" then for i=1,3 do R[i]:set_value(right and 1 or 0) L[i]:set_value(left and 1 or 0) B[i]:set_value(btn and 1 or 0) end end
  local v=0 if right then v=1 end if left then v=2 end if btn then v=v|0x10 end
  if MODE~="3p" then setp4(v) end
  for _,b in ipairs({0xffb274,0xffb3f4,0xffb574,0xffb0f4}) do if mem:read_u8(b)~=0 and mem:read_u16(b+0x6c)<60 then mem:write_u16(b+0x6c,100) end end
  for i=0,0x17 do local e=0xffc8f4+i*0xe0 if mem:read_u8(e)~=0 and mem:read_u16(e+0x6c)>1 and mem:read_u16(e+0x6c)<0x400 then mem:write_u16(e+0x6c,1) end end
  local st=string.format("4d0=%02x 4d1=%02x 4d9=%02x",mem:read_u8(0xff84d0),mem:read_u8(0xff84d1),mem:read_u8(0xff84d9))
  if st~=lastst then print("ST"..f.." "..st..string.format(" cam=%04x",mem:read_u16(0xff8744))) io.stdout:flush() lastst=st end
  if snapset[f] then manager.machine.video:snapshot() end
  if mem:read_u8(0xff84d0)==8 and not T8 then T8=f end
  if mem:read_u8(0xff84d1)==6 and not T6 then T6=f end
  if T6 and os.getenv("SNAP6") then for n in os.getenv("SNAP6"):gmatch("%d+") do if f==T6+tonumber(n) then manager.machine.video:snapshot() end end end
  if T8 and os.getenv("SNAPAFTER") then for n in os.getenv("SNAPAFTER"):gmatch("%d+") do if f==T8+tonumber(n) then manager.machine.video:snapshot() end end end
  if os.getenv("DBG") and f==tonumber(os.getenv("DBGF") or "2000") then for c in os.getenv("DBG"):gmatch("[^|]+") do manager.machine.debugger:command(c) end end
  if f==(tonumber(os.getenv("END")) or 30000) then
    if os.getenv("DBG") then local fh=io.open("wp.log","w") for _,l in ipairs(manager.machine.debugger.consolelog) do fh:write(l,"\n") end fh:close() end
    manager.machine:exit() end
end)
