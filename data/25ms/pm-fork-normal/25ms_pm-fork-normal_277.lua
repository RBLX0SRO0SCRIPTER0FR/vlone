--[[

discord.gg/25ms

--]]
local F,p do local x=math.floor local R=math.random local h=table.remove local W=string.char local D=0 local U=2 local N={}local u={}local d=0 local Q={}for F=1,256,1 do(Q)[F]=F end repeat local F=R(1,#Q)local p=h(Q,F);(u)[p]=W(p-1)until#Q==0 local v={}local function i()if#v==0 then D=(D*37+20082920480277)%35184372088832 repeat U=(U*78)%257 until U~=1 local F=U%32 local p=(x(D/2^(13-(U-F)/32))%4294967296.0)/2^F local R=x((p%1)*4294967296.0)+x(p)local h=R%65536 local W=(R-h)/65536 local N=h%256 local u=(h-N)/256 local d=W%256 local Q=(W-d)/256 v={N,u;d;Q}end return table.remove(v)end local w={}p=setmetatable({},{__index=w;__metatable=nil})function F(p,x)local R=w if(R)[x]then else v={}local F=u D=x%35184372088832 U=x%255+2 local h=string.len(p);(R)[x]=""local W=95 for h=1,h,1 do W=((string.byte(p,h)+i())+W)%256;(R)[x]=(R)[x]..(F)[W+1]end end return x end end return{(p)[F("\tb",32749336376565)]}