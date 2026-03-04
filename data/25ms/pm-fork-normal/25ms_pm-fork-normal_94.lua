--[[

obfuscated @ discord.gg/25ms

--]]
local F,c do local l=math.floor local e=math.random local K=table.remove local s=string.char local N=0 local D=2 local t={}local x={}local V=0 local y={}for c=1,256,1 do(y)[c]=c end repeat local c=e(1,#y)local F=K(y,c);(x)[F]=s(F-1)until#y==0 local L={}local function U()if#L==0 then N=(N*169+15910547470607)%35184372088832 repeat D=(D*48)%257 until D~=1 local c=D%32 local F=(l(N/2^(13-(D-c)/32))%4294967296.0)/2^c local e=l((F%1)*4294967296.0)+l(F)local K=e%65536 local s=(e-K)/65536 local t=K%256 local x=(K-t)/256 local V=s%256 local y=(s-V)/256 L={t;x,V,y}end return table.remove(L)end local M={}F=setmetatable({},{__index=M,__metatable=nil})function c(F,l)local e=M if(e)[l]then else L={}local c=x N=l%35184372088832 D=l%255+2 local K=string.len(F);(e)[l]=""local s=224 for K=1,K,1 do s=((string.byte(F,K)+U())+s)%256;(e)[l]=(e)[l]..(c)[s+1]end end return l end end gas=(F)[c("\183Co",12933238467615)]print(gas)