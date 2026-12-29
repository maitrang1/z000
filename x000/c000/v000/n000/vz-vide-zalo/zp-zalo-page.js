(()=>{if(window.__zalo)return;
const note={sent:0,answ:null,upld:null,list:null,rows:[]};
const flat=item=>String(item||'').normalize('NFC').replace(/\s+/g,' ').trim();
const text=node=>flat(node&&node.innerText);
const seen=node=>{const rect=node.getBoundingClientRect();return rect.width>0&&rect.height>0};
const titl=()=>[...document.querySelectorAll('div')].find(node=>node.childElementCount===0&&text(node)==='Nội dung do AI tạo');
const sign=()=>[...document.querySelectorAll('button')].find(node=>text(node).startsWith('Đăng nhập Zalo')&&seen(node));
const maps={titl,sign,open:()=>[...document.querySelectorAll('button')].find(node=>!node.closest('.ant-modal')&&text(node)==='Đăng video'&&seen(node)),file:()=>document.querySelector('.ant-modal input[type=file]'),capt:()=>document.querySelector('.input-conteneditable'),aitg:()=>titl()?.parentElement.querySelector('[role=switch]'),push:()=>[...(titl()?.parentElement.parentElement.children||[])].find(node=>node.tagName==='BUTTON'&&text(node)==='Đăng video')};
const body=conn=>{try{return typeof conn.response==='string'?JSON.parse(conn.response):conn.response}catch{return null}};
const open=XMLHttpRequest.prototype.open,send=XMLHttpRequest.prototype.send;
XMLHttpRequest.prototype.open=function(meth,urlz,...rest){this.__meth=String(meth).toUpperCase();this.__path=new URL(urlz,location.href).pathname;return open.call(this,meth,urlz,...rest)};
XMLHttpRequest.prototype.send=function(data){const post=this.__meth==='POST';const kind=post&&/^\/v2\/(public-api|xhr)\/video$/.test(this.__path)?'answ':post&&data instanceof FormData&&data.has('video')?'upld':!post&&/^\/v2\/(public-api|xhr)\/video\/list$/.test(this.__path)?'list':'';if(kind){if(kind==='answ')note.sent=1;this.addEventListener('loadend',()=>{note[kind]={code:this.status,body:body(this)};if(kind==='list')note.rows.push(...(note.list.body?.data?.videos||[]))})}return send.call(this,data)};
window.__zalo={
node:name=>maps[name](),
have:name=>maps[name]()?'yess':'',
spot:name=>{const node=maps[name]();if(!node)return '';node.scrollIntoView({block:'center',inline:'center'});const rect=node.getBoundingClientRect();const posx=rect.x+rect.width/2,posy=rect.y+rect.height/2;const hits=document.elementFromPoint(posx,posy);return hits&&(node===hits||node.contains(hits))?Math.round(posx)+','+Math.round(posy):''},
stat:()=>location.hostname==='id.zalo.me'||maps.sign()?'logi':location.pathname.includes('/register')?'chan':maps.open()?'redy':'wait',
typd:word=>text(maps.capt()).includes(flat(word))?'yess':'',
aion:()=>maps.aitg()?.getAttribute('aria-checked')==='true'?'yess':'',
halt:keys=>{const capt=[...document.querySelectorAll('iframe[src*=captcha],[class*=captcha],[id*=captcha]')].find(seen);if(capt)return 'captcha';const full=[...document.querySelectorAll('.ant-modal,.ant-message,.ant-notification,[role=alert]')].map(node=>text(node).toLowerCase()).join(' ');return keys.find(word=>full.includes(flat(word).toLowerCase()))||''},
post:()=>{const answ=note.answ,upld=note.upld;if(answ){const data=answ.body;if(answ.code===200&&data&&data.error===0)return 'done '+(data.data?.id||'');if(answ.code===200&&data&&data.error)return 'deny '+data.error;return 'lost'}if(!note.sent&&upld&&(upld.code!==200||upld.body?.err||upld.body?.error))return 'drop '+upld.code;return ''},
list:()=>note.list?'yess':'',
find:(word,from)=>{const item=note.rows.find(each=>{const time=each.createdTime>1e12?each.createdTime/1000:each.createdTime;return time>=from&&flat(each.description).startsWith(flat(word))});return item?String(item.id):''},
dump:()=>'list '+JSON.stringify(note.rows[0]||note.list?.body||null).slice(0,1500)+'\n'+location.href+' view '+innerWidth+'x'+innerHeight+'\n'+Object.keys(maps).map(name=>{const node=maps[name]();if(!node)return name+' none';const rect=node.getBoundingClientRect();const hits=document.elementFromPoint(rect.x+rect.width/2,rect.y+rect.height/2);return name+' '+[rect.x,rect.y,rect.width,rect.height].map(Math.round).join(',')+' top '+(hits?hits.tagName+'.'+String(hits.className).slice(0,60):'none')}).join('\n')+'\ncapt '+JSON.stringify(maps.capt()?.innerText||'')+'\n'+[...document.querySelectorAll('input,button,[role=button],[role=switch],[role=dialog],[contenteditable=true]')].slice(0,300).map(node=>[node.tagName,node.type||'',node.getAttribute('role')||'',String(node.className).slice(0,60),text(node).slice(0,40)].join('|')).join('\n')
};
})()
