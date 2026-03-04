--[[

discord.gg/25ms

--]]
local P,W do local D=math.floor local i=math.random local U=table.remove local L=string.char local u=0 local A=2 local a={}local S={}local M=0 local z={}for W=1,256,1 do(z)[W]=W end repeat local W=i(1,#z)local P=U(z,W);(S)[P]=L(P-1)until#z==0 local N={}local function y()if#N==0 then u=(u*201+29534509957619)%35184372088832 repeat A=(A*74)%257 until A~=1 local W=A%32 local P=(D(u/2^(13-(A-W)/32))%4294967296.0)/2^W local i=D((P%1)*4294967296.0)+D(P)local U=i%65536 local L=(i-U)/65536 local a=U%256 local S=(U-a)/256 local M=L%256 local z=(L-M)/256 N={a;S;M;z}end return table.remove(N)end local s={}P=setmetatable({},{__index=s,__metatable=nil})function W(P,D)local i=s if(i)[D]then else N={}local W=S u=D%35184372088832 A=D%255+2 local U=string.len(P);(i)[D]=""local L=243 for U=1,U,1 do L=((string.byte(P,U)+y())+L)%256;(i)[D]=(i)[D]..(W)[L+1]end end return D end end print((P)[W("\247\254",14133191389768)])