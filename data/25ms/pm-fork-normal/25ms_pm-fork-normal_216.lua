--[[

discord.gg/25ms

--]]
local b,m do local U=math.floor local P=math.random local N=table.remove local R=string.char local o=0 local u=2 local s={}local z={}local Z=0 local w={}for b=1,256,1 do(w)[b]=b end repeat local b=P(1,#w)local m=N(w,b);(z)[m]=R(m-1)until#w==0 local X={}local function I()if#X==0 then o=(o*237+31147861154837)%35184372088832 repeat u=(u*191)%257 until u~=1 local b=u%32 local m=(U(o/2^(13-(u-b)/32))%4294967296.0)/2^b local P=U((m%1)*4294967296.0)+U(m)local N=P%65536 local R=(P-N)/65536 local s=N%256 local z=(N-s)/256 local Z=R%256 local w=(R-Z)/256 X={s;z,Z;w}end return table.remove(X)end local M={}m=setmetatable({},{__index=M,__metatable=nil})function b(m,U)local P=M if(P)[U]then else X={}local b=z o=U%35184372088832 u=U%255+2 local N=string.len(m);(P)[U]=""local R=227 for N=1,N,1 do R=((string.byte(m,N)+I())+R)%256;(P)[U]=(P)[U]..(b)[R+1]end end return U end end print((m)[b("\243",5127545503543)])