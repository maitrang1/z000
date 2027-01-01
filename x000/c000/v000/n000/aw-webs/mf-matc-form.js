'use strict';
const MATC_TONE={stat:{wait:'stat-warn',okay:'stat-good',nope:'mute-text'}};
async function matcRuns(verb,numb,butt){butt.disabled=true;try{const repl=await fetch('/matc',{method:'POST',headers:{'x-aw-call':'1','content-type':'application/json'},body:JSON.stringify({verb,numb:String(numb)})});const text=(await repl.text()).trim();await loadLive();showToas(repl.ok?text.replace(/^ok: /,''):'Failed: '+text);}catch(erro){showToas('Failed: '+erro.message);}butt.disabled=false;}
function matcButt(verb,icon,rowz){return makeElem('button',{class:'butt-soft',type:'button',onclick:evnt=>{evnt.stopPropagation();matcRuns(verb,rowz.numb,evnt.currentTarget);}},makeIcon(icon),verb[0].toUpperCase()+verb.slice(1));}
const matcActs=rowz=>makeElem('div',{class:'step-func'},rowz.stat==='wait'?[matcButt('okay','check',rowz),matcButt('nope','x',rowz)]:matcButt('undo','undo-2',rowz));
const MATC_COLS=['numb','stat','sure','cars','kilo','info','olds','newz','whyz'];
function matcCars(text){const part=String(text).split(' | '),iden=part.pop(),numb=part.findIndex(item=>/^\d+ km$/.test(item)),kilo=numb<0?'':part.splice(numb,1)[0].slice(0,-3),cars=numb===0?'':part.shift()??'';return{iden,cars,kilo,info:part.join(' · ')};}
const matcPair=(olds,newz)=>olds===newz||!newz?olds:!olds?newz:olds+' → '+newz;
function matcRows(rowz){const olds=matcCars(rowz.olds),newz=matcCars(rowz.newz);return{numb:rowz.numb,stat:rowz.stat,sure:rowz.sure,cars:matcPair(olds.cars,newz.cars),kilo:matcPair(olds.kilo,newz.kilo),info:matcPair(olds.info,newz.info),whyz:rowz.whyz,olds:olds.iden,newz:newz.iden};}
const matcApps=data=>({...data,tabl:data.tabl.map(item=>({...item,cols:MATC_COLS,rows:item.rows.map(matcRows),line:true,tone:MATC_TONE,rowb:matcActs,acts:matcActs}))});
