(({task,argz})=>{
const getz=(slct,root)=>(root||document).querySelector(slct);
const allz=(slct,root)=>[...(root||document).querySelectorAll(slct)];
const text=(slct,root)=>{const elem=getz(slct,root);return elem?elem.textContent.replace(/\s+/g,' ').trim():''};
const norm=strz=>(strz||'').toLowerCase().replace(/[^\p{L}\p{N}]/gu,'');
const escz=strz=>strz.toLowerCase().split(/[\s\-_]+/).filter(Boolean).map(wrdz=>wrdz.replace(/[.*+?^${}()|[\]\\]/g,'\\$&')).join('[\\s\\-]?');
const word=(strz,part)=>new RegExp('(^|[^a-z0-9])'+part+'($|[^a-z0-9])','i').test(strz||'');
const fold=strz=>(strz||'').normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/đ/gi,'d').toLowerCase();
const holz=(strz,part)=>{const runs=fold(part).match(/[a-z]+|\d+/g);if(!runs)return false;const lead=/^\d/.test(runs[0])?'\\d':'[a-z]',tail=/\d$/.test(runs[runs.length-1])?'\\d':'[a-z]';return new RegExp('(?<!'+lead+')'+runs.join('[^a-z0-9]*')+'(?!'+tail+')').test(fold(strz))};
const mods=()=>[argz.mode,...(argz.mods||[])].filter(Boolean),brns=()=>[argz.bran,...(argz.brns||[])].filter(Boolean);
const hits=strz=>mods().some(modz=>fold(modz).replace(/[^a-z0-9]/g,'').length<3?brns().some(bran=>holz(strz,bran+' '+modz)):holz(strz,modz));
const gear=strz=>/bán tự|hỗn hợp/i.test(strz)?'semi-automatic':/tự động|\bAT\b|CVT|DCT|AMT|\bIVT\b/i.test(strz)?'automatic':/số tay|số sàn|\bMT\b/i.test(strz)?'manual':'';
const fuel=strz=>/hybrid|\b[PM]?HEV\b/i.test(strz)?'hybrid':/(thuần|xe|động cơ|máy|chạy) điện|(^|\n)\s*điện\s*($|\n)|\bB?EV\b/i.test(strz)?'electric':/xăng/i.test(strz)?'gasoline':/dầu|diesel/i.test(strz)?'diesel':'';
const tels=strz=>((strz||'').match(/(?:\+84|\b0)(?:[ .\-]?\d){9}(?!\d)/g)||[]).map(valx=>valx.replace(/[ .\-]/g,''));
const mail=strz=>((strz||'').match(/[\w.+-]+@[\w-]+\.[\w.]{2,}/)||[''])[0];
const cash=strz=>{strz=strz||'';const dobj=strz.replace(/\D/g,'');if(dobj.length>=8&&/^[\d.,\s]+(đ|vnđ|vnd)?$/i.test(strz.trim()))return Math.round(Number(dobj)/1e6);const bill=strz.match(/(\d+(?:[.,]\d+)?)\s*tỷ(?:\s*(\d{1,3})(?!\d)(\s*(?:triệu|tr(?![\p{L}])))?)?/iu),mtch=strz.match(/(\d{2,4})\s*(?:triệu|tr(?![\p{L}]))/iu);if(bill){const valv=Number(bill[1].replace(',','.'))*1000;return Math.round(valv+(bill[2]?Number(bill[3]?bill[2]:bill[2].padEnd(3,'0')):0))}return mtch?Number(mtch[1]):0};
const yearFrom=strz=>Number(((strz||'').match(/(?<![\d.,])(19[89]\d|20[0-4]\d)(?![\d.,]|\s*km)/i)||[])[1])||0;
const spot=elem=>{if(!elem)return '';elem.scrollIntoView({block:'center'});const root=elem.getClientRects()[0];return root?Math.round(root.x+root.width/2)+' '+Math.round(root.y+root.height/2):''};
const prod=()=>{for(const slct of allz('script[type="application/ld+json"]')){try{const jobj=JSON.parse(slct.textContent);if(jobj['@type']==='Product')return jobj}catch(elem){}}return null};
const kmsz=strz=>{const numv=Number(((strz||'').match(/([\d.,]+)\s*km/i)||[])[1]?.replace(/\D/g,''))||0;return numv>=1000?numv:0};
if(task==='list'){const lnkz=allz('a[href^="/mua-ban/"]').filter(ancr=>/triệu|tỷ/.test(ancr.innerText)&&/(19|20)\d\d/.test(ancr.innerText));if(!lnkz.length)return /Tìm thấy \d+ xe/i.test(document.body.innerText)?'[]':'';
return JSON.stringify(lnkz.map(ancr=>{const lins=ancr.innerText.split('\n').map(valx=>valx.trim()).filter(Boolean),posn=lins.findIndex(valx=>/(19|20)\d\d$/.test(valx)),strz=lins[posn]||'',okay=hits(strz),all_text=lins.join(' | ');
return {site_iden:(ancr.getAttribute('href').match(/-([a-z0-9]+)$/i)||[])[1]||'',site_link:ancr.href,titl:strz,bran:okay?argz.bran:'',mode:okay?argz.mode:'',year:yearFrom(strz),pric:cash(lins.find(valx=>/triệu|tỷ/.test(valx)&&!/trả góp/i.test(valx))||''),kilo:kmsz(all_text),gear:gear(all_text),loca:posn>0?lins[posn-1]:''}}).filter(cand=>cand.site_iden))}
if(task==='full'){const part=prod();if(!part)return '';const lead=String([].concat(part.image||[])[0]||''),dir=(lead.match(/processed_images\/[^/]+\//)||[''])[0];
return JSON.stringify(Object.assign({},argz,{sell_iden:'vucar',sell_name:'Vucar',sell_type:'platform',webs_link:'https://vucar.vn/',imgs_link:dir?[...new Set([lead,...allz('img').map(itrz=>itrz.src)].filter(urlz=>urlz.includes(dir)).map(urlz=>urlz.split('?')[0]))]:[],full_json:JSON.stringify(part).slice(0,6000)}))}
return ''})
