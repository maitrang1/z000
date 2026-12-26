((mode,argz)=>{
const lowz=text=>(text||'').toLowerCase().replace(/\u2019/g,"'").trim();
const lins=elem=>(elem.innerText||'').split('\n').map(line=>line.trim()).filter(Boolean);
const main=document.querySelector('[role="main"]');
const barz=()=>[...document.querySelectorAll('[role="banner"] [aria-label], [role="navigation"] [aria-label]')].filter(elem=>elem.getBoundingClientRect().width>0);
const labl=list=>barz().find(elem=>list.some(word=>{const name=lowz(elem.getAttribute('aria-label'));return name===word||name.startsWith(word+',')||name.startsWith(word+' (')}));
if(mode==='halt'){
const urlz=location.href.toLowerCase();
if(urlz.includes('/checkpoint')||urlz.includes('two_step_verification')||urlz.includes('/two_factor'))return 'checkpoint';
if(document.querySelector('iframe[src*="captcha"]'))return 'captcha';
const zone=main?[...document.querySelectorAll('[role="alertdialog"],[role="dialog"]')].filter(elem=>!elem.querySelector('a[href*="/messages/"]')):[document.body];
const text=lowz(zone.map(elem=>elem?elem.innerText:'').join('\n'));
return argz.find(word=>text.includes(lowz(word)))||''}
if(mode==='user')return (document.cookie.match(/c_user=(\d+)/)||[])[1]||'';
if(mode==='noti'){
if(!main)return JSON.stringify({okay:false,text:'',rowz:[]});
const rowz=[],seen=new Set();
for(const link of main.querySelectorAll('a[href*="notif_id="]')){
const idnz=new URL(link.href).searchParams.get('notif_id'),line=lins(link);
if(!idnz||seen.has(idnz)||!line.length)continue;
seen.add(idnz);
const bold=link.querySelector('strong');
rowz.push({link:link.href,line,bold:bold?bold.innerText.trim():''})}
return JSON.stringify({okay:true,text:lowz(main.innerText).slice(0,600),rowz})}
if(mode==='chat'){
const rowz=[],seen=new Set();
for(const link of document.querySelectorAll('a[href*="/messages/t/"],a[href*="/messages/e2ee/t/"]')){
if((main&&main.contains(link))||!link.getClientRects().length)continue;
const hitz=link.getAttribute('href').match(/\/messages\/(?:e2ee\/)?t\/([^\/?#]+)/),line=lins(link);
if(!hitz||seen.has(hitz[1])||!line.length)continue;
seen.add(hitz[1]);
rowz.push({link:link.href,line,bold:''})}
return JSON.stringify({okay:true,text:location.pathname,rowz})}
if(mode==='spot'){
const elem=labl(argz);
if(!elem||elem.closest('a[href*="/messages"]'))return '';
const rect=elem.getBoundingClientRect();
return (rect.left+rect.width/2)+' '+(rect.top+rect.height/2)}
if(mode==='fold'){
const pops=[...document.querySelectorAll('[role="dialog"]')].find(pane=>pane.querySelector('a[href*="/messages/"]'));
if(!pops)return '';
const elem=[...pops.querySelectorAll('a,[role="button"],[role="link"],[role="row"],[tabindex="0"]')].find(item=>{const high=item.getBoundingClientRect().height;return high>0&&high<=120&&argz.includes(lowz(lins(item).find(line=>!/^(unread|chưa đọc)$/i.test(line))))});
if(!elem)return '';
const link=elem.closest('a[href]')||elem.querySelector('a[href]'),href=link?link.getAttribute('href'):'';
if(/\/messages\/(e2ee\/)?t\/|^(https:\/\/[^\/]+)?\/marketplace/.test(href))return 'link';
elem.scrollIntoView({block:'center',behavior:'instant'});
const rect=elem.getBoundingClientRect();
const xpos=rect.left+rect.width/2,ypos=rect.top+rect.height/2,over=document.elementFromPoint(xpos,ypos);
return rect.width&&over&&elem.contains(over)?xpos+' '+ypos:''}
if(mode==='badg'){
const elem=labl(argz);
return elem?String((elem.getAttribute('aria-label').match(/\d+/)||[0])[0]):''}
if(mode==='scrl')window.scrollBy(0,Math.round(innerHeight*0.8));
return ''})
