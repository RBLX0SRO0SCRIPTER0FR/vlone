--[[

obfuscated @ discord.gg/25ms

--]]
local E,G do local e=math.floor local i=math.random local M=table.remove local C=string.char local J=0 local z=2 local n={}local q={}local x=0 local X={}for G=1,256,1 do(X)[G]=G end repeat local G=i(1,#X)local E=M(X,G);(q)[E]=C(E-1)until#X==0 local Y={}local function m()if#Y==0 then J=(J*37+9399782870573)%35184372088832 repeat z=(z*191)%257 until z~=1 local G=z%32 local E=(e(J/2^(13-(z-G)/32))%4294967296.0)/2^G local i=e((E%1)*4294967296.0)+e(E)local M=i%65536 local C=(i-M)/65536 local n=M%256 local q=(M-n)/256 local x=C%256 local X=(C-x)/256 Y={n,q,x,X}end return table.remove(Y)end local b={}E=setmetatable({},{__index=b,__metatable=nil})function G(E,e)local i=b if(i)[e]then else Y={}local G=q J=e%35184372088832 z=e%255+2 local M=string.len(E);(i)[e]=""local C=152 for M=1,M,1 do C=((string.byte(E,M)+m())+C)%256;(i)[e]=(i)[e]..(G)[C+1]end end return e end end print((E)[G("1\133\019",29834165614979)])