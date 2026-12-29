((mode,argz)=>{
const lowz=text=>(text||'').toLowerCase().replace(/\u2019/g,"'").trim();
const lins=elem=>(elem.innerText||'').split('\n').map(line=>line.trim()).filter(Boolean);
const main=document.querySelector('[role="main"]');
const seen=elem=>{const rect=elem.getBoundingClientRect();return rect.width>0&&rect.height>0};
const spot=elem=>{elem.scrollIntoView({block:'center',behavior:'instant'});const rect=elem.getBoundingClientRect(),xpos=rect.left+rect.width/2,ypos=rect.top+rect.height/2,over=document.elementFromPoint(xpos,ypos);return rect.width&&over&&(elem.contains(over)||over.contains(elem))?xpos+' '+ypos:''};
const grid=()=>{const list=[...document.querySelectorAll('[role="grid"]')].filter(seen);return list.find(item=>argz.includes(lowz(item.getAttribute('aria-label'))))};
const wait=node=>[...node.querySelectorAll('[role="status"][aria-label]')].some(item=>/^(loading|đang tải)/.test(lowz(item.getAttribute('aria-label')))&&item.getBoundingClientRect().height>0);
const link='a[href*="/messages/t/"],a[href*="/messages/e2ee/t/"]';
if(mode==='halt'){
const urlz=location.href.toLowerCase();
if(urlz.includes('/checkpoint')||urlz.includes('two_step_verification')||urlz.includes('/two_factor'))return 'checkpoint';
if(document.querySelector('iframe[src*="captcha"]'))return 'captcha';
const chat=urlz.includes('/messages');
const zone=chat?[...document.querySelectorAll('[role="alertdialog"],[role="dialog"]')]:[...document.querySelectorAll('[role="alertdialog"],[role="dialog"]'),...(main?[]:[document.body])];
const text=lowz(zone.map(elem=>elem.innerText).join('\n'));
return argz.find(word=>text.includes(lowz(word)))||''}
if(mode==='user')return (document.cookie.match(/c_user=(\d+)/)||[])[1]||'';
if(mode==='load'){
const list=[...document.querySelectorAll('[role="grid"]')].filter(seen);
if(!list.length||list.some(wait))return '';
return String([...document.querySelectorAll(link)].filter(item=>item.getClientRects().length).length)}
if(mode==='fold'){
const hits=[...document.querySelectorAll('span')].filter(item=>!item.closest('[role="banner"]')&&item.getBoundingClientRect().height>0&&argz.includes(lowz(item.innerText)));
const elem=hits.find(item=>!item.closest('a[href]'));
return elem?spot(elem):''}
if(mode==='rows'){
const zone=grid();
if(!zone)return JSON.stringify({okay:false,rowz:[]});
const rowz=[],done=new Set();
for(const item of zone.querySelectorAll(link)){
const hits=item.getAttribute('href').match(/\/messages\/(?:e2ee\/)?t\/([^\/?#]+)/),line=lins(item);
if(!hits||done.has(hits[1])||!line.length||wait(item.closest('[role="row"]')||item))continue;
done.add(hits[1]);
const bold=[...item.querySelectorAll('span[dir="auto"]')].some(part=>part.innerText.trim()&&+getComputedStyle(part).fontWeight>=600&&lowz(part.innerText)!==lowz(line[0]));
const abbr=item.querySelector('abbr');
rowz.push({thrd:hits[1],link:item.getAttribute('href'),head:line[0],when:abbr?lowz(abbr.getAttribute('aria-label')||abbr.innerText):'',bold})}
return JSON.stringify({okay:true,rowz})}
if(mode==='scrl'){
const zone=grid();
if(!zone)return '';
const roll=part=>part.scrollHeight>part.clientHeight+40&&/auto|scroll/.test(getComputedStyle(part).overflowY);
let node=zone;
while(node&&!roll(node))node=node.parentElement;
if(!node)node=[...zone.querySelectorAll('div')].find(roll);
if(!node)return 'end';
node.scrollTop=node.scrollHeight;
return 'yes'}
if(mode==='open'){
const zone=grid();
if(!zone)return '';
const item=[...zone.querySelectorAll(link)].find(part=>part.getAttribute('href')===argz[argz.length-1]);
return item?spot(item):''}
if(mode==='peek'){
const outz=['path '+location.pathname.replace(/\d{5,}/g,'N'),'main '+!!main];
for(const item of document.querySelectorAll('a[href]')){if(!seen(item))continue;const urlz=new URL(item.href,location.href);if(urlz.pathname.startsWith('/messages'))continue;const rect=item.getBoundingClientRect();outz.push('link '+urlz.pathname+' ?'+[...urlz.searchParams.keys()].join(',')+' | at '+Math.round(rect.left)+','+Math.round(rect.top)+' | '+(item.getAttribute('aria-label')||lins(item).join(' / ')).slice(0,60))}
for(const item of document.querySelectorAll('[role="button"],button')){if(!seen(item))continue;const rect=item.getBoundingClientRect();const name=(item.getAttribute('aria-label')||lins(item).join(' / ')).slice(0,60);if(name)outz.push('bttn '+name+' | at '+Math.round(rect.left)+','+Math.round(rect.top))}
outz.push('view '+innerWidth+'x'+innerHeight+' page '+document.documentElement.scrollWidth+'x'+document.documentElement.scrollHeight+' at '+scrollX+','+scrollY);
for(const item of document.querySelectorAll('a[href*="/marketplace/"]'))outz.unshift('any '+item.getAttribute('href').split('?')[0]+' '+Math.round(item.getBoundingClientRect().left)+','+Math.round(item.getBoundingClientRect().top)+' size '+Math.round(item.getBoundingClientRect().width));
for(const node of document.querySelectorAll('div'))if(node.scrollHeight>node.clientHeight+80&&node.clientHeight>60&&/auto|scroll/.test(getComputedStyle(node).overflowY)){const rect=node.getBoundingClientRect();outz.unshift('roll '+Math.round(rect.left)+','+Math.round(rect.top)+' '+Math.round(rect.width)+'x'+node.clientHeight+' high '+node.scrollHeight+' top '+Math.round(node.scrollTop)+' rows '+node.querySelectorAll('[role="row"]').length)}
return outz.slice(0,150).join('\n')}
if(mode==='uidz'){
for(const [pick,patt] of [['a[href*="/marketplace/profile/"]',/\/marketplace\/profile\/(\d+)/],['a[href*="/marketplace/you/rate/"]',/\/marketplace\/you\/rate\/\d+\/(\d+)/]])for(const item of document.querySelectorAll(pick)){const hits=item.getAttribute('href').match(patt);if(hits&&seen(item))return hits[1]}
return ''}
if(mode==='rise'){
const node=[...document.querySelectorAll('div')].find(part=>part.scrollHeight>part.clientHeight+80&&part.clientHeight>200&&part.getBoundingClientRect().left>200&&/auto|scroll/.test(getComputedStyle(part).overflowY));
if(!node)return '';
node.scrollTop=0;
return 'yes'}
if(mode==='face'){
if(!main)return JSON.stringify({stat:'lost',spot:''});
const cutz=argz.indexOf('|'),adds=argz.slice(0,cutz),sent=argz.slice(cutz+1);
const list=[...main.querySelectorAll('[role="button"],a[role="link"],button')].filter(elem=>seen(elem)&&elem.getBoundingClientRect().top+window.scrollY<900&&elem.getAttribute('aria-disabled')!=='true');
const name=elem=>lowz(elem.getAttribute('aria-label')||elem.innerText);
const hits=words=>list.find(elem=>words.some(word=>name(elem)===word||name(elem).startsWith(word+' ')));
if(hits(sent))return JSON.stringify({stat:'sent',spot:''});
const addz=hits(adds);
if(addz)return JSON.stringify({stat:'addz',spot:spot(addz)});
if(hits(['friends','bạn bè','message','nhắn tin','follow','theo dõi']))return JSON.stringify({stat:'have',spot:''});
return JSON.stringify({stat:'lost',spot:''})}
return ''})
