'use strict';
const PAGE_SIZE=25;
const viewStat={apps:null,tabl:null,page:0,find:'',pick:null,hide:false,menu:false};
const VIEW_ICON={tabl:'table',card:'layout-grid',chat:'message-circle'};
const makeIcon=name=>makeElem('i',{'data-lucide':name});
const drawIcon=()=>lucide.createIcons();
const findElem=iden=>document.getElementById(iden);
function makeElem(tagz,attr,...kids){const elem=document.createElement(tagz);for(const [keyz,valu] of Object.entries(attr||{})){if(keyz.startsWith('on'))elem.addEventListener(keyz.slice(2),valu);else if(valu!==false&&valu!=null)elem.setAttribute(keyz,valu===true?'':valu);}elem.append(...kids.flat().filter(kidz=>kidz!=null&&kidz!==false));return elem;}
const tablKeyz=()=>viewStat.apps.name+'/'+viewStat.tabl.name;
function sortRows(list,tabl){const [colz,dirz]=userConf.sort[tablKeyz()]||[];if(!tabl.cols.includes(colz))return list;const sign=dirz==='down'?-1:1;return [...list].sort((left,rite)=>sign*String(left[colz]).localeCompare(String(rite[colz]),'en',{numeric:true}));}
function findRows(tabl){const need=viewStat.find.toLowerCase();return sortRows(tabl.rows.filter(rowz=>(viewStat.hide||!rowz.hide)&&(!need||tabl.cols.some(colz=>String(rowz[colz]).toLowerCase().includes(need)))),tabl);}
const showCols=tabl=>tabl.cols.filter((colz,inde)=>!inde||!(userConf.hidc[tablKeyz()]||[]).includes(colz));
function setzSort(colz,dirz){setzConf({sort:{...userConf.sort,[tablKeyz()]:colz?[colz,dirz]:[]}});viewStat.page=0;drawMain();}
function flipSort(colz){const [from,dirz]=userConf.sort[tablKeyz()]||[];setzSort(from===colz&&dirz==='down'?'':colz,from===colz?'down':'upup');}
function headCell(colz){const [from,dirz]=userConf.sort[tablKeyz()]||[];return makeElem('th',{'aria-sort':from===colz?(dirz==='down'?'descending':'ascending'):false},makeElem('button',{class:'head-butt',onclick:()=>flipSort(colz)},colz,from===colz&&makeIcon(dirz==='down'?'arrow-down':'arrow-up')));}
function cutzPage(list){const last=Math.max(0,Math.ceil(list.length/PAGE_SIZE)-1);viewStat.page=Math.min(viewStat.page,last);return{part:list.slice(viewStat.page*PAGE_SIZE,(viewStat.page+1)*PAGE_SIZE),last};}
function makeFoot(list,last){const turn=step=>()=>{viewStat.page+=step;drawMain();};return makeElem('div',{class:'page-foot'},makeElem('span',{class:'mute-text'},list.length+' items · page '+(viewStat.page+1)+' of '+(last+1)),makeElem('button',{class:'butt-icon','aria-label':'Back',disabled:!viewStat.page,onclick:turn(-1)},makeIcon('chevron-left')),makeElem('button',{class:'butt-icon','aria-label':'Next',disabled:viewStat.page>=last,onclick:turn(1)},makeIcon('chevron-right')));}
const pickClas=(base,rowz)=>base+(viewStat.pick===rowz?' pick-item':'')+(rowz.hide?' hide-item':'');
const openRows=rowz=>()=>{viewStat.pick=rowz;drawMain();drawDeta();};
const pickCols=()=>userConf.colz[tablKeyz()]||0;
const makeGrid=(numb,kids)=>makeElem('div',{class:'card-grid'+(numb===1?' list-mode':''),style:'--colz-numb:'+numb},kids);
function drawTile(cols,list){return makeGrid(pickCols(),list.map(rowz=>makeElem('button',{class:pickClas('card-item',rowz),onclick:openRows(rowz)},cols.map(colz=>makeElem('span',{class:'tile-line'},makeElem('span',{class:'mute-text'},colz),String(rowz[colz]))))));}
function drawTabl(tabl,list){const cols=showCols(tabl);if(pickCols())return drawTile(cols,list);return makeElem('div',{class:'tabl-wrap'},makeElem('table',null,makeElem('thead',null,makeElem('tr',null,cols.map(headCell))),makeElem('tbody',null,list.map(rowz=>makeElem('tr',{class:pickClas('',rowz),tabindex:0,onclick:openRows(rowz),onkeydown:evnt=>{if(evnt.key==='Enter')openRows(rowz)();}},cols.map(colz=>makeElem('td',{'data-labl':colz},String(rowz[colz]))))))));}
function drawCard(tabl,list){return makeGrid(pickCols()||4,list.map(rowz=>makeElem('button',{class:pickClas('card-item',rowz),onclick:openRows(rowz)},makeElem('span',{class:'card-phot'},makeIcon('car')),makeElem('b',null,rowz.bran+' '+rowz.mode),makeElem('span',null,rowz.capt),makeElem('span',{class:'mute-text'},rowz.phot+' photos · '+rowz.tsms),rowz.warn&&makeElem('span',{class:'mute-text stat-warn'},rowz.warn))));}
function drawChat(tabl,list){const grou=GROU_LIST.map(([iden,name])=>makeElem('button',{class:'butt-soft grou-item'+(userConf.grou===iden?' pick-item':''),onclick:()=>{setzConf({grou:iden});viewStat.page=0;drawMain();}},name));return makeElem('div',{class:'chat-wrap'},makeElem('div',{class:'grou-list'},grou),makeElem('div',{class:'chat-list'},list.map(rowz=>makeElem('button',{class:pickClas('mess-item',rowz),onclick:openRows(rowz)},makeElem('div',{class:'mute-text'},rowz.name+' · '+rowz.tsms),rowz.text))));}
const VIEW_LIST={tabl:drawTabl,card:drawCard,chat:drawChat};
