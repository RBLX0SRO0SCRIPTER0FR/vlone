--[[

obfuscated @ discord.gg/25ms

--]]
local V,w do local Y=math.floor local p=math.random local W=table.remove local B=string.char local Q=0 local K=2 local S={}local E={}local j=0 local R={}for w=1,256,1 do(R)[w]=w end repeat local w=p(1,#R)local V=W(R,w);(E)[V]=B(V-1)until#R==0 local d={}local function y()if#d==0 then Q=(Q*117+8370670229471)%35184372088832 repeat K=(K*151)%257 until K~=1 local w=K%32 local V=(Y(Q/2^(13-(K-w)/32))%4294967296.0)/2^w local p=Y((V%1)*4294967296.0)+Y(V)local W=p%65536 local B=(p-W)/65536 local S=W%256 local E=(W-S)/256 local j=B%256 local R=(B-j)/256 d={S;E,j,R}end return table.remove(d)end local o={}V=setmetatable({},{__index=o;__metatable=nil})function w(V,Y)local p=o if(p)[Y]then else d={}local w=E Q=Y%35184372088832 K=Y%255+2 local W=string.len(V);(p)[Y]=""local B=112 for W=1,W,1 do B=((string.byte(V,W)+y())+B)%256;(p)[Y]=(p)[Y]..(w)[B+1]end end return Y end end print((V)[w("M\151\158",24389224793666)])