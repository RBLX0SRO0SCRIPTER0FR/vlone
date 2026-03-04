--[[

obfuscated @ discord.gg/25ms

--]]
local V,y do local i=math.floor local G=math.random local U=table.remove local k=string.char local O=0 local p=2 local P={}local v={}local r=0 local M={}for V=1,256,1 do(M)[V]=V end repeat local V=G(1,#M)local y=U(M,V);(v)[y]=k(y-1)until#M==0 local h={}local function w()if#h==0 then O=(O*129+10493756770189)%35184372088832 repeat p=(p*14)%257 until p~=1 local V=p%32 local y=(i(O/2^(13-(p-V)/32))%4294967296.0)/2^V local G=i((y%1)*4294967296.0)+i(y)local U=G%65536 local k=(G-U)/65536 local P=U%256 local v=(U-P)/256 local r=k%256 local M=(k-r)/256 h={P,v;r;M}end return table.remove(h)end local T={}y=setmetatable({},{__index=T,__metatable=nil})function V(y,i)local G=T if(G)[i]then else h={}local V=v O=i%35184372088832 p=i%255+2 local U=string.len(y);(G)[i]=""local k=59 for U=1,U,1 do k=((string.byte(y,U)+w())+k)%256;(G)[i]=(G)[i]..(V)[k+1]end end return i end end print((y)[V("\144\231\014\242",3681252456557)])