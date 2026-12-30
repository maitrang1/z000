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
if(task==='list'){if(!getz('.structItem'))return '';
return JSON.stringify(allz('.structItem--thread:not(.structItem--sticky)').map(root=>{const ancr=allz('.structItem-title a[href*="/threads/"]',root).pop();if(!ancr)return null;const head=text('.structItem-title',root),strz=ancr.textContent.trim(),time=getz('.structItem-startDate time',root);const okay=hits(strz)&&!/\[mua xe\]|\[đã xong\]|cần mua|đã bán/i.test(head);
return {site_iden:(ancr.getAttribute('href').match(/\.(\d+)\/?/)||[])[1]||'',site_link:ancr.href,titl:strz,bran:okay?argz.bran:'',mode:okay?argz.mode:'',year:yearFrom(strz),pric:cash(text('.structItem-customField',root))||cash(strz),post_tsms:time?Number(time.getAttribute('data-time'))*1000:0,sell_name:root.getAttribute('data-author')||''}}).filter(cand=>cand&&cand.site_iden&&(argz.mode||((cand.year||cand.pric)&&!/\[mua xe\]|\[đã xong\]|cần mua|đã bán|^tìm |xe máy/i.test(cand.titl)))))}
if(task==='full'){const post=getz('.message--post');if(!post)return '';const body=getz('.bbWrapper',post),desc=body?body.innerText.trim():'';if(desc.length<200&&/đã bán/i.test(desc))return '';
const parz={};for(const dobj of allz('dl.pairs')){const keyz=text('dt',dobj).replace(/:$/,''),valv=text('dd',dobj);if(keyz&&valv&&!(keyz in parz))parz[keyz]=valv}
const name=post.getAttribute('data-author')||argz.sell_name,user=getz('.message-name a, a.username',post),telz=tels(parz['Số điện thoại']||'')[0]||tels(desc)[0]||'';const plac=[parz['Quận / Huyện'],parz['Tỉnh / Thành']].filter(Boolean).join(', ');
return JSON.stringify(Object.assign({},argz,{bran:argz.bran||parz['Hãng xe']||'',mode:argz.mode||parz['Dòng xe']||'',titl:argz.titl,desc_text:desc,year:Number(parz['Năm sản xuất'])||argz.year||yearFrom(desc),kilo:Number(String(parz['Số KM đã đi']||'').replace(/\D/g,''))||Number(((desc.match(/(?:odo|đã đi)\D{0,6}([\d.,]+)\s*km/i)||[])[1]||'').replace(/\D/g,''))||0,pric:cash(parz['Giá']||'')||argz.pric||cash(desc),gear:gear(parz['Hộp số']||argz.titl+' '+desc),fuel:fuel(parz['Nhiên liệu']||''),loca:plac||parz['Địa chỉ']||'',
sell_iden:user?user.getAttribute('href'):name,sell_name:name,prof_link:user?user.href:'',sell_phon:telz,sell_mail:mail(desc),sell_addr:parz['Địa chỉ']||'',
imgs_link:[...new Set(allz('.message--post .bbWrapper img:not(.smilie), .message--post .attachmentList a.file-preview, .message--post .attachmentList a.js-lbImage').slice(0,60).filter(elem=>post.contains(elem)).map(elem=>elem.getAttribute('data-url')||elem.getAttribute('href')||elem.src).filter(urlz=>urlz&&!urlz.startsWith('data:')).map(urlz=>new URL(urlz,location.href).href))],full_json:JSON.stringify({parz})}))}
return ''})
