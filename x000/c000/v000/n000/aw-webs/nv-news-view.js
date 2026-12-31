'use strict';
const MEDI_SAYS={Photo:'Sent a photo',GIF:'Sent a GIF',Sticker:'Sent a sticker',Video:'Sent a video',Voice:'Sent a voice message',File:'Sent a file'};
const EDIT_KEEP=50;
const MARK_HEAD='mark: ';
const SKIP_KEEP=50;
const skipKeyz=rowz=>rowz.numb+':'+rowz.tsms;
let editHeld=null;
let editAway=false;
const attachHeld=new Map();
function waitText(tsms){const mins=Math.floor((Date.now()-new Date(tsms.replace(' ','T')))/60000);return mins>=0?(mins<60?mins+'m':mins<1440?Math.floor(mins/60)+'h':Math.floor(mins/1440)+'d'):'';}
async function copyText(evnt,text,done){evnt.stopPropagation();try{await navigator.clipboard.writeText(text);showToas(done);}catch(erro){showToas('Failed: '+erro.message);}}
const respText=rowz=>editHeld?.mark===skipKeyz(rowz)?editHeld.elem.value:userConf.edit[skipKeyz(rowz)]??rowz.resp;
function storeEdit(){const{mark,resp,elem}=editHeld,text=elem.value,rest=Object.entries(userConf.edit).filter(([keyz])=>keyz!==mark);if(text.trim()&&text!==resp)rest.push([mark,text]);setzConf({edit:Object.fromEntries(rest.slice(-EDIT_KEEP))});}
function saveEdit(){storeEdit();editHeld=null;drawMain();}
function holdEdit(rowz,elem){if(editHeld?.elem===elem)return;if(editHeld){storeEdit();setTimeout(drawMain);}editHeld={mark:skipKeyz(rowz),resp:rowz.resp,elem};}
function areaElem(rowz){const elem=makeElem('textarea',{class:'chat-edit','aria-label':'Reply',placeholder:'Type a reply',rows:2,onclick:evnt=>evnt.stopPropagation(),onfocus:()=>holdEdit(rowz,elem)});return elem;}
function editResp(evnt,rowz){evnt.stopPropagation();if(editHeld?.mark===skipKeyz(rowz))return editHeld.elem.value.trim()||rowz.resp?saveEdit():editHeld.elem.focus();if(editHeld){storeEdit();editHeld=null;}const elem=areaElem(rowz);elem.value=respText(rowz);holdEdit(rowz,elem);drawMain();elem.focus();}
const editLeft=targ=>!!editHeld&&!editHeld.elem.closest('.chat-resp')?.contains(targ);
addEventListener('pointerdown',evnt=>{editAway=editLeft(evnt.target);},true);
addEventListener('click',evnt=>{const held=editHeld;if(editAway&&editLeft(evnt.target))setTimeout(()=>{if(held&&editHeld===held)saveEdit();});editAway=false;},true);
function actsButt(icon,name,onclick){return makeElem('button',{class:'butt-soft',type:'button',onclick,onkeydown:evnt=>evnt.stopPropagation()},makeIcon(icon),name);}
function fileList(file){return file&&makeElem('div',{class:'chat-file'},file.split('\n').map(path=>makeElem('button',{class:'butt-soft',type:'button',title:path,onclick:evnt=>copyText(evnt,path,'File path copied'),onkeydown:evnt=>evnt.stopPropagation()},makeIcon('paperclip'),path.split(/[\\/]/).pop())));}
function attachAdd(evnt,rowz){evnt.stopPropagation();const pick=makeElem('input',{type:'file',multiple:true,onchange:()=>{attachHeld.set(skipKeyz(rowz),[...(attachHeld.get(skipKeyz(rowz))||[]),...pick.files]);drawMain();}});pick.click();}
function attachList(rowz){const list=attachHeld.get(skipKeyz(rowz));return list?.length&&makeElem('div',{class:'chat-file'},list.map((file,inde)=>actsButt('x',file.name,evnt=>{evnt.stopPropagation();list.splice(inde,1);drawMain();})));}
const tagzElem=(icon,text,full)=>makeElem('span',{class:'butt-soft chat-tagz',title:full},makeIcon(icon),text);
function messElem(mess){const tagz=MEDI_TAGS[mess];return makeElem('div',{class:'chat-mess'},tagz?[makeIcon(tagz[0]),' '+MEDI_SAYS[tagz[1]]]:mess);}
const openButt=href=>makeElem('a',{class:'butt-soft',href,target:'_blank',rel:'noopener noreferrer',onclick:evnt=>evnt.stopPropagation()},makeIcon('message-circle'),'chat');
function skipRows(evnt,rowz){evnt.stopPropagation();const keyz=skipKeyz(rowz),rest=userConf.skip.filter(item=>item!==keyz);rowz.hide=!rowz.hide;if(rowz.hide)rest.push(keyz);setzConf({skip:rest.slice(-SKIP_KEEP)});drawMain();}
function chatButt(rowz){const list=linkList(rowz.urlz),href=list.length===1&&list[0];return[actsButt(rowz.hide?'undo-2':'skip-forward',rowz.hide?'back':'skip',evnt=>skipRows(evnt,rowz)),href&&actsButt('link','link',evnt=>copyText(evnt,href,'Chat link copied')),href&&openButt(href)];}
function chatCard(rowz){const keyz=skipKeyz(rowz),edit=editHeld?.mark===keyz,text=respText(rowz),cmnt=rowz.kind==='cmnt',mark=rowz.name.startsWith(MARK_HEAD),name=mark?rowz.name.slice(MARK_HEAD.length):rowz.name,info=rowz.miss||(!rowz.resp&&'no draft yet'),head=makeElem('div',{class:'chat-head'},makeElem('b',null,name||(cmnt?'Comment':'(no name)')),makeElem('span',{class:'mute-text'},rowz.plat+(mark?' > mark':'')+(cmnt&&name?' · comment':'')),rowz.tsms&&makeElem('time',{class:'butt-soft chat-tagz',title:rowz.tsms},waitText(rowz.tsms),makeIcon('clock'))),mess=makeElem('div',{class:'chat-bubl'},messElem(rowz.mess)),resp=makeElem('div',{class:'chat-bubl chat-resp'},edit?editHeld.elem:text?makeElem('div',null,text):areaElem(rowz),fileList(rowz.file),attachList(rowz),makeElem('div',{class:'chat-acts'},info&&tagzElem('info',rowz.resp?'shop':rowz.miss?'need':'none',info),chatButt(rowz),actsButt('copy','text',evnt=>{const now=respText(rowz);if(now)return copyText(evnt,now,'Reply copied');evnt.stopPropagation();showToas('Nothing to copy yet');}),actsButt(edit?'check':'pencil',edit?'save':'edit',evnt=>editResp(evnt,rowz)),actsButt('paperclip','file',evnt=>attachAdd(evnt,rowz)),actsButt('send','send',evnt=>{evnt.stopPropagation();showToas('Send is not built yet');})));return rowzElem('div','card-item chat-item',rowz,{tabindex:0,onkeydown:evnt=>{if(evnt.key==='Enter'&&evnt.target===evnt.currentTarget)openRows(rowz)();}},head,mess,resp);}
function drawChat(tabl,list){const typing=editHeld&&document.activeElement===editHeld.elem;if(typing)queueMicrotask(()=>editHeld?.elem.focus());return makeElem('div',{class:'chat-list'},list.map(chatCard));}
VIEW_LIST.chat=drawChat;
