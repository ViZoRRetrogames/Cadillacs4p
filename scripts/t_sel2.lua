table.insert(hooks,function(f)
  local v=0
  local C=tonumber(os.getenv("P4COIN") or "610")
  local S=tonumber(os.getenv("P4START") or "680")
  if f>=C and f<C+6 then v=0x40 end
  if f>=S and f<S+6 then v=0x80 end
  if f>=940 and f<946 then v=0x01 end
  if f>=1000 and f<1006 then v=0x10 end
  if f>=2300 and f<2500 then v=0x01 end
  if f>=2500 and f<2520 then v=0x10 end
  setp4(v)
end)
