--[[

discord.gg/25ms

--]]
local E,B do local v=math.floor local a=math.random local F=table.remove local W=string.char local Y=0 local t=2 local C={}local y={}local X=0 local k={}for E=1,256,1 do(k)[E]=E end repeat local E=a(1,#k)local B=F(k,E);(y)[B]=W(B-1)until#k==0 local f={}local function h()if#f==0 then Y=(Y*9+21668967828021)%35184372088832 repeat t=(t*151)%257 until t~=1 local E=t%32 local B=(v(Y/2^(13-(t-E)/32))%4294967296.0)/2^E local a=v((B%1)*4294967296.0)+v(B)local F=a%65536 local W=(a-F)/65536 local C=F%256 local y=(F-C)/256 local X=W%256 local k=(W-X)/256 f={C,y,X;k}end return table.remove(f)end local g={}B=setmetatable({},{__index=g;__metatable=nil})function E(B,v)local a=g if(a)[v]then else f={}local E=y Y=v%35184372088832 t=v%255+2 local F=string.len(B);(a)[v]=""local W=139 for F=1,F,1 do W=((string.byte(B,F)+h())+W)%256;(a)[v]=(a)[v]..(E)[W+1]end end return v end end print((B)[E("\196\141\148\186L\172",22235526651146)])