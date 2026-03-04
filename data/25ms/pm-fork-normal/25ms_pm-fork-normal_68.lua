--[[

obfuscated @ discord.gg/25ms

--]]
local I,M do local O,S,T,h,L,r,o,J,P,U=math.floor,math.random,table.remove,string.char,0,2,{},{},0,{}for I=1,256,1 do(U)[I]=I end repeat local I=S(1,#U)local M=T(U,I);(J)[M]=h(M-1)until#U==0 local E={}local function b()if#E==0 then L=(L*13+22937679844857)%35184372088832 repeat r=(r*177)%257 until r~=1 local I=r%32 local M=(O(L/2^(13-(r-I)/32))%4294967296.0)/2^I local S=O((M%1)*4294967296.0)+O(M)local T=S%65536 local h=(S-T)/65536 local o=T%256 local J=(T-o)/256 local P=h%256 local U=(h-P)/256 E={o;J;P;U}end return table.remove(E)end local c={}M=setmetatable({},{__index=c,__metatable=false})function I(M,O)local S=c if(S)[O]then else E={}local I=J L=O%35184372088832 r=O%255+2 local T=string.len(M);(S)[O]=``local h=7 for T=1,T,1 do h=((string.byte(M,T)+b())+h)%256;(S)[O]=(S)[O]..(I)[h+1]end end return O end end x=1