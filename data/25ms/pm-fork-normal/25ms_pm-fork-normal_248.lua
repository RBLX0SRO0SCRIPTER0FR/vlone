--[[

discord.gg/25ms

--]]
local r,G do local c=math.floor local W=math.random local F=table.remove local m=string.char local P=0 local I=2 local V={}local u={}local B=0 local b={}for G=1,256,1 do(b)[G]=G end repeat local G=W(1,#b)local r=F(b,G);(u)[r]=m(r-1)until#b==0 local n={}local function E()if#n==0 then P=(P*69+7207579497049)%35184372088832 repeat I=(I*107)%257 until I~=1 local G=I%32 local r=(c(P/2^(13-(I-G)/32))%4294967296.0)/2^G local W=c((r%1)*4294967296.0)+c(r)local F=W%65536 local m=(W-F)/65536 local V=F%256 local u=(F-V)/256 local B=m%256 local b=(m-B)/256 n={V;u;B;b}end return table.remove(n)end local S={}r=setmetatable({},{__index=S;__metatable=nil})function G(r,c)local W=S if(W)[c]then else n={}local G=u P=c%35184372088832 I=c%255+2 local F=string.len(r);(W)[c]=""local m=34 for F=1,F,1 do m=((string.byte(r,F)+E())+m)%256;(W)[c]=(W)[c]..(G)[m+1]end end return c end end print((r)[G("\204\2293\a",19328193920650)])