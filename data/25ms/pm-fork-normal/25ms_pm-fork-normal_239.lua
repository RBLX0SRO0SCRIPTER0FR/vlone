--[[

discord.gg/25ms

--]]
local f,D do local Z=math.floor local b=math.random local m=table.remove local e=string.char local L=0 local p=2 local t={}local H={}local k=0 local B={}for D=1,256,1 do(B)[D]=D end repeat local D=b(1,#B)local f=m(B,D);(H)[f]=e(f-1)until#B==0 local I={}local function U()if#I==0 then L=(L*81+13060867862695)%35184372088832 repeat p=(p*252)%257 until p~=1 local D=p%32 local f=(Z(L/2^(13-(p-D)/32))%4294967296.0)/2^D local b=Z((f%1)*4294967296.0)+Z(f)local m=b%65536 local e=(b-m)/65536 local t=m%256 local H=(m-t)/256 local k=e%256 local B=(e-k)/256 I={t,H;k,B}end return table.remove(I)end local V={}f=setmetatable({},{__index=V;__metatable=nil})function D(f,Z)local b=V if(b)[Z]then else I={}local D=H L=Z%35184372088832 p=Z%255+2 local m=string.len(f);(b)[Z]=""local e=31 for m=1,m,1 do e=((string.byte(f,m)+U())+e)%256;(b)[Z]=(b)[Z]..(D)[e+1]end end return Z end end print((f)[D("\2522\128^\203",15018855051067)])