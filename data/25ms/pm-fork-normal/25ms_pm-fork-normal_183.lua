--[[

discord.gg/25ms

--]]
local K,v do local W=math.floor local N=math.random local Q=table.remove local A=string.char local P=0 local X=2 local j={}local g={}local r=0 local l={}for K=1,256,1 do(l)[K]=K end repeat local K=N(1,#l)local v=Q(l,K);(g)[v]=A(v-1)until#l==0 local w={}local function J()if#w==0 then P=(P*137+25770811371251)%35184372088832 repeat X=(X*45)%257 until X~=1 local K=X%32 local v=(W(P/2^(13-(X-K)/32))%4294967296.0)/2^K local N=W((v%1)*4294967296.0)+W(v)local Q=N%65536 local A=(N-Q)/65536 local j=Q%256 local g=(Q-j)/256 local r=A%256 local l=(A-r)/256 w={j;g,r,l}end return table.remove(w)end local h={}v=setmetatable({},{__index=h,__metatable=nil})function K(v,W)local N=h if(N)[W]then else w={}local K=g P=W%35184372088832 X=W%255+2 local Q=string.len(v);(N)[W]=""local A=69 for Q=1,Q,1 do A=((string.byte(v,Q)+J())+A)%256;(N)[W]=(N)[W]..(K)[A+1]end end return W end end print((v)[K("\159\000",31268831523536)])