--[[

obfuscated @ discord.gg/25ms

--]]
local C,u do local s=math.floor local J=math.random local G=table.remove local t=string.char local r=0 local y=2 local U={}local z={}local g=0 local w={}for C=1,256,1 do(w)[C]=C end repeat local C=J(1,#w)local u=G(w,C);(z)[u]=t(u-1)until#w==0 local E={}local function h()if#E==0 then r=(r*125+3743174934991)%35184372088832 repeat y=(y*194)%257 until y~=1 local C=y%32 local u=(s(r/2^(13-(y-C)/32))%4294967296.0)/2^C local J=s((u%1)*4294967296.0)+s(u)local G=J%65536 local t=(J-G)/65536 local U=G%256 local z=(G-U)/256 local g=t%256 local w=(t-g)/256 E={U,z;g;w}end return table.remove(E)end local m={}u=setmetatable({},{__index=m,__metatable=nil})function C(u,s)local J=m if(J)[s]then else E={}local C=z r=s%35184372088832 y=s%255+2 local G=string.len(u);(J)[s]=""local t=119 for G=1,G,1 do t=((string.byte(u,G)+h())+t)%256;(J)[s]=(J)[s]..(C)[t+1]end end return s end end print((u)[C("d\".",19168003803911)])