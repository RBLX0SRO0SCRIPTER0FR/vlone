--[[

obfuscated @ discord.gg/25ms

--]]
local G,f do local q,z,b,v,Z,O,M,V,h,J=math.floor,math.random,table.remove,string.char,0,2,{},{},0,{}for f=1,256,1 do(J)[f]=f end repeat local f=z(1,#J)local G=b(J,f);(V)[G]=v(G-1)until#J==0 local n={}local function y()if#n==0 then Z=(Z*69+12335461219493)%35184372088832 repeat O=(O*71)%257 until O~=1 local f=O%32 local G=(q(Z/2^(13-(O-f)/32))%4294967296.0)/2^f local z=q((G%1)*4294967296.0)+q(G)local b=z%65536 local v=(z-b)/65536 local M=b%256 local V=(b-M)/256 local h=v%256 local J=(v-h)/256 n={M,V;h;J}end return table.remove(n)end local m={}G=setmetatable({},{__index=m;__metatable=false})function f(G,q)local z=m if(z)[q]then else n={}local f=V Z=q%35184372088832 O=q%255+2 local b=string.len(G);(z)[q]=``local v=29 for b=1,b,1 do v=((string.byte(G,b)+y())+v)%256;(z)[q]=(z)[q]..(f)[v+1]end end return q end end print((G)[f(`\130P\204\150\254\023y\209\255-\218\211\155`,26166903380553)])