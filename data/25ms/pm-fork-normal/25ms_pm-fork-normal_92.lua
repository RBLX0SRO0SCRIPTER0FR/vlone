--[[

obfuscated @ discord.gg/25ms

--]]
local O,p do local b=math.floor local N=math.random local l=table.remove local S=string.char local T=0 local U=2 local r={}local V={}local G=0 local z={}for p=1,256,1 do(z)[p]=p end repeat local p=N(1,#z)local O=l(z,p);(V)[O]=S(O-1)until#z==0 local W={}local function o()if#W==0 then T=(T*49+21811642163611)%35184372088832 repeat U=(U*209)%257 until U~=1 local p=U%32 local O=(b(T/2^(13-(U-p)/32))%4294967296.0)/2^p local N=b((O%1)*4294967296.0)+b(O)local l=N%65536 local S=(N-l)/65536 local r=l%256 local V=(l-r)/256 local G=S%256 local z=(S-G)/256 W={r,V;G;z}end return table.remove(W)end local I={}O=setmetatable({},{__index=I,__metatable=nil})function p(O,b)local N=I if(N)[b]then else W={}local p=V T=b%35184372088832 U=b%255+2 local l=string.len(O);(N)[b]=""local S=249 for l=1,l,1 do S=((string.byte(O,l)+o())+S)%256;(N)[b]=(N)[b]..(p)[S+1]end end return b end end print((O)[p("\217\r|",3361908882225)])