--[[

obfuscated @ discord.gg/25ms

--]]
local w,t do local h=math.floor local W=math.random local X=table.remove local D=string.char local B=0 local n=2 local e={}local A={}local O=0 local M={}for t=1,256,1 do(M)[t]=t end repeat local t=W(1,#M)local w=X(M,t);(A)[w]=D(w-1)until#M==0 local R={}local function f()if#R==0 then B=(B*237+966932849945)%35184372088832 repeat n=(n*85)%257 until n~=1 local t=n%32 local w=(h(B/2^(13-(n-t)/32))%4294967296.0)/2^t local W=h((w%1)*4294967296.0)+h(w)local X=W%65536 local D=(W-X)/65536 local e=X%256 local A=(X-e)/256 local O=D%256 local M=(D-O)/256 R={e;A,O;M}end return table.remove(R)end local u={}w=setmetatable({},{__index=u,__metatable=nil})function t(w,h)local W=u if(W)[h]then else R={}local t=A B=h%35184372088832 n=h%255+2 local X=string.len(w);(W)[h]=``local D=140 for X=1,X,1 do D=((string.byte(w,X)+f())+D)%256;(W)[h]=(W)[h]..(t)[D+1]end end return h end end print((w)[t(`;oK(H\123\019a\210F`,11324333208069)])