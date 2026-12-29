'use strict';
const PAGE_SIZE=25;
const viewStat={apps:null,tabl:null,page:0,find:'',pick:null,hide:false,menu:false,pinz:false,hove:false};
const HOVE_WAIT=150;
let hoveTime=0;
const CARD_MINI={card:240,chat:260,find:240};
const VIEW_ICON={tabl:'table',card:'layout-grid',chat:'message-circle',find:'search'};
const makeIcon=name=>makeElem('i',{'data-lucide':name});
const drawIcon=()=>lucide.createIcons();
const findElem=iden=>document.getElementById(iden);
function makeElem(tagz,attr,...kids){const elem=document.createElement(tagz);for(const [keyz,valu] of Object.entries(attr||{})){if(keyz.startsWith('on'))elem.addEventListener(keyz.slice(2),valu);else if(valu!==false&&valu!=null)elem.setAttribute(keyz,valu===true?'':valu);}elem.append(...kids.flat().filter(kidz=>kidz!=null&&kidz!==false));return elem;}
const tablKeyz=()=>viewStat.apps.name+'/'+viewStat.tabl.name;
function sortRows(list,tabl){const [colz,dirz]=userConf.sort[tablKeyz()]||[];if(!tabl.cols.includes(colz))return list;const sign=dirz==='down'?-1:1;return [...list].sort((left,rite)=>sign*String(left[colz]).localeCompare(String(rite[colz]),'en',{numeric:true}));}
const pickSubs=tabl=>tabl.subs&&(tabl.subs.find(item=>item.iden===userConf.subz[tablKeyz()])||tabl.subs[0]);
function findRows(tabl){const need=viewStat.find.toLowerCase(),test=pickSubs(tabl)?.test;return sortRows(tabl.rows.filter(rowz=>(viewStat.hide||!rowz.hide)&&(!test||test(rowz))&&(!need||tabl.cols.some(colz=>String(rowz[colz]).toLowerCase().includes(need)))),tabl);}
const hidcList=tabl=>userConf.hidc[tablKeyz()]??tabl.hidc??[];
const showCols=tabl=>tabl.cols.filter((colz,inde)=>!inde||!hidcList(tabl).includes(colz));
function setzSort(colz,dirz){setzConf({sort:{...userConf.sort,[tablKeyz()]:colz?[colz,dirz]:[]}});viewStat.page=0;drawMain();}
function flipSort(colz){const [from,dirz]=userConf.sort[tablKeyz()]||[];setzSort(from===colz&&dirz==='down'?'':colz,from===colz?'down':'upup');}
function headCell(colz){const [from,dirz]=userConf.sort[tablKeyz()]||[];return makeElem('th',{'aria-sort':from===colz?(dirz==='down'?'descending':'ascending'):false},makeElem('button',{class:'head-butt',onclick:()=>flipSort(colz)},colz,from===colz&&makeIcon(dirz==='down'?'arrow-down':'arrow-up')));}
function cutzPage(list,size){const last=Math.max(0,Math.ceil(list.length/size)-1);viewStat.page=Math.min(viewStat.page,last);return{part:list.slice(viewStat.page*size,(viewStat.page+1)*size),last};}
function makeFoot(list,last){const turn=step=>()=>{viewStat.page+=step;drawMain();};return makeElem('div',{class:'page-foot'},makeElem('span',{class:'mute-text'},list.length+' items · page '+(viewStat.page+1)+' of '+(last+1)),makeElem('button',{class:'butt-icon','aria-label':'Back',disabled:!viewStat.page,onclick:turn(-1)},makeIcon('chevron-left')),makeElem('button',{class:'butt-icon','aria-label':'Next',disabled:viewStat.page>=last,onclick:turn(1)},makeIcon('chevron-right')));}
const pickClas=(base,rowz)=>base+(viewStat.pick===rowz?' pick-item':'')+(rowz.hide?' hide-item':'');
const openRows=rowz=>()=>{if(viewStat.pinz&&viewStat.pick===rowz)return slimView()?shutDeta():pinzRows();const keep=viewStat.pick===rowz?readDraf():{};viewStat.pick=rowz;viewStat.pinz=true;drawMain();drawDeta(keep);};
function hoveRows(evnt,rowz){const elem=evnt.currentTarget;clearTimeout(hoveTime);if(evnt.pointerType!=='mouse'||slimView()||heldRows())return;hoveTime=setTimeout(()=>{if(!elem.isConnected||heldRows())return;viewStat.pick=rowz;viewStat.hove=true;showRows();},HOVE_WAIT);}
function rowzElem(tagz,base,rowz,attr,...kids){const elem=makeElem(tagz,{...attr,class:pickClas(base,rowz),'data-rowz':true,onclick:openRows(rowz),onpointerenter:evnt=>hoveRows(evnt,rowz),onpointerleave:()=>clearTimeout(hoveTime)},...kids);elem.rowz=rowz;return elem;}
const pickCols=()=>userConf.colz[tablKeyz()]||0;
const makeGrid=(numb,kids)=>makeElem('div',{class:'card-grid',style:'--colz-numb:'+numb},kids);
const paneWide=()=>findElem('main-pane').clientWidth-24;
const fitzNumb=mini=>Math.floor((paneWide()+6)/(mini+6));
const autoNumb=mini=>Math.max(1,Math.min(4,fitzNumb(mini)));
const linkList=valu=>String(valu).split('\n').filter(item=>/^https?:\/\//i.test(item));
const linkElem=(href,text)=>makeElem('a',{class:'link-item',href,target:'_blank',rel:'noopener noreferrer',onclick:evnt=>evnt.stopPropagation()},text);
function cellText(colz,valu){if(!viewStat.tabl.link?.includes(colz))return String(valu);const numb=linkList(valu).length;return numb>1?numb+' links':numb?'open':'';}
const toneNode=(colz,text)=>{const clas=viewStat.tabl.tone?.[colz]?.[text];return clas?makeElem('span',{class:clas},text):text;};
function cellNode(colz,valu){const list=viewStat.tabl.link?.includes(colz)?linkList(valu):[];return list.length===1?linkElem(list[0],'open'):toneNode(colz,cellText(colz,valu));}
function rowsWide(cols,list){const char=userConf.font*.6,func=viewStat.tabl.rowb?192:0;return func+cols.reduce((summ,colz,inde)=>summ+Math.min(inde===cols.length-1?160:240,12+char*list.reduce((most,rowz)=>Math.max(most,cellText(colz,rowz[colz]).length),colz.length+2)),0);}
function planView(tabl,list){const pick=pickCols()&&Math.min(pickCols(),Math.max(1,fitzNumb(150)));if(tabl.view!=='tabl')return{numb:pick||autoNumb(CARD_MINI[tabl.view])};const wide=rowsWide(showCols(tabl),list),fitz=fitzNumb(wide);const numb=pick||(fitz?Math.max(1,Math.min(4,fitz,Math.ceil(list.length/10))):autoNumb(220));return{numb,tile:wide>(paneWide()-(numb-1)*6)/numb};}
function drawTile(cols,list,numb){return makeGrid(numb,list.map(rowz=>rowzElem('button','card-item tile-item',rowz,{},makeElem('b',null,String(rowz[cols[0]])),cols.slice(1).filter(colz=>cellText(colz,rowz[colz])!=='').map(colz=>makeElem('span',null,makeElem('span',{class:'mute-text'},colz+' '),toneNode(colz,cellText(colz,rowz[colz])))))));}
function drawPart(cols,list){return makeElem('div',{class:'tabl-wrap'},makeElem('table',null,makeElem('thead',null,makeElem('tr',null,viewStat.tabl.rowb&&makeElem('th',null,'func'),cols.map(headCell))),makeElem('tbody',null,list.map(rowz=>rowzElem('tr','',rowz,{tabindex:0,onkeydown:evnt=>{if(evnt.key==='Enter'&&evnt.target.tagName==='TR')openRows(rowz)();}},viewStat.tabl.rowb&&makeElem('td',null,viewStat.tabl.rowb(rowz)),cols.map(colz=>makeElem('td',null,cellNode(colz,rowz[colz]))))))));}
function drawTabl(tabl,list,plan){const cols=showCols(tabl),size=Math.ceil(list.length/plan.numb);if(plan.tile)return drawTile(cols,list,plan.numb);return makeGrid(plan.numb,Array.from({length:plan.numb},(unus,inde)=>list.slice(inde*size,(inde+1)*size)).filter(part=>part.length).map(part=>drawPart(cols,part)));}
function drawCard(tabl,list,plan){return makeGrid(plan.numb,list.map(rowz=>rowzElem('button','card-item phot-item',rowz,{},makeElem('span',{class:'card-phot'},makeIcon('car')),makeElem('span',{class:'card-text'},makeElem('b',null,rowz.bran+' '+rowz.mode),makeElem('span',null,rowz.capt),makeElem('span',{class:'mute-text'},rowz.phot+' photos · '+rowz.tsms,rowz.warn&&makeElem('span',{class:'stat-warn'},' · '+rowz.warn))))));}
function drawChat(tabl,list,plan){const grou=GROU_LIST.map(([iden,name])=>makeElem('button',{class:'butt-soft grou-item'+(userConf.grou===iden?' pick-item':''),onclick:()=>{setzConf({grou:iden});viewStat.page=0;drawMain();}},name));return[makeElem('div',{class:'grou-list'},grou),makeGrid(plan.numb,list.map(rowz=>rowzElem('button','card-item mess-item',rowz,{},makeElem('span',{class:'mute-text'},rowz.name+' · '+rowz.tsms),rowz.text)))];}
const VIEW_LIST={tabl:drawTabl,card:drawCard,chat:drawChat};
