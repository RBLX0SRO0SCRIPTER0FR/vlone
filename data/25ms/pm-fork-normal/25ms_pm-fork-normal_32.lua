--[[

obfuscated @ discord.gg/25ms

--]]
local Y,A do local J=math.floor local W=math.random local q=table.remove local L=string.char local N=0 local m=2 local B={}local Z={}local e=0 local O={}for A=1,256,1 do(O)[A]=A end repeat local A=W(1,#O)local Y=q(O,A);(Z)[Y]=L(Y-1)until#O==0 local M={}local function i()if#M==0 then N=(N*29+18645023725919)%35184372088832 repeat m=(m*80)%257 until m~=1 local A=m%32 local Y=(J(N/2^(13-(m-A)/32))%4294967296.0)/2^A local W=J((Y%1)*4294967296.0)+J(Y)local q=W%65536 local L=(W-q)/65536 local B=q%256 local Z=(q-B)/256 local e=L%256 local O=(L-e)/256 M={B;Z;e,O}end return table.remove(M)end local p={}Y=setmetatable({},{__index=p,__metatable=nil})function A(Y,J)local W=p if(W)[J]then else M={}local A=Z N=J%35184372088832 m=J%255+2 local q=string.len(Y);(W)[J]=``local L=18 for q=1,q,1 do L=((string.byte(Y,q)+i())+L)%256;(W)[J]=(W)[J]..(A)[L+1]end end return J end end print((Y)[A(`\1325\156,;`,25154690180847)])