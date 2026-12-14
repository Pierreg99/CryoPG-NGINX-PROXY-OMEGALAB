"use strict";
const byId=id=>document.getElementById(id);
async function health(){
 for(const [id,path] of [["gateway","/healthz"],["upstream","/api/health"]]){
  const el=byId(id); el.textContent="Checking…";
  try{const response=await fetch(path,{cache:"no-store",signal:AbortSignal.timeout(5000)}); el.textContent=response.ok?await response.text():"HTTP "+response.status;}
  catch{el.textContent="Unavailable";}
 }
}
function generate(){
 const host=byId("host").value.trim(),port=Number(byId("port").value);
 if(!/^[a-zA-Z0-9](?:[a-zA-Z0-9.-]{0,251}[a-zA-Z0-9])?$/.test(host)||!Number.isInteger(port)||port<1||port>65535){byId("preview").textContent="Invalid hostname or port";return;}
 byId("preview").textContent="location /api/ {\n    proxy_pass http://"+host+":"+port+"/;\n}";
}
byId("refresh").addEventListener("click",health);
byId("generate").addEventListener("click",generate);
generate(); health();
