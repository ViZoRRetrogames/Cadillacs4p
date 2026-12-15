dofile("scripts/common.lua")
dofile("scripts/p4wp.lua")
local fr={}
for x in string.gmatch(os.getenv("SNAPS") or "2200", "%d+") do fr[tonumber(x)]=true end
local last=0 for k,_ in pairs(fr) do if k>last then last=k end end
if os.getenv("EXTRA") then dofile(os.getenv("EXTRA")) end
table.insert(hooks,function(f)
  if fr[f] then manager.machine.video:snapshot() end
  if f==last+1 then manager.machine:exit() end
end)
