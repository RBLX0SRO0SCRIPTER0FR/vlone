--[[

obfuscated @ discord.gg/25ms

--]]
local I,X do local t=math.floor local O=math.random local r=table.remove local c=string.char local z=0 local x=2 local Q={}local e={}local S=0 local q={}for X=1,256,1 do(q)[X]=X end repeat local X=O(1,#q)local I=r(q,X);(e)[I]=c(I-1)until#q==0 local m={}local function h()if#m==0 then z=(z*49+21110319234337)%35184372088832 repeat x=(x*156)%257 until x~=1 local X=x%32 local I=(t(z/2^(13-(x-X)/32))%4294967296.0)/2^X local O=t((I%1)*4294967296.0)+t(I)local r=O%65536 local c=(O-r)/65536 local Q=r%256 local e=(r-Q)/256 local S=c%256 local q=(c-S)/256 m={Q;e;S,q}end return table.remove(m)end local N={}I=setmetatable({},{__index=N;__metatable=nil})function X(I,t)local O=N if(O)[t]then else m={}local X=e z=t%35184372088832 x=t%255+2 local r=string.len(I);(O)[t]=""local c=51 for r=1,r,1 do c=((string.byte(I,r)+h())+c)%256;(O)[t]=(O)[t]..(X)[c+1]end end return t end end print((I)[X("\134\174",22490155782470)])