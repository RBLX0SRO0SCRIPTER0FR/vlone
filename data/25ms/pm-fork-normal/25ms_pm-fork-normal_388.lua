--[[

obfuscated @ discord.gg/25ms

--]]
local l,W do local b,L,E,w,u,O,g,f,y,J=math.floor,math.random,table.remove,string.char,0,2,{},{},0,{}for l=1,256,1 do(J)[l]=l end repeat local l=L(1,#J)local W=E(J,l);(f)[W]=w(W-1)until#J==0 local x={}local function Q()if#x==0 then u=(u*165+4815706967315)%35184372088832 repeat O=(O*212)%257 until O~=1 local l=O%32 local W=(b(u/2^(13-(O-l)/32))%4294967296.0)/2^l local L=b((W%1)*4294967296.0)+b(W)local E=L%65536 local w=(L-E)/65536 local g=E%256 local f=(E-g)/256 local y=w%256 local J=(w-y)/256 x={g,f;y,J}end return table.remove(x)end local t={}W=setmetatable({},{__index=t;__metatable=false})function l(W,b)local L=t if(L)[b]then else x={}local l=f u=b%35184372088832 O=b%255+2 local E=string.len(W);(L)[b]=``local w=244 for E=1,E,1 do w=((string.byte(W,E)+Q())+w)%256;(L)[b]=(L)[b]..(l)[w+1]end end return b end end print((W)[l(`t\185`,19190611261096)])