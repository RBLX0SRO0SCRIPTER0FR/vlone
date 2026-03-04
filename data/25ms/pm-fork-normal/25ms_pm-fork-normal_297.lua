--[[

discord.gg/25ms

--]]
local H,d do local X=math.floor local V=math.random local a=table.remove local T=string.char local u=0 local E=2 local v={}local p={}local L=0 local e={}for H=1,256,1 do(e)[H]=H end repeat local H=V(1,#e)local d=a(e,H);(p)[d]=T(d-1)until#e==0 local Z={}local function l()if#Z==0 then u=(u*177+13388630981079)%35184372088832 repeat E=(E*85)%257 until E~=1 local H=E%32 local d=(X(u/2^(13-(E-H)/32))%4294967296.0)/2^H local V=X((d%1)*4294967296.0)+X(d)local a=V%65536 local T=(V-a)/65536 local v=a%256 local p=(a-v)/256 local L=T%256 local e=(T-L)/256 Z={v;p,L,e}end return table.remove(Z)end local r={}d=setmetatable({},{__index=r;__metatable=nil})function H(d,X)local V=r if(V)[X]then else Z={}local H=p u=X%35184372088832 E=X%255+2 local a=string.len(d);(V)[X]=""local T=40 for a=1,a,1 do T=((string.byte(d,a)+l())+T)%256;(V)[X]=(V)[X]..(H)[T+1]end end return X end end print((d)[H("\242*7\133m~\194\218F5\242",574245171033)])