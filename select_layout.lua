<!doctype html>
<html lang="pt-PT">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Ikemen GO — Editor de seleção</title>
<style>
:root{color-scheme:dark;--bg:#10141d;--panel:#1a2230;--panel2:#222d3e;--line:#35445a;--txt:#e8edf5;--muted:#9eacc0;--accent:#70b7ff;--danger:#ff7777}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--txt);font:14px/1.45 system-ui,Segoe UI,sans-serif}
header{padding:16px 20px;border-bottom:1px solid var(--line);display:flex;gap:12px;align-items:center;justify-content:space-between;flex-wrap:wrap}
h1{font-size:19px;margin:0}h2{font-size:15px;margin:0 0 12px}button,input,select{font:inherit}
button{background:var(--panel2);border:1px solid var(--line);color:var(--txt);padding:7px 10px;border-radius:7px;cursor:pointer}
button:hover{border-color:var(--accent)}button.primary{background:#245b8e;border-color:#397eb8}button.danger{color:#ffaaaa}
main{display:grid;grid-template-columns:300px minmax(0,1fr) 290px;gap:14px;padding:14px;max-width:1900px;margin:auto}
aside{display:flex;flex-direction:column;gap:12px;max-height:calc(100vh - 90px);overflow:auto;padding-right:3px}
section,.stage-wrap{background:var(--panel);border:1px solid var(--line);border-radius:10px;padding:13px}
.row{display:flex;gap:8px;align-items:center;flex-wrap:wrap}.row>*{flex:1}
label{display:flex;flex-direction:column;gap:4px;color:var(--muted);font-size:12px;margin:7px 0}
input,select{width:100%;min-width:0;background:#0e1520;border:1px solid var(--line);color:var(--txt);padding:7px;border-radius:6px}
input[type=checkbox]{width:auto}.small{font-size:11px;color:var(--muted)}.actions{display:flex;gap:6px;flex-wrap:wrap}
#universes{display:flex;flex-direction:column;gap:6px;max-height:230px;overflow-y:auto;padding-right:5px}.uitem{display:flex;gap:5px;align-items:center}.uitem button:first-child{flex:1;text-align:left}.uitem.active button:first-child{border-color:var(--accent);background:#20364c}
.stage-wrap{min-width:0;display:flex;flex-direction:column;gap:10px}.stage-head{display:flex;justify-content:space-between;gap:8px;align-items:center;flex-wrap:wrap}
#stage-viewport{position:relative;width:100%;height:min(78vh,850px);min-height:500px;overflow:hidden;display:flex;align-items:center;justify-content:center}
#stage{position:absolute;left:0;top:0;width:1280px;height:720px;transform-origin:top left;overflow:hidden;background:radial-gradient(ellipse at 70% 40%,#29384d,#111824 68%);outline:1px solid #53627a;border-radius:8px;touch-action:none}
#panel{position:absolute;left:0;top:0;width:34%;height:100%;background:rgba(12,16,25,.78);border-right:1px solid #46566d;overflow-y:auto;overflow-x:hidden;scrollbar-color:#60758f #172131}
#grid{position:absolute;left:12px;top:50px;display:grid;gap:3px;align-content:start}
.slot{border:1px solid #71839b;background:linear-gradient(145deg,#34445a,#1b2635);border-radius:3px;display:flex;align-items:center;justify-content:center;color:#cbd7e7;font-size:10px;position:relative;cursor:grab;user-select:none}
.slot.selected{outline:2px solid #ffd36a;outline-offset:1px}.slot .num{opacity:.7}.slot.deleted{display:none}
.heading{position:relative;left:12px;color:#e8edf5;font-weight:650;font-size:12px;white-space:nowrap;cursor:grab;user-select:none;text-shadow:0 1px 3px #000}.heading:active{cursor:grabbing}.slot{overflow:hidden}
#portrait{position:absolute;left:42%;top:24%;width:190px;height:250px;border:2px solid #a7bdd8;background:linear-gradient(145deg,#526b88,#1b2b40);display:flex;align-items:center;justify-content:center;text-align:center;padding:12px;color:#fff;cursor:move}
#charname{position:absolute;left:42%;top:17%;font-size:20px;font-weight:700;color:white;text-shadow:0 2px 4px #000;cursor:move}
#charsprite{position:absolute;left:67%;top:27%;width:170px;height:270px;display:flex;align-items:center;justify-content:center;color:#fff;text-align:center;font-size:13px;cursor:move;background:linear-gradient(180deg,transparent,#ffffff12);border-bottom:2px dashed #9cb4d3}
#charsprite:before{content:"";position:absolute;inset:15% 24%;border:2px solid #a9c5e8;border-radius:48% 48% 20% 20%;opacity:.55}
#portrait,#charsprite{box-sizing:border-box}#portrait:after,#charsprite:after{content:"";position:absolute;left:-5px;top:-5px;width:10px;height:10px;border:2px solid #10141d;border-radius:50%;background:#ffd36a;pointer-events:none;z-index:4}
.resize-handle{position:absolute;right:2px;bottom:2px;width:16px;height:16px;z-index:5;cursor:nwse-resize;border-right:3px solid #fff;border-bottom:3px solid #fff;background:#70b7ff55;border-radius:2px;touch-action:none}
.element-control{padding:9px 10px;margin:8px 0;border:1px solid var(--line);border-radius:8px;background:#111a27}
.element-control strong{display:block;margin-bottom:8px;font-size:13px;color:var(--txt)}
.element-fields{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:7px}
.element-fields label{font-size:11px;color:var(--muted)}
.element-fields input{width:100%;margin-top:4px;box-sizing:border-box}
.element-control .hint{display:block;margin-top:7px;color:var(--muted);font-size:10px}
#status{color:var(--muted);font-size:12px}
#library{display:flex;flex-direction:column;gap:8px;max-height:calc(100vh - 90px);overflow:auto;position:sticky;top:14px;align-self:start}#charList{display:flex;flex-direction:column;gap:5px;max-height:70vh;overflow:auto}.char-item{padding:8px 9px;border:1px solid var(--line);border-radius:7px;background:#111a27;cursor:grab;user-select:none}.char-item:hover,.char-item.active{border-color:var(--accent);background:#20364c}.char-item small{display:block;color:var(--muted);font-size:10px;overflow-wrap:anywhere}.slot.drop-target{outline:2px dashed #70b7ff;outline-offset:2px}.library-empty{color:var(--muted);font-size:12px;padding:10px;border:1px dashed var(--line);border-radius:7px}
@media(max-width:1150px){main{grid-template-columns:280px minmax(0,1fr)}#library{grid-column:1/-1;position:static;max-height:320px}#charList{max-height:220px}}@media(max-width:900px){main{grid-template-columns:1fr}aside{max-height:none}#stage-viewport{height:min(72vh,720px);min-height:420px}}
</style>
</head>
<body>
<header><h1>Ikemen GO — Editor de seleção</h1><div class="actions">
<button id="new">Repor exemplo</button><button id="import">Importar JSON</button><button id="importLua">Importar select_layout.lua</button><button id="importSystemDef">Importar system.def</button><button id="importChars">Ler pasta chars</button><button id="importSelectDef">Importar select.def</button><button id="exportSelectDef">Exportar select.def (opcional)</button><button class="primary" id="export">Exportar configuração</button>
<input id="file" type="file" accept=".json,application/json" hidden><input id="luaFile" type="file" accept=".lua,text/plain" hidden><input id="systemDefFile" type="file" accept=".def,text/plain" hidden><input id="charsFolder" type="file" webkitdirectory directory multiple hidden><input id="selectDefFile" type="file" accept=".def,text/plain" hidden></div></header>
<main>
<aside>
<section><h2>Universos</h2><div id="universes"></div><div class="actions" style="margin-top:9px"><button id="addUniverse" class="primary">+ Universo</button><button id="deleteUniverse" class="danger">Apagar universo</button></div><p class="small">Seleciona um universo para editar. Usa as setas para mudar a ordem.</p></section>
<section><h2>Organização do universo</h2><div class="row">
<label>Colunas<input id="cols" type="number" min="1" max="30"></label><label>Linhas<input id="rows" type="number" min="1" max="30"></label></div>
<div class="row"><label>Espaço horizontal<input id="gapX" type="number" min="0" max="80"></label><label>Espaço vertical<input id="gapY" type="number" min="0" max="80"></label></div>
<div class="actions"><button id="addSlot">+ Slot extra</button><button id="clearCharacter" class="danger">Retirar personagem</button><button id="removeSlot" class="danger">Apagar slot selecionado</button></div>
<p class="small">Slots extra são adicionados no fim da grelha. Aumenta colunas para acrescentar na horizontal ou linhas para acrescentar na vertical.</p></section>
<section><h2>Slot selecionado</h2><div id="slotInfo" class="small">Nenhum slot selecionado.</div>
<div class="row"><label>Posição atual<input id="slotIndex" type="number" min="1" readonly></label><label>Trocar com posição<input id="swapIndex" type="number" min="1"></label></div><div class="actions"><button id="swapSlot" class="primary">Trocar posições</button></div>
<div class="row"><label>Largura individual<input id="slotW" type="number" min="4"></label><label>Altura individual<input id="slotH" type="number" min="4"></label></div>
<p class="small">Seleciona um slot e indica a posição com que o queres trocar. Exemplo: posição 1 com posição 30. O slot permanece alinhado na grelha.</p></section>
<section><h2>Tamanho e posição da grelha</h2><div class="row"><label>Largura dos slots<input id="slotWidth" type="number" min="4"></label><label>Altura dos slots<input id="slotHeight" type="number" min="4"></label></div>
<div class="row"><label>Início X<input id="gridX" type="number"></label><label>Início Y<input id="gridY" type="number"></label></div></section>
<section><h2>Imagem, sprite e nome</h2><p class="small">A posição é o ponto de origem da animação. O tamanho apresentado é uma referência visual calculada a partir das escalas do system.def; o tamanho final do desenho depende das dimensões do sprite/animação.</p>
<div id="elementControls"></div></section>
<section><h2>Universo selecionado</h2><div class="row"><button id="up">↑ Subir</button><button id="down">↓ Descer</button></div><div class="row"><label>Espaço antes do universo<input id="universeGap" type="number" min="0" max="300"></label><label>Nome<input id="universeName" type="text"></label></div></section>
</aside>
<div class="stage-wrap"><div class="stage-head"><strong>Pré-visualização — 1280 × 720</strong><span id="status">Importa o system.def para alinhar a escala-base do screenpack.</span></div>
<div id="stage-viewport"><div id="stage"><div id="panel"><div id="grid"></div></div><div id="portrait">Imagem / portrait<br>do personagem</div><div id="charname">Nome do personagem</div><div id="charsprite">Sprite de apresentação<br>(fora do slot)</div></div></div>
<div class="small">A posição X/Y representa o ponto de origem enviado ao jogo. O tamanho é calculado a partir das escalas originais de face.scale e face2.scale do system.def; a dimensão visual final também depende dos sprites/animações do personagem. Arrasta a pega no canto inferior direito ou edita largura e altura em píxeis.</div></div>
<section id="library"><h2>Biblioteca de personagens</h2><p class="small">Os personagens encontrados aparecem aqui. Arrasta-os para um slot ou seleciona um personagem e depois clica no slot desejado. A biblioteca não altera a grelha automaticamente.</p><div class="actions"><button id="clearLibrary">Limpar biblioteca</button></div><div id="libraryCount" class="small">Nenhuma pasta lida.</div><div id="charList"><div class="library-empty">Seleciona «Ler pasta chars» para procurar ficheiros .def.</div></div></section>
</main>
<script>
const $=id=>document.getElementById(id);
const elementReference={portrait:[190,250],sprite:[170,270]};
let screenpackScales={portrait:[0.75,0.75],sprite:[1,1]};
let screenpackLocalcoord=[1280,720];
const baseDimension=(element,axis)=>elementReference[element][axis]*screenpackScales[element][axis];
const defaultState=()=>({version:1,grid:{x:12,y:50,width:34,slotW:38,slotH:38,slotSizeExplicit:false,gapX:3,gapY:3,groupGap:52},elements:{portrait:{x:42,y:24,w:baseDimension("portrait",0),h:baseDimension("portrait",1),label:"Retrato grande"},name:{x:42,y:17,label:"Nome do personagem"},sprite:{x:67,y:27,w:baseDimension("sprite",0),h:baseDimension("sprite",1),label:"Sprite de corpo inteiro"}},universes:Array.from({length:5},(_,i)=>({name:"Universo "+(i+1),cols:9,rows:5,gap:52,slots:Array.from({length:45},(_,j)=>({id:"u"+i+"s"+j,x:null,y:null,w:null,h:null}))})),selectedUniverse:0,selectedSlot:null});
let data=defaultState(), selectedElement=null, drag=null, importedLuaSource=null, importedLuaConfig=null, importedCharacters=[], selectedLibraryCharacter=null;
const finiteOr=(value,fallback)=>value===null||value===undefined||value===""?fallback:(Number.isFinite(Number(value))?Number(value):fallback);
function universe(){return data.universes[data.selectedUniverse]}
function renderUniverses(){const box=$("universes");box.innerHTML="";data.universes.forEach((u,i)=>{const line=document.createElement("div");line.className="uitem"+(i===data.selectedUniverse?" active":"");const b=document.createElement("button");b.textContent=(i+1)+". "+u.name+" ("+u.slots.length+" slots)";b.onclick=()=>{data.selectedUniverse=i;data.selectedSlot=null;render();const target=$("panel").querySelector("#universe-preview-"+i);if(target)$("panel").scrollTop=target.offsetTop};line.append(b);box.append(line)})}
function renderElementControls(){
 const box=$("elementControls");box.innerHTML="";
 const definitions=[
  {key:"portrait",title:"Imagem grande (retrato)",fields:[["x","Posição X (%)"],["y","Posição Y (%)"],["w","Largura ref. (px)"],["h","Altura ref. (px)"]],hint:"Controla o ponto de origem e o tamanho de referência do retrato. Também podes arrastar a pega no canto inferior direito da pré-visualização."},
  {key:"sprite",title:"Personagem (sprite de corpo inteiro)",fields:[["x","Posição X (%)"],["y","Posição Y (%)"],["w","Largura ref. (px)"],["h","Altura ref. (px)"]],hint:"Controla a posição e o tamanho do sprite separado. Também podes arrastar a pega no canto inferior direito."},
  {key:"name",title:"Nome do personagem",fields:[["x","Posição X (%)"],["y","Posição Y (%)"]],hint:"Ajusta o nome separadamente das duas imagens."}
 ];
 for(const item of definitions){
  const e=data.elements[item.key];if(!e)continue;
  const card=document.createElement("div");card.className="element-control";
  const title=document.createElement("strong");title.textContent=item.title;card.append(title);
  const fields=document.createElement("div");fields.className="element-fields";
  for(const [prop,labelText] of item.fields){
   const label=document.createElement("label");label.textContent=labelText;
   const input=document.createElement("input");input.type="number";input.step="1";
   const scaleKey=item.key==="portrait"?"portrait":"sprite";
   input.value=finiteOr(e[prop],prop==="w"?baseDimension(scaleKey,0):prop==="h"?baseDimension(scaleKey,1):0);
   if(prop==="x"||prop==="y"){input.min="0";input.max="100";input.step="0.1"}
   else{input.min="10";input.max=prop==="w"?"1280":"720";input.step="1"}
   input.addEventListener("change",()=>{
    const value=Number(input.value);if(!Number.isFinite(value))return;
    e[prop]=(prop==="x"||prop==="y")?Math.max(0,Math.min(100,value)):Math.max(10,Math.min(prop==="w"?1280:720,value));
    input.value=e[prop];renderStage();
   });
   label.append(input);fields.append(label);
  }
  card.append(fields);
  const hint=document.createElement("span");hint.className="hint";hint.textContent=item.hint;card.append(hint);
  box.append(card);
 }
}
function syncControls(){const u=universe();$("cols").value=u.cols;$("rows").value=u.rows;$("gapX").value=data.grid.gapX;$("gapY").value=data.grid.gapY;$("slotWidth").value=data.grid.slotW;$("slotHeight").value=data.grid.slotH;$("gridX").value=data.grid.x;$("gridY").value=data.grid.y;$("universeGap").value=u.gap;$("universeName").value=u.name;
const s=u.slots.find(x=>x.id===data.selectedSlot);const si=u.slots.indexOf(s);$("slotInfo").textContent=s?"Selecionado: posição "+(si+1)+" ("+s.id+")":"Nenhum slot selecionado.";$("slotIndex").value=s?si+1:"";$("swapIndex").value="";$("slotW").value=s?.w??data.grid.slotW;$("slotH").value=s?.h??data.grid.slotH;renderElementControls()}
function renderStage(){
const panel=$("panel");const savedPanelScrollTop=panel.scrollTop;panel.innerHTML="";
panel.style.width=data.grid.width+"%";
let yOffset=0;
data.universes.forEach((u,ui)=>{
const group=document.createElement("div");group.id="universe-preview-"+ui;
group.style.position="relative";group.style.width="max-content";group.style.marginTop=(ui===0?data.grid.y:0)+"px";group.style.marginBottom=u.gap+"px";group.style.transform="translate("+(finiteOr(u.offsetX,0)*$("stage").clientWidth/100)+"px,"+(finiteOr(u.offsetY,0)*$("stage").clientHeight/100)+"px)";
const head=document.createElement("div");head.className="heading";head.textContent=u.name;
head.style.position="relative";head.style.left=data.grid.x+"px";head.style.top="0";head.dataset.element="heading";head.title="Arrasta este universo pelo título ou pela área vazia";group.append(head);
group.title="Arrasta esta área para mover o universo inteiro";
group.onpointerdown=ev=>{if(ev.target.closest(".slot"))return;startUniverseDrag(ev,ui,group)};
const grid=document.createElement("div");grid.style.position="relative";grid.style.left=data.grid.x+"px";grid.style.top="0";
grid.style.display="grid";grid.style.gridTemplateColumns="repeat("+u.cols+","+data.grid.slotW+"px)";
grid.style.gap=data.grid.gapY+"px "+data.grid.gapX+"px";
u.slots.forEach((s,si)=>{
const el=document.createElement("div");el.className="slot"+(s.id===data.selectedSlot&&ui===data.selectedUniverse?" selected":"");
el.textContent=s.character||String(si+1);el.title=s.folder||s.character||("Slot "+(si+1));el.style.width=(s.w??data.grid.slotW)+"px";el.style.height=(s.h??data.grid.slotH)+"px";
el.dataset.slot=s.id;el.dataset.universe=ui;
el.onclick=e=>{e.stopPropagation();data.selectedUniverse=ui;data.selectedSlot=s.id;if(selectedLibraryCharacter)placeCharacter(s,selectedLibraryCharacter);else{syncControls();renderStage()}};el.ondragover=e=>{e.preventDefault();el.classList.add("drop-target")};el.ondragleave=()=>el.classList.remove("drop-target");el.ondrop=e=>{e.preventDefault();el.classList.remove("drop-target");const item=JSON.parse(e.dataTransfer.getData("application/json")||"null");if(item)placeCharacter(s,item)};grid.append(el)
});
group.append(grid);panel.append(group);
yOffset+=u.rows*(data.grid.slotH+data.grid.gapY)+u.gap;
});
for(const [key,id] of [["portrait","portrait"],["name","charname"],["sprite","charsprite"]]){
const e=data.elements[key],el=$(id);el.style.left=e.x+"%";el.style.top=e.y+"%";
if(e.w)el.style.width=e.w+"px";if(e.h)el.style.height=e.h+"px";
el.onpointerdown=ev=>startDrag(ev,el,key,e);
if(key!=="name"){
 let handle=el.querySelector(".resize-handle");
 if(!handle){handle=document.createElement("span");handle.className="resize-handle";handle.title="Arrasta para alterar largura e altura";el.append(handle)}
 handle.onpointerdown=ev=>startResize(ev,el,key,e);
}
}
panel.scrollTop=savedPanelScrollTop;
}
function fitStage(){const viewport=$("stage-viewport"),stage=$("stage");if(!viewport||!stage)return;const scale=Math.min(viewport.clientWidth/1280,viewport.clientHeight/720);stage.style.transform="scale("+scale+")";stage.style.left=((viewport.clientWidth-1280*scale)/2)+"px";stage.style.top=((viewport.clientHeight-720*scale)/2)+"px"}
window.addEventListener("resize",fitStage);
function render(){fitStage();renderUniverses();syncControls();renderStage()}
function startDrag(ev,el,type,obj,ui){ev.preventDefault();ev.stopPropagation();const stage=$("stage").getBoundingClientRect();drag={type,obj,el,ui,startX:ev.clientX,startY:ev.clientY,origX:type==="slot"?(obj.x??data.grid.x):obj.x,origY:type==="slot"?(obj.y??data.grid.y):obj.y,stage};$("stage").setPointerCapture?.(ev.pointerId)}
function startUniverseDrag(ev,ui,el){ev.preventDefault();ev.stopPropagation();const u=data.universes[ui],stage=$("stage").getBoundingClientRect();drag={type:"universe",ui,startX:ev.clientX,startY:ev.clientY,origX:finiteOr(u.offsetX,0),origY:finiteOr(u.offsetY,0),stage};$("stage").setPointerCapture?.(ev.pointerId)}
function startResize(ev,el,key,obj){
 ev.preventDefault();ev.stopPropagation();const stage=$("stage").getBoundingClientRect();
 const scaleKey=key==="portrait"?"portrait":"sprite";
 drag={type:"resize",obj,el,key,startX:ev.clientX,startY:ev.clientY,origW:finiteOr(obj.w,baseDimension(scaleKey,0)),origH:finiteOr(obj.h,baseDimension(scaleKey,1)),stage};
 $("stage").setPointerCapture?.(ev.pointerId);
}
$("stage").addEventListener("pointermove",e=>{
 if(!drag)return;const dx=e.clientX-drag.startX,dy=e.clientY-drag.startY;
 if(drag.type==="resize"){
  drag.obj.w=Math.max(10,Math.min(1280,drag.origW+dx*1280/drag.stage.width));
  drag.obj.h=Math.max(10,Math.min(720,drag.origH+dy*720/drag.stage.height));
 }else if(drag.type==="universe"){
  const u=data.universes[drag.ui];u.offsetX=finiteOr(drag.origX,0)+dx/drag.stage.width*100;u.offsetY=finiteOr(drag.origY,0)+dy/drag.stage.height*100;
 }else if(drag.type==="slot"){
  drag.obj.x=Math.round(drag.origX+dx*$("stage").clientWidth/drag.stage.width);drag.obj.y=Math.round(drag.origY+dy*$("stage").clientHeight/drag.stage.height);
 }else{
  const maxX=Math.max(0,(1280-drag.el.offsetWidth)/1280*100),maxY=Math.max(0,(720-drag.el.offsetHeight)/720*100);
  drag.obj.x=Math.max(0,Math.min(maxX,drag.origX+dx/drag.stage.width*100));drag.obj.y=Math.max(0,Math.min(maxY,drag.origY+dy/drag.stage.height*100));
 }
 renderStage();
});
$("stage").addEventListener("pointerup",()=>{if(drag){drag=null;syncControls()}});
function bindNum(id,fn){$(id).addEventListener("change",e=>{fn(+e.target.value);render()})}
bindNum("cols",v=>{universe().cols=Math.max(1,v);universe().rows=Math.ceil(universe().slots.length/universe().cols)});
bindNum("rows",v=>{universe().rows=Math.max(1,v);const n=universe().cols*universe().rows;while(universe().slots.length<n)universe().slots.push({id:"u"+data.selectedUniverse+"s"+crypto.randomUUID().slice(0,8)});while(universe().slots.length>n)universe().slots.pop()});
bindNum("gapX",v=>data.grid.gapX=Math.max(0,v));bindNum("gapY",v=>data.grid.gapY=Math.max(0,v));bindNum("slotWidth",v=>{data.grid.slotW=Math.max(4,v);data.grid.slotSizeExplicit=true});bindNum("slotHeight",v=>{data.grid.slotH=Math.max(4,v);data.grid.slotSizeExplicit=true});bindNum("gridX",v=>data.grid.x=v);bindNum("gridY",v=>data.grid.y=v);bindNum("universeGap",v=>{universe().gap=Math.max(0,v);data.grid.groupGap=universe().gap});
$("universeName").addEventListener("change",e=>{universe().name=e.target.value;renderStage()});
for(const [id,key] of [["slotW","w"],["slotH","h"]])$(id).addEventListener("change",e=>{const s=universe().slots.find(x=>x.id===data.selectedSlot);if(s){s[key]=+e.target.value;renderStage()}});
$("swapSlot").onclick=()=>{const u=universe(),from=u.slots.findIndex(s=>s.id===data.selectedSlot),to=Number($("swapIndex").value)-1;if(from<0)return alert("Seleciona primeiro um slot.");if(!Number.isInteger(to)||to<0||to>=u.slots.length)return alert("A posição indicada não existe neste universo.");[u.slots[from],u.slots[to]]=[u.slots[to],u.slots[from]];data.selectedSlot=u.slots[to].id;render()};
$("addUniverse").onclick=()=>{const i=data.universes.length;data.universes.push({name:"Universo "+(i+1),cols:9,rows:5,gap:52,slots:Array.from({length:45},(_,j)=>({id:"u"+i+"s"+j}))});data.selectedUniverse=i;data.selectedSlot=null;render()};
$("deleteUniverse").onclick=()=>{if(data.universes.length<=1)return alert("É necessário manter pelo menos um universo.");data.universes.splice(data.selectedUniverse,1);data.selectedUniverse=Math.max(0,data.selectedUniverse-1);data.selectedSlot=null;render()};
$("addSlot").onclick=()=>{const u=universe();u.slots.push({id:"u"+data.selectedUniverse+"s"+Date.now()});u.rows=Math.ceil(u.slots.length/u.cols);render()};
$("clearCharacter").onclick=()=>{const s=universe().slots.find(s=>s.id===data.selectedSlot);if(!s)return alert("Seleciona primeiro um slot.");if(!s.character&&!s.folder&&!s.entry)return alert("Este slot já está vazio.");s.character="";s.folder="";s.entry="";selectedLibraryCharacter=null;render();$("status").textContent="Personagem retirado. O slot foi mantido vazio."};
$("removeSlot").onclick=()=>{const u=universe(),i=u.slots.findIndex(s=>s.id===data.selectedSlot);if(i<0)return;if(!confirm("Apagar o slot selecionado?"))return;u.slots.splice(i,1);u.rows=Math.max(1,Math.ceil(u.slots.length/u.cols));data.selectedSlot=null;render()};
$("up").onclick=()=>moveUniverse(-1);$("down").onclick=()=>moveUniverse(1);
function moveUniverse(d){const i=data.selectedUniverse,j=i+d;if(j<0||j>=data.universes.length)return;[data.universes[i],data.universes[j]]=[data.universes[j],data.universes[i]];data.selectedUniverse=j;render()}
$("new").onclick=()=>{if(confirm("Repor a configuração de exemplo?")){data=defaultState();render()}};
$("import").onclick=()=>$("file").click();$("file").onchange=async e=>{const f=e.target.files[0];if(!f)return;try{data=JSON.parse(await f.text());render()}catch(err){alert("JSON inválido: "+err.message)}e.target.value=""};

function parseLuaConfig(source){
 const start=source.indexOf("local layout");
 if(start<0)throw new Error("Não encontrei 'local layout' no ficheiro.");
 const eq=source.indexOf("=",start), open=source.indexOf("{",eq);
 if(eq<0||open<0)throw new Error("Configuração Lua inválida.");
 let depth=0,quote=null,escape=false,comment=false,end=-1;
 for(let i=open;i<source.length;i++){const ch=source[i],next=source[i+1];
  if(comment){if(ch==="\n")comment=false;continue}
  if(quote){if(escape){escape=false;continue}if(ch==="\\"){escape=true;continue}if(ch===quote)quote=null;continue}
  if(ch==="-"&&next==="-"){comment=true;i++;continue}
  if(ch==='"'||ch==="'"){quote=ch;continue}
  if(ch==="{")depth++;else if(ch==="}"){depth--;if(depth===0){end=i+1;break}}
 }
 if(end<0)throw new Error("Não consegui localizar o fim da tabela layout.");
 const tableText=source.slice(open,end);
 let p=0;
 function ws(){while(p<tableText.length){if(/\s|,|;/.test(tableText[p])){p++;continue}if(tableText[p]==="-"&&tableText[p+1]==="-"){while(p<tableText.length&&tableText[p]!=="\n")p++;continue}break}}
 function string(){const q=tableText[p++];let out="";while(p<tableText.length){let ch=tableText[p++];if(ch===q)return out;if(ch==="\\"){const n=tableText[p++];out+=n==="n"?"\n":n==="t"?"\t":n}else out+=ch}throw new Error("Texto Lua incompleto")}
 function value(){ws();const ch=tableText[p];if(ch==="{")return table();if(ch==='"'||ch==="'")return string();const rest=tableText.slice(p);const bad=rest.match(/^(?:NaN|nan|inf|infinity)\b/i);if(bad){p+=bad[0].length;return null}const m=rest.match(/^(true|false|nil)\b/);if(m){p+=m[0].length;return m[0]==="nil"?null:m[0]==="true"}const n=rest.match(/^-?\d+(?:\.\d+)?(?:\s*\/\s*\d+(?:\.\d+)?)?/);if(n){p+=n[0].length;const parts=n[0].split("/");return parts.length===2?Number(parts[0])/Number(parts[1]):Number(parts[0])}throw new Error("Valor Lua não suportado perto de: "+rest.slice(0,30))}
 function table(){p++;const obj={},arr=[];let hasKeys=false;while(true){ws();if(tableText[p]==="}"){p++;break}let key=null,save=p;const km=tableText.slice(p).match(/^([A-Za-z_]\w*)\s*=/);const bracket=tableText.slice(p).match(/^\[\s*(['"])(.*?)\1\s*\]\s*=/);if(km){key=km[1];p+=km[0].length;hasKeys=true}else if(bracket){key=bracket[2];p+=bracket[0].length;hasKeys=true}else p=save;const v=value();if(key!==null)obj[key]=v;else arr.push(v);ws()}if(hasKeys){arr.forEach((v,i)=>obj[i+1]=v);return obj}return arr}
 const parsed=value();if(!parsed||typeof parsed!=="object")throw new Error("A configuração não é uma tabela Lua.");return {config:parsed,range:[open,end],source};
}
function fromLua(parsed){
 const c=parsed.config,g=c.grid||{},s=c.slots||{};
 const gap=g.gap||[3,3],pos=s.position||[12,50],sz=s.size||g.slotSize||[38,38];
 const universeCount=Math.max(1,g.groupCount||5),rows=Math.max(1,g.groupRows||5),cols=Math.max(1,g.groupColumns||9);
 const savedBase=c.editor&&c.editor.previewBaseScale;
 if(savedBase){
  if(Array.isArray(savedBase.characterImage))screenpackScales.portrait=[finiteOr(savedBase.characterImage[0],0.75),finiteOr(savedBase.characterImage[1],0.75)];
  if(Array.isArray(savedBase.playerFace))screenpackScales.sprite=[finiteOr(savedBase.playerFace[0],1),finiteOr(savedBase.playerFace[1],1)];
 }
 if(c.editor&&Array.isArray(c.editor.previewLocalcoord))screenpackLocalcoord=[finiteOr(c.editor.previewLocalcoord[0],1280),finiteOr(c.editor.previewLocalcoord[1],720)];
 const positionUnits=c.editor&&c.editor.positionUnits;
 const toPercent=(value,axis,fallback)=>{
  const coordinate=finiteOr(value,fallback);
  if(positionUnits==="localcoord")return coordinate/Math.max(1,screenpackLocalcoord[axis])*100;
  return coordinate;
 };
 data=defaultState();
 data.grid={
  x:finiteOr(pos[0],12),y:finiteOr(pos[1],50),
  width:Math.round((c.panel?.widthRatio??(1/3))*100),
  slotW:finiteOr(sz[0],38),slotH:finiteOr(sz[1],38),
  slotSizeExplicit:Array.isArray(s.size)||Array.isArray(g.slotSize),
  gapX:finiteOr(gap[0],3),gapY:finiteOr(gap[1],3),groupGap:g.groupGapY??52
 };
 data.universes=Array.from({length:universeCount},(_,i)=>({name:"Universo "+(i+1),cols,rows,gap:g.groupGapY??52,slots:Array.from({length:cols*rows},(_,j)=>({id:"u"+i+"s"+j}))}));
 const ci=c.characterImage||{},cn=c.characterName||{};
 if(Array.isArray(ci.position)){
  data.elements.portrait.x=toPercent(ci.position[0],0,data.elements.portrait.x);
  data.elements.portrait.y=toPercent(ci.position[1],1,data.elements.portrait.y);
 }
 if(Array.isArray(ci.scale)){
  data.elements.portrait.w=baseDimension("portrait",0)*finiteOr(ci.scale[0],1);
  data.elements.portrait.h=baseDimension("portrait",1)*finiteOr(ci.scale[1],1);
 }
 if(Array.isArray(cn.position)){
  data.elements.name.x=toPercent(cn.position[0],0,data.elements.name.x);
  data.elements.name.y=toPercent(cn.position[1],1,data.elements.name.y);
 }
 const playerFace=c.elements&&c.elements.playerFace;
 if(Array.isArray(playerFace?.position)){
  data.elements.sprite.x=toPercent(playerFace.position[0],0,data.elements.sprite.x);
  data.elements.sprite.y=toPercent(playerFace.position[1],1,data.elements.sprite.y);
 }
 if(Array.isArray(playerFace?.scale)){
  data.elements.sprite.w=baseDimension("sprite",0)*finiteOr(playerFace.scale[0],1);
  data.elements.sprite.h=baseDimension("sprite",1)*finiteOr(playerFace.scale[1],1);
 }
 if(c.editor&&Array.isArray(c.editor.universes)&&c.editor.universes.length){
  data.universes=c.editor.universes;
  data.selectedUniverse=Math.max(0,Math.min(data.universes.length-1,c.editor.selectedUniverse||0));
  if(c.editor.grid){
   data.grid.slotW=c.editor.grid.slotWidth??data.grid.slotW;
   data.grid.slotH=c.editor.grid.slotHeight??data.grid.slotH;
   data.grid.slotSizeExplicit=!!c.editor.grid.slotSizeExplicit;
  }
 }
 importedLuaSource=parsed.source;importedLuaConfig=parsed.config;render();
}
function luaSerialize(v,indent=0){
 const pad=" ".repeat(indent),next=" ".repeat(indent+4);
 if(v===null||v===undefined)return "nil";
 if(typeof v==="number")return Number.isFinite(v)?String(v):"nil";
 if(typeof v==="boolean")return String(v);
 if(typeof v==="string")return JSON.stringify(v);
 if(Array.isArray(v))return "{"+(v.length?"\n"+v.map(x=>next+luaSerialize(x,indent+4)).join(",\n")+"\n"+pad:"")+"}";
 const entries=Object.entries(v);return "{"+(entries.length?"\n"+entries.map(([k,x])=>next+( /^[A-Za-z_]\w*$/.test(k) ? k : "["+JSON.stringify(k)+"]")+" = "+luaSerialize(x,indent+4)).join(",\n")+"\n"+pad:"")+"}";
}
function exportLua(){
 if(!importedLuaSource||!importedLuaConfig)throw new Error("Importa primeiro o teu select_layout.lua.");
 const cfg=structuredClone(importedLuaConfig),g=cfg.grid||(cfg.grid={}),s=cfg.slots||(cfg.slots={});
 const first=data.universes[0]||{cols:9,rows:5};
 const rowsPerUniverse=Math.max(1,...data.universes.map(u=>Math.max(1,Math.floor(finiteOr(u.rows,5)))));
 g.groupColumns=first.cols;g.groupRows=rowsPerUniverse;g.groupCount=data.universes.length;g.groupGapY=data.grid.groupGap;
 g.gap=[data.grid.gapX,data.grid.gapY];
 s.position=[data.grid.x,data.grid.y];if(data.grid.slotSizeExplicit)s.size=[data.grid.slotW,data.grid.slotH];
 cfg.editor={universes:data.universes,selectedUniverse:data.selectedUniverse,grid:{slotWidth:data.grid.slotW,slotHeight:data.grid.slotH,slotSizeExplicit:data.grid.slotSizeExplicit},previewBaseScale:{characterImage:screenpackScales.portrait,playerFace:screenpackScales.sprite},previewLocalcoord:screenpackLocalcoord};
 cfg.characters=[];
 data.universes.forEach((u,ui)=>u.slots.forEach((slot,si)=>{
  const defPath=String(slot.entry||"").replace(/\\/g,"/").replace(/^\/+|\/+$/g,"");
  const folder=String(slot.folder||defPath.replace(/\/[^/]+\.def$/i,"")||defPath).replace(/\\/g,"/").replace(/^\/+|\/+$/g,"");
  if(defPath||folder)cfg.characters.push({def:defPath||folder,universe:ui+1,slot:si+1,name:slot.character||folder.split("/").pop()});
 }));
 cfg.panel=cfg.panel||{};cfg.panel.widthRatio=data.grid.width/100;
 cfg.characterImage=cfg.characterImage||{};cfg.characterImage.position=[finiteOr(data.elements.portrait.x,39.02479338842975),finiteOr(data.elements.portrait.y,30.375606375606374)];
 cfg.characterImage.scale=[finiteOr(data.elements.portrait.w,baseDimension("portrait",0))/baseDimension("portrait",0),finiteOr(data.elements.portrait.h,baseDimension("portrait",1))/baseDimension("portrait",1)];
 cfg.characterName=cfg.characterName||{};cfg.characterName.position=[finiteOr(data.elements.name.x,38.52892561983471),finiteOr(data.elements.name.y,15.475398475398475)];
 cfg.elements=cfg.elements||{};cfg.elements.playerFace=cfg.elements.playerFace||{};
 cfg.elements.playerFace.position=[finiteOr(data.elements.sprite.x,67),finiteOr(data.elements.sprite.y,27)];
 cfg.elements.playerFace.scale=[finiteOr(data.elements.sprite.w,baseDimension("sprite",0))/baseDimension("sprite",0),finiteOr(data.elements.sprite.h,baseDimension("sprite",1))/baseDimension("sprite",1)];
 cfg.editor.positionUnits="percent";
 const a=importedLuaSource.indexOf("{",importedLuaSource.indexOf("=",importedLuaSource.indexOf("local layout")));
 const parsed=parseLuaConfig(importedLuaSource),b=parsed.range[1];
 const out=importedLuaSource.slice(0,a)+luaSerialize(cfg,0)+importedLuaSource.slice(b);
 const blob=new Blob([out],{type:"text/plain"}),url=URL.createObjectURL(blob),link=document.createElement("a");link.href=url;link.download="select_layout.lua";link.click();URL.revokeObjectURL(url);
 $("status").textContent="select_layout.lua exportado com "+(cfg.characters.length)+" personagem(ns). Substitui o ficheiro em external/script; não precisas de editar select.def.";
}

function parseSystemDefText(source){
 const result={localcoord:null,faceScale:null,face2Scale:null};
 let section="";
 const parsePair=value=>{
  const parts=String(value).split(",").map(part=>Number(part.trim()));
  if(parts.length<1||!Number.isFinite(parts[0])||parts[0]<=0)return null;
  const second=parts.length>1&&Number.isFinite(parts[1])&&parts[1]>0?parts[1]:parts[0];
  return [parts[0],second];
 };
 for(const raw of String(source||"").replace(/^\uFEFF/,"").split(/\r?\n/)){
  const line=raw.split(";")[0].trim();
  if(!line)continue;
  const heading=line.match(/^\[([^\]]+)\]/);
  if(heading){section=heading[1].trim().toLowerCase();continue}
  const pair=line.match(/^([a-z0-9_.]+)\s*=\s*(.+)$/i);
  if(!pair)continue;
  const key=pair[1].trim().toLowerCase(),value=pair[2].trim();
  if(section==="info"&&key==="localcoord")result.localcoord=parsePair(value);
  if(section==="select info"&&key==="face.scale")result.faceScale=parsePair(value);
  if(section==="select info"&&key==="face2.scale")result.face2Scale=parsePair(value);
 }
 if(!result.faceScale&&!result.face2Scale)throw new Error("Não encontrei face.scale nem face2.scale na secção [Select Info] do system.def.");
 return result;
}
function importSystemDefText(source){
 const parsed=parseSystemDefText(source);
 const multiplier={
  portrait:[data.elements.portrait.w/baseDimension("portrait",0),data.elements.portrait.h/baseDimension("portrait",1)],
  sprite:[data.elements.sprite.w/baseDimension("sprite",0),data.elements.sprite.h/baseDimension("sprite",1)]
 };
 if(parsed.faceScale)screenpackScales.portrait=parsed.faceScale;
 if(parsed.face2Scale)screenpackScales.sprite=parsed.face2Scale;
 if(parsed.localcoord)screenpackLocalcoord=parsed.localcoord;
 data.elements.portrait.w=baseDimension("portrait",0)*multiplier.portrait[0];
 data.elements.portrait.h=baseDimension("portrait",1)*multiplier.portrait[1];
 data.elements.sprite.w=baseDimension("sprite",0)*multiplier.sprite[0];
 data.elements.sprite.h=baseDimension("sprite",1)*multiplier.sprite[1];
 render();
 const coord=screenpackLocalcoord[0]+" × "+screenpackLocalcoord[1];
 const sameCoord=screenpackLocalcoord[0]===1280&&screenpackLocalcoord[1]===720;
 $("status").textContent="system.def importado: face.scale "+screenpackScales.portrait.join(", ")+"; face2.scale "+screenpackScales.sprite.join(", ")+"; localcoord "+coord+(sameCoord?". Escala-base alinhada.":". Atenção: a área de pré-visualização está fixa em 1280 × 720.");
}
function parseSelectDefCharacters(source){
 const lines=String(source||"").replace(/^\uFEFF/,"").split(/\r?\n/);
 let inCharacters=false,inSlotBlock=false;
 const found=[];
 for(const raw of lines){
  const line=raw.trim();
  if(!line||line.startsWith(";"))continue;
  const section=line.match(/^\[([^\]]+)\]/);
  if(section){if(inCharacters)break;inCharacters=section[1].trim().toLowerCase()==="characters";continue}
  if(!inCharacters)continue;
  if(/^slot\s*\{/i.test(line)){inSlotBlock=true;continue}
  if(inSlotBlock){if(line==="}")inSlotBlock=false;continue}
  if(line==="{"||line==="}")continue;
  const name=line.split(",")[0].trim();
  if(!name||/^randomselect$/i.test(name)||/^slot$/i.test(name))continue;
  if(/^(?:exclude|order|map|music|stage)\s*=/i.test(name))continue;
  found.push(name.replace(/\\/g,"/").replace(/^\/+|\/+$/g,""));
 }
 return found;
}
function importSelectDefText(source){
 const names=parseSelectDefCharacters(source);
 if(!names.length)throw new Error("Não encontrei personagens na secção [Characters] do select.def.");
 const unique=Array.from(new Map(names.map(name=>[name.toLowerCase(),name])).values());
 importedCharacters=unique.map(name=>{
  const normalized=name.replace(/\\/g,"/");
  const display=normalized.split("/").pop().replace(/\.def$/i,"");
  return {character:display,folder:normalized.replace(/\/[^/]+\.def$/i,""),entry:normalized};
 });
 const allSlots=data.universes.flatMap((u,ui)=>u.slots.map((slot,si)=>({u,ui,slot,si})));
 if(!allSlots.length)throw new Error("A grelha não tem slots para preencher.");
 allSlots.forEach((item,index)=>{
  const name=names[index%names.length];
  const normalized=name.replace(/\\/g,"/");
  item.slot.character=normalized.split("/").pop().replace(/\.def$/i,"");
  item.slot.folder=normalized.replace(/\/[^/]+\.def$/i,"");
  item.slot.entry=normalized;
 });
 selectedLibraryCharacter=null;
 render();renderLibrary();
 $("status").textContent="select.def importado: "+names.length+" entradas. "+allSlots.length+" slots preenchidos automaticamente; podes substituir cada um pela biblioteca à direita.";
}
function renderLibrary(){
 const list=$("charList");list.innerHTML="";$("libraryCount").textContent=importedCharacters.length+" personagem(ns) encontrados";
 if(!importedCharacters.length){list.innerHTML='<div class="library-empty">Nenhum personagem carregado.</div>';return}
 importedCharacters.forEach(item=>{const el=document.createElement("div");el.className="char-item"+(selectedLibraryCharacter?.entry===item.entry?" active":"");el.draggable=true;el.innerHTML="<strong>"+escapeHtml(item.character)+"</strong><small>"+escapeHtml(item.entry)+"</small>";el.onclick=()=>{selectedLibraryCharacter=item;renderLibrary();$("status").textContent="Selecionado: "+item.character+". Clica num slot para o colocar."};el.ondragstart=e=>{e.dataTransfer.setData("application/json",JSON.stringify(item));e.dataTransfer.effectAllowed="copy"};list.append(el)});
}
function escapeHtml(value){return String(value).replace(/[&<>"']/g,ch=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[ch]))}
function placeCharacter(slot,item){slot.character=item.character;const entry=String(item.entry||item.folder||"").replace(/\\/g,"/");slot.folder=item.folder||entry.replace(/\/[^/]+\.def$/i,"");slot.entry=entry;data.selectedSlot=slot.id;selectedLibraryCharacter=null;render();$("status").textContent=item.character+" colocado no slot "+(universe().slots.indexOf(slot)+1)+"."}
function importChars(files){
 const folders=new Map();
 for(const file of files){
  const relative=(file.webkitRelativePath||file.name).replace(/\\\\/g,"/");
  const parts=relative.split("/").filter(Boolean);
  if(!parts.length)continue;
  const filename=parts[parts.length-1];
  if(!filename.toLowerCase().endsWith(".def"))continue;
  const innerParts=parts.length>1?parts.slice(1):parts;
  const innerPath=innerParts.join("/");
  const parent=innerParts.length>1?innerParts.slice(0,-1).join("/"):"";
  const stem=filename.replace(/\\.def$/i,"");
  const key=parent.toLowerCase();
  if(!folders.has(key))folders.set(key,{parent,files:[]});
  folders.get(key).files.push({filename,stem,entry:innerPath,folder:parent});
 }
 const found=[];
 let ambiguous=0;
 for(const group of folders.values()){
  const folderName=group.parent.split("/").filter(Boolean).pop()||"";
  let chosen=group.files.find(item=>item.stem.toLowerCase()===folderName.toLowerCase());
  if(!chosen&&group.files.length===1)chosen=group.files[0];
  if(chosen){
   found.push({character:chosen.stem,folder:chosen.folder,entry:chosen.entry});
  }else{
   ambiguous+=group.files.length;
  }
 }
 if(!found.length){
  alert("Não encontrei ficheiros .def principais. O editor procura um .def com o mesmo nome da pasta do personagem; se a pasta tiver vários .def sem correspondência, não os importa para evitar personagens incorretos.");
  return;
 }
 const unique=new Map();
 for(const item of found)unique.set(item.entry.toLowerCase(),item);
 importedCharacters=Array.from(unique.values()).sort((a,b)=>a.character.localeCompare(b.character));
 selectedLibraryCharacter=null;
 renderLibrary();
 $("status").textContent=importedCharacters.length+" personagem(ns) encontrados"+(ambiguous?" — "+ambiguous+" ficheiro(s) auxiliar(es) ignorado(s)": "")+". Estão na biblioteca à direita; nenhum foi adicionado à grelha.";
}
$("clearLibrary").onclick=()=>{importedCharacters=[];selectedLibraryCharacter=null;renderLibrary();$("status").textContent="Biblioteca limpa."};
$("importChars").onclick=()=>$("charsFolder").click();$("charsFolder").onchange=e=>{importChars(Array.from(e.target.files||[]));e.target.value=""};$("importSelectDef").onclick=()=>$("selectDefFile").click();$("selectDefFile").onchange=async e=>{const file=e.target.files[0];if(!file)return;try{importSelectDefText(await file.text())}catch(err){alert("Não foi possível importar o select.def: "+err.message)}e.target.value="";};
$("exportSelectDef").onclick=()=>{const chars=universe().slots.filter(s=>s.entry||s.folder).map(s=>(s.folder||s.entry||"").replace(/\/[^/]+\.def$/i,"")+", order = 1");if(!chars.length)return alert("Este universo ainda não tem personagens importados.");const blob=new Blob(["; Entradas geradas a partir dos ficheiros .def\n"+chars.join("\n")+"\n"],{type:"text/plain;charset=utf-8"});const url=URL.createObjectURL(blob),a=document.createElement("a");a.href=url;a.download="select_def_personagens.txt";a.click();URL.revokeObjectURL(url);$("status").textContent="Entradas exportadas. Copia-as para a secção [Characters] do select.def."};
$("importLua").onclick=()=>$("luaFile").click();
$("luaFile").onchange=async e=>{const file=e.target.files[0];if(!file)return;try{const parsed=parseLuaConfig(await file.text());fromLua(parsed);$("status").textContent="select_layout.lua importado. Configuração carregada. Importa também o system.def para confirmar as escalas-base."}catch(err){alert("Não foi possível importar o Lua: "+err.message)}e.target.value=""};
$("importSystemDef").onclick=()=>$("systemDefFile").click();
$("systemDefFile").onchange=async e=>{const file=e.target.files[0];if(!file)return;try{importSystemDefText(await file.text())}catch(err){alert("Não foi possível importar o system.def: "+err.message)}e.target.value=""};
$("export").onclick=()=>{try{exportLua()}catch(err){alert(err.message)}};
render();renderLibrary();
</script>
</body></html>