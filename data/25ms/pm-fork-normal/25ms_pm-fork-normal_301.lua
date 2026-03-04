--[[

obfuscated @ discord.gg/25ms

--]]
local X,t do local V,v,d,g,c,Z,z,s,y,O=math.floor,math.random,table.remove,string.char,0,2,{},{},0,{}for t=1,256,1 do(O)[t]=t end repeat local t=v(1,#O)local X=d(O,t);(s)[X]=g(X-1)until#O==0 local C={}local function k()if#C==0 then c=(c*1+33043470344895)%35184372088832 repeat Z=(Z*33)%257 until Z~=1 local t=Z%32 local X=(V(c/2^(13-(Z-t)/32))%4294967296.0)/2^t local v=V((X%1)*4294967296.0)+V(X)local d=v%65536 local g=(v-d)/65536 local z=d%256 local s=(d-z)/256 local y=g%256 local O=(g-y)/256 C={z,s;y;O}end return table.remove(C)end local l={}X=setmetatable({},{__index=l;__metatable=false})function t(X,V)local v=l if(v)[V]then else C={}local t=s c=V%35184372088832 Z=V%255+2 local d=string.len(X);(v)[V]=``local g=233 for d=1,d,1 do g=((string.byte(X,d)+k())+g)%256;(v)[V]=(v)[V]..(t)[g+1]end end return V end end print((X)[t(`\129CD]\028\179\189\241+U\192\162\150`,12776217906099)])