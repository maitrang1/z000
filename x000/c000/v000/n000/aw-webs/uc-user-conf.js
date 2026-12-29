'use strict';
const CONF_KEYZ='aw-conf';
const APPS_LIST=[],GROU_LIST=[];
const CONF_BASE={vers:1,them:'auto',font:13,side:false,sidw:168,detw:300,last:'',grou:'g1',favo:[],rece:[],shut:[],topz:[],sort:{},hidc:{},colz:{},subz:{}};
const clamNumb=(valu,mini,maxi,base)=>Number.isFinite(valu)?Math.min(maxi,Math.max(mini,Math.round(valu))):base;
const textList=valu=>Array.isArray(valu)?valu.filter(item=>typeof item==='string').slice(0,50):[];
const listMaps=valu=>Object.fromEntries(Object.entries(valu&&typeof valu==='object'?valu:{}).map(([keyz,list])=>[keyz,textList(list)]));
const numbMaps=valu=>Object.fromEntries(Object.entries(valu&&typeof valu==='object'?valu:{}).filter(([,numb])=>[1,2,3,4].includes(numb)));
const wordMaps=valu=>Object.fromEntries(Object.entries(valu&&typeof valu==='object'?valu:{}).filter(([,word])=>typeof word==='string'));
function loadConf(){let data={};try{data=JSON.parse(localStorage.getItem(CONF_KEYZ))||{};}catch{}if(data.vers!==CONF_BASE.vers)data={};return{vers:1,them:['auto','light','dark'].includes(data.them)?data.them:'auto',font:clamNumb(data.font,11,18,13),side:data.side===true,sidw:clamNumb(data.sidw,140,360,168),detw:clamNumb(data.detw,240,560,300),last:typeof data.last==='string'?data.last:'',grou:GROU_LIST.some(([iden])=>iden===data.grou)?data.grou:'g1',favo:textList(data.favo),rece:textList(data.rece).slice(0,4),shut:textList(data.shut),topz:textList(data.topz),sort:listMaps(data.sort),hidc:listMaps(data.hidc),colz:numbMaps(data.colz),subz:wordMaps(data.subz)};}
const userConf=loadConf();
function saveConf(){try{localStorage.setItem(CONF_KEYZ,JSON.stringify(userConf));}catch{}}
function applConf(){const root=document.documentElement;root.dataset.them=userConf.them==='auto'?(matchMedia('(prefers-color-scheme: dark)').matches?'dark':'light'):userConf.them;root.style.setProperty('--font-size',userConf.font+'px');root.style.setProperty('--side-wide',userConf.sidw+'px');root.style.setProperty('--deta-wide',userConf.detw+'px');document.body.classList.toggle('side-shut',!userConf.side);}
function setzConf(next){Object.assign(userConf,next);saveConf();applConf();}
function wipeConf(){try{localStorage.removeItem(CONF_KEYZ);}catch{}history.replaceState(null,'','#home');location.reload();}
const flipList=(list,item)=>list.includes(item)?list.filter(valu=>valu!==item):[...list,item];
