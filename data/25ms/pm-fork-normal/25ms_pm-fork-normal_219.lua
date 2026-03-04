--[[

discord.gg/25ms

--]]
local W,E do local u=math.floor local D=math.random local c=table.remove local a=string.char local o=0 local y=2 local F={}local s={}local g=0 local z={}for E=1,256,1 do(z)[E]=E end repeat local E=D(1,#z)local W=c(z,E);(s)[W]=a(W-1)until#z==0 local R={}local function v()if#R==0 then o=(o*61+29672709634351)%35184372088832 repeat y=(y*150)%257 until y~=1 local E=y%32 local W=(u(o/2^(13-(y-E)/32))%4294967296.0)/2^E local D=u((W%1)*4294967296.0)+u(W)local c=D%65536 local a=(D-c)/65536 local F=c%256 local s=(c-F)/256 local g=a%256 local z=(a-g)/256 R={F,s,g;z}end return table.remove(R)end local Y={}W=setmetatable({},{__index=Y,__metatable=nil})function E(W,u)local D=Y if(D)[u]then else R={}local E=s o=u%35184372088832 y=u%255+2 local c=string.len(W);(D)[u]=""local a=185 for c=1,c,1 do a=((string.byte(W,c)+v())+a)%256;(D)[u]=(D)[u]..(E)[a+1]end end return u end end print((W)[E("QJ",26797293020741)])