'use strict';
const MATC_TONE={stat:{wait:'stat-warn',okay:'stat-good',nope:'mute-text'}};
async function matcRuns(verb,numb,butt){butt.disabled=true;try{const repl=await fetch('/matc',{method:'POST',headers:{'x-aw-call':'1','content-type':'application/json'},body:JSON.stringify({verb,numb:String(numb)})});const text=(await repl.text()).trim();await loadLive();showToas(repl.ok?text.replace(/^ok: /,''):'Failed: '+text);}catch(erro){showToas('Failed: '+erro.message);}butt.disabled=false;}
function matcButt(verb,icon,rowz){return makeElem('button',{class:'butt-soft',type:'button',onclick:evnt=>{evnt.stopPropagation();matcRuns(verb,rowz.numb,evnt.currentTarget);}},makeIcon(icon),verb[0].toUpperCase()+verb.slice(1));}
const matcActs=rowz=>makeElem('div',{class:'step-func'},rowz.stat==='wait'?[matcButt('okay','check',rowz),matcButt('nope','x',rowz)]:matcButt('undo','undo-2',rowz));
const matcApps=data=>({...data,tabl:data.tabl.map(item=>({...item,line:true,tone:MATC_TONE,rowb:matcActs,acts:matcActs}))});
