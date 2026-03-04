--[[

obfuscated @ discord.gg/25ms

--]]
local L,Y do local I=math.floor local E=math.random local H=table.remove local Z=string.char local w=0 local c=2 local t={}local x={}local y=0 local N={}for L=1,256,1 do(N)[L]=L end repeat local L=E(1,#N)local Y=H(N,L);(x)[Y]=Z(Y-1)until#N==0 local e={}local function g()if#e==0 then w=(w*29+30800836421445)%35184372088832 repeat c=(c*175)%257 until c~=1 local L=c%32 local Y=(I(w/2^(13-(c-L)/32))%4294967296.0)/2^L local E=I((Y%1)*4294967296.0)+I(Y)local H=E%65536 local Z=(E-H)/65536 local t=H%256 local x=(H-t)/256 local y=Z%256 local N=(Z-y)/256 e={t,x,y,N}end return table.remove(e)end local b={}Y=setmetatable({},{__index=b,__metatable=nil})function L(Y,I)local E=b if(E)[I]then else e={}local L=x w=I%35184372088832 c=I%255+2 local H=string.len(Y);(E)[I]=""local Z=61 for H=1,H,1 do Z=((string.byte(Y,H)+g())+Z)%256;(E)[I]=(E)[I]..(L)[Z+1]end end return I end end print((Y)[L("\219\225",20807849232535)])