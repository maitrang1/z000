'use strict';
function readHash(){const hash=location.hash.slice(1);const [name,part]=hash.split('/');const apps=APPS_LIST.find(item=>item.name===name)||null;Object.assign(viewStat,{apps,tabl:apps&&(apps.tabl.find(item=>item.name===part)||apps.tabl[0])||null,page:0,find:'',pick:null,menu:false,pinz:false,hove:false});setzConf({last:apps?hash:'home',rece:apps?[apps.name,...userConf.rece.filter(item=>item!==apps.name)].slice(0,4):userConf.rece});findElem('find-inpu').value='';findElem('side-pane').classList.remove('open-side');drawSide();drawMain();drawDeta();}
const slimView=()=>matchMedia('(max-width:900px)').matches;
findElem('find-inpu').addEventListener('input',evnt=>{viewStat.find=evnt.target.value;viewStat.page=0;drawMain();});
findElem('menu-butt').addEventListener('click',()=>slimView()?findElem('side-pane').classList.toggle('open-side'):setzConf({side:!userConf.side}));
findElem('them-butt').addEventListener('click',()=>setzConf({them:document.documentElement.dataset.them==='dark'?'light':'dark'}));
findElem('font-less').addEventListener('click',()=>{setzConf({font:Math.max(11,userConf.font-1)});drawMain();});
findElem('font-more').addEventListener('click',()=>{setzConf({font:Math.min(18,userConf.font+1)});drawMain();});
findElem('wipe-butt').addEventListener('click',wipeConf);
findElem('undo-butt').addEventListener('click',undoLast);
addEventListener('keydown',evnt=>{if(evnt.key!=='Escape'||document.querySelector('dialog[open],#step-menu'))return;const menu=document.querySelector('.menu-wrap[open]');if(menu){menu.open=false;viewStat.menu=false;}else if(viewStat.pinz)shutDeta();},true);
function shutPops(targ){for(const menu of document.querySelectorAll('.menu-wrap[open]'))if(!menu.contains(targ)){menu.open=false;if(menu.closest('.main-pane'))viewStat.menu=false;}if(targ.closest('a.side-item')||!targ.closest('.side-pane,#menu-butt'))findElem('side-pane').classList.remove('open-side');}
addEventListener('click',evnt=>shutPops(evnt.target),true);
matchMedia('(prefers-color-scheme: dark)').addEventListener('change',applConf);
addEventListener('hashchange',readHash);
let paneLast=0;
new ResizeObserver(()=>{const wide=findElem('main-pane').clientWidth;if(wide!==paneLast){paneLast=wide;drawMain();}}).observe(findElem('main-pane'));
initGrip('side-grip','sidw',1,140,360);
initGrip('deta-grip','detw',-1,240,560);
applConf();
if(!location.hash&&userConf.last)history.replaceState(null,'','#'+userConf.last);
readHash();
drawIcon();
