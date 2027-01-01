'use strict';
const PACK_TONE={chek:{okay:'stat-good',fail:'stat-erro'},sync:{okay:'stat-good',wait:'stat-warn'}};
let packYear='';
const packPrev=()=>String(new Date().getFullYear()-1);
async function packSend(verb,year,butt){butt.disabled=true;try{const repl=await fetch('/pack',{method:'POST',headers:{'x-aw-call':'1','content-type':'application/json'},body:JSON.stringify({verb,year:Number(year)})});const text=(await repl.text()).trim();await loadLive();drawMain();showToas(repl.ok?text.split('\n').pop().replace(/^ok: /,''):'Failed: '+text);}catch(erro){showToas('Failed: '+erro.message);}butt.disabled=false;}
const packActs=rowz=>makeElem('div',{class:'step-func'},makeElem('button',{class:'butt-soft',type:'button',onclick:evnt=>{evnt.stopPropagation();packSend('chek',rowz.year,evnt.currentTarget);}},makeIcon('shield-check'),'Chek'));
const packApps=data=>({...data,tabl:data.tabl.map(item=>({...item,tone:PACK_TONE,rowb:packActs,acts:packActs}))});
function drawPack(tabl,list){const inpu=makeElem('input',{value:packYear,placeholder:packPrev(),'aria-label':'Year',inputmode:'numeric',autocomplete:'off',oninput:evnt=>{packYear=evnt.target.value;}});const make=evnt=>{evnt.preventDefault();packSend('make',(packYear||packPrev()).trim(),evnt.target.querySelector('button'));};return[makeElem('div',{class:'find-pane'},makeElem('form',{class:'find-rows',onsubmit:make},inpu,makeElem('button',{class:'butt-main'},'Make'))),drawTabl(tabl,list,{numb:1,tile:slimView()})];}
VIEW_LIST.pack=drawPack;VIEW_ICON.pack='archive';
