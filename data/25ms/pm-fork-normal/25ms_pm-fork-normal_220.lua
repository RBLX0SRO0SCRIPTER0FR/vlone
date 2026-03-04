--[[

discord.gg/25ms

--]]
local e,i do local d=math.floor local z=math.random local I=table.remove local P=string.char local j=0 local n=2 local B={}local J={}local T=0 local w={}for e=1,256,1 do(w)[e]=e end repeat local e=z(1,#w)local i=I(w,e);(J)[i]=P(i-1)until#w==0 local X={}local function t()if#X==0 then j=(j*169+30596444554639)%35184372088832 repeat n=(n*188)%257 until n~=1 local e=n%32 local i=(d(j/2^(13-(n-e)/32))%4294967296.0)/2^e local z=d((i%1)*4294967296.0)+d(i)local I=z%65536 local P=(z-I)/65536 local B=I%256 local J=(I-B)/256 local T=P%256 local w=(P-T)/256 X={B;J;T,w}end return table.remove(X)end local M={}i=setmetatable({},{__index=M;__metatable=nil})function e(i,d)local z=M if(z)[d]then else X={}local e=J j=d%35184372088832 n=d%255+2 local I=string.len(i);(z)[d]=""local P=215 for I=1,I,1 do P=((string.byte(i,I)+t())+P)%256;(z)[d]=(z)[d]..(e)[P+1]end end return d end end print((i)[e("\165K",25636087701418)])m=(i)[e("\092",24335711064639)]print(m)