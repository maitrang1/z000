((mode,argz)=>{
const lowz=text=>(text||'').toLowerCase().replace(/\u2019/g,"'").trim();
const lins=elem=>(elem.innerText||'').split('\n').map(line=>line.trim()).filter(Boolean);
const main=document.querySelector('[role="main"]');
const root=main||document.body;
const feed=main||document.querySelector('a[href*="notif_id="],a[href*="/messages/t/"],a[href*="/messages/e2ee/t/"],[role="feed"],[role="article"]');
const barz=()=>[...document.querySelectorAll('[role="banner"] [aria-label], [role="navigation"] [aria-label]')].filter(elem=>elem.getBoundingClientRect().width>0);
const labl=list=>barz().find(elem=>list.some(word=>{const name=lowz(elem.getAttribute('aria-label'));return name===word||name.startsWith(word+',')||name.startsWith(word+' (')}));
if(mode==='halt'){
const urlz=location.href.toLowerCase();
if(urlz.includes('/checkpoint')||urlz.includes('two_step_verification')||urlz.includes('/two_factor'))return 'checkpoint';
if(document.querySelector('iframe[src*="captcha"]'))return 'captcha';
const zone=feed?[...document.querySelectorAll('[role="alertdialog"],[role="dialog"]')].filter(elem=>!elem.querySelector('a[href*="/messages/"],a[href*="notif_id="]')):[document.body];
const text=lowz(zone.map(elem=>elem?elem.innerText:'').join('\n'));
return argz.find(word=>text.includes(lowz(word)))||''}
if(mode==='user')return (document.cookie.match(/c_user=(\d+)/)||[])[1]||'';
if(mode==='noti'){
if(!root)return JSON.stringify({okay:false,text:'',rowz:[]});
const rowz=[],seen=new Set();
for(const link of root.querySelectorAll('a[href*="notif_id="]')){
const idnz=new URL(link.href).searchParams.get('notif_id'),line=lins(link);
if(!idnz||seen.has(idnz)||!line.length)continue;
seen.add(idnz);
const bold=link.querySelector('strong');
rowz.push({link:link.href,line,bold:bold?bold.innerText.trim():''})}
return JSON.stringify({okay:true,text:lowz(root.innerText).slice(0,600),rowz})}
const wait=node=>[...node.querySelectorAll('[role="status"][aria-label]')].some(item=>/^(loading|đang tải)/.test(lowz(item.getAttribute('aria-label')))&&item.getBoundingClientRect().height>0);
if(mode==='pinz'){
const text=lowz(document.body.innerText);
return argz.find(word=>text.includes(lowz(word)))||''}
if(mode==='load'){
const grids=[...document.querySelectorAll('[role="grid"]')].filter(grid=>grid.getBoundingClientRect().height>0);
if(!grids.length||grids.some(wait))return '';
return String([...document.querySelectorAll('a[href*="/messages/t/"],a[href*="/messages/e2ee/t/"]')].filter(link=>link.getClientRects().length).length)}
if(mode==='chat'){
const rowz=[],seen=new Set();
let busy=0;
for(const link of document.querySelectorAll('a[href*="/messages/t/"],a[href*="/messages/e2ee/t/"]')){
if(!link.getClientRects().length)continue;
const hitz=link.getAttribute('href').match(/\/messages\/(?:e2ee\/)?t\/([^\/?#]+)/),line=lins(link);
if(!hitz||seen.has(hitz[1])||!line.length)continue;
seen.add(hitz[1]);
if(wait(link.closest('[role="row"]')||link)){busy++;continue}
rowz.push({link:link.href,line,bold:''})}
return JSON.stringify({okay:true,text:location.pathname,busy,rowz})}
if(mode==='fold'){
const hits=[...document.querySelectorAll('span')].filter(item=>!item.closest('[role="banner"]')&&item.getBoundingClientRect().height>0&&argz.includes(lowz(item.innerText)));
const elem=hits.find(item=>!item.closest('a[href]'));
if(!elem)return hits.length?'link':'';
elem.scrollIntoView({block:'center',behavior:'instant'});
const rect=elem.getBoundingClientRect();
const xpos=rect.left+rect.width/2,ypos=rect.top+rect.height/2,over=document.elementFromPoint(xpos,ypos);
return rect.width&&over&&elem.contains(over)?xpos+' '+ypos:''}
if(mode==='diag'){
const safe=['groups','posts','permalink','permalink.php','profile.php','story.php','photo.php','photo','watch','reel','videos','events','notifications','messages','t','e2ee','marketplace','friends'];
const shap=link=>{const urlz=new URL(link.href,location.href),path=urlz.pathname.split('/').map(part=>!part||safe.includes(part)?part:'*').join('/'),tagz=urlz.searchParams.get('notif_t');return path+' ?'+[...urlz.searchParams.keys()].join(',')+(tagz?' notif_t='+tagz:'')};
const tall=elem=>Math.round(elem.getBoundingClientRect().height);
const desc=elem=>elem.tagName+' role='+(elem.getAttribute('role')||'-')+' high='+tall(elem);
const known=/^(back to previous page|facebook|search facebook|facebook menu|messenger|notifications|account|settings|start a new message|search messenger|chats|all chats|loading|marketplace|more options for|seen by)/;
const tally=list=>{const kept=new Map();for(const item of list)kept.set(item,(kept.get(item)||0)+1);return [...kept].slice(0,40).map(([item,numb])=>numb+'x '+item)};
const out=['path '+location.pathname,'lang '+document.documentElement.lang,'main '+!!main,'--- main links',...tally([...document.querySelectorAll('a[href]')].map(shap)),'--- main roles',...tally([...document.querySelectorAll('[role]')].map(desc)),'--- bar labels',...tally(barz().map(elem=>desc(elem)+' '+((lowz(elem.getAttribute('aria-label')).match(known)||['*'])[0]))),'--- marketplace nodes'];
for(const elem of document.querySelectorAll('body *')){
if(out.length>200||!tall(elem)||![...elem.childNodes].some(node=>node.nodeType===3&&/marketplace/i.test(node.textContent)))continue;
const chain=[];
for(let node=elem;node&&node!==document.body&&chain.length<8;node=node.parentElement)chain.push(node.tagName+'/'+(node.getAttribute('role')||'-')+'/'+(node.getAttribute('tabindex')||'-')+'/'+tall(node));
out.push('same='+(lowz(elem.innerText)==='marketplace')+' dialog='+!!elem.closest('[role="dialog"]')+' chain '+chain.join(' < '))}
return out.join('\n')}
if(mode==='badg'){
const elem=labl(argz);
return elem?String((elem.getAttribute('aria-label').match(/\d+/)||[0])[0]):''}
if(mode==='scrl')window.scrollBy(0,Math.round(innerHeight*0.8));
return ''})
