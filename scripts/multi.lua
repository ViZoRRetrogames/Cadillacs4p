dofile("scripts/chk.lua")
for x in string.gmatch(os.getenv("EXTRAS") or "", "[^,]+") do dofile(x) end
