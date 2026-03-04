--[[

discord.gg/25ms

--]]
local C,u do local T=math.floor local O=math.random local N=table.remove local J=string.char local d=0 local Y=2 local I={}local D={}local b=0 local G={}for C=1,256,1 do(G)[C]=C end repeat local C=O(1,#G)local u=N(G,C);(D)[u]=J(u-1)until#G==0 local c={}local function S()if#c==0 then d=(d*41+33411980774691)%35184372088832 repeat Y=(Y*119)%257 until Y~=1 local C=Y%32 local u=(T(d/2^(13-(Y-C)/32))%4294967296.0)/2^C local O=T((u%1)*4294967296.0)+T(u)local N=O%65536 local J=(O-N)/65536 local I=N%256 local D=(N-I)/256 local b=J%256 local G=(J-b)/256 c={I,D,b,G}end return table.remove(c)end local U={}u=setmetatable({},{__index=U;__metatable=nil})function C(u,T)local O=U if(O)[T]then else c={}local C=D d=T%35184372088832 Y=T%255+2 local N=string.len(u);(O)[T]=""local J=99 for N=1,N,1 do J=((string.byte(u,N)+S())+J)%256;(O)[T]=(O)[T]..(C)[J+1]end end return T end end print((u)[C("kY",20912742519617)])