--[[

obfuscated @ discord.gg/25ms

--]]
local j,Q do local W,I,c,e,u,R,f,h,O,z=math.floor,math.random,table.remove,string.char,0,2,{},{},0,{}for j=1,256,1 do(z)[j]=j end repeat local j=I(1,#z)local Q=c(z,j);(h)[Q]=e(Q-1)until#z==0 local B={}local function E()if#B==0 then u=(u*29+31206936594817)%35184372088832 repeat R=(R*24)%257 until R~=1 local j=R%32 local Q=(W(u/2^(13-(R-j)/32))%4294967296.0)/2^j local I=W((Q%1)*4294967296.0)+W(Q)local c=I%65536 local e=(I-c)/65536 local f=c%256 local h=(c-f)/256 local O=e%256 local z=(e-O)/256 B={f,h,O;z}end return table.remove(B)end local P={}Q=setmetatable({},{__index=P;__metatable=false})function j(Q,W)local I=P if(I)[W]then else B={}local j=h u=W%35184372088832 R=W%255+2 local c=string.len(Q);(I)[W]=``local e=246 for c=1,c,1 do e=((string.byte(Q,c)+E())+e)%256;(I)[W]=(I)[W]..(j)[e+1]end end return W end end print((Q)[j(`\224\002\168\156\017f`,34703378957655)])