P=manager.machine.ioport.ports
function F(p,n) return P[p].fields[n] end
sched={}
function press(p,n,a,b) table.insert(sched,{F(p,n),a,b}) end
press(":IN0","Coin 1",600,606) press(":IN0","Coin 2",620,626) press(":IN2","Coin 3",640,646)
press(":IN0","1 Player Start",700,706)
press(":IN0","2 Players Start",720,726)
press(":IN2","3 Players Start",740,746)
press(":IN1","P2 Right",900,906)
press(":IN2","P3 Right",900,906) press(":IN2","P3 Right",920,926)
press(":IN1","P1 Button 1",1000,1006) press(":IN1","P2 Button 1",1000,1006) press(":IN2","P3 Button 1",1000,1006)
mem=manager.machine.devices[":maincpu"].spaces["program"]
frame=0
hooks={}
emu.register_frame_done(function()
  frame=frame+1
  for _,s in ipairs(sched) do s[1]:set_value((frame>=s[2] and frame<s[3]) and 1 or 0) end
  for _,h in ipairs(hooks) do h(frame) end
end)
function dump(name)
  local fh=io.open(""..name,"wb")
  for a=0xff0000,0xffffff do fh:write(string.char(mem:read_u8(a))) end
  fh:close()
end
