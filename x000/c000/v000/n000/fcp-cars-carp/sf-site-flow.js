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
const agoz=strz=>{const mtch=(strz||'').match(/(\d+|một|vài)\s*(giây|phút|giờ|ngày|tuần|tháng|năm)\s*trước/i);if(!mtch)return 0;const numv=Number(mtch[1])||1,urlz={'giây':1e3,'phút':6e4,'giờ':36e5,'ngày':864e5,'tuần':6048e5,'tháng':2592e6,'năm':31536e6}[mtch[2].toLowerCase()];return Date.now()-numv*urlz};
const cardFrom=ancr=>{let cand=ancr;while(cand.parentElement&&cand.parentElement.querySelectorAll('h3').length<2)cand=cand.parentElement;return cand};
if(task==='list'){const lnkz=allz('a[title][href^="/xe/"]');if(!lnkz.length)return /xe đang bán/i.test(document.body.innerText)?'[]':'';
return JSON.stringify(lnkz.map(ancr=>{const strz=ancr.getAttribute('title'),card=cardFrom(ancr).innerText,okay=hits(strz);return {post_tsms:agoz(card),site_iden:(ancr.getAttribute('href').match(/-([a-z0-9]+)$/i)||[])[1]||'',site_link:ancr.href,titl:strz,bran:okay?argz.bran:'',mode:okay?argz.mode:'',year:yearFrom(strz),pric:cash((card.match(/[\d.]{9,}\s*đ/)||[''])[0]),kilo:Number(((card.match(/([\d.,]+)\s*km/i)||[])[1]||'').replace(/\D/g,''))||0,gear:gear(card),fuel:fuel(card)}}).filter(cand=>cand.site_iden))}
if(task==='full'){const hdln=text('h1');if(!hdln)return '';const body=document.body.innerText,main=body.split(/\nTin khác của/)[0],lins=main.split('\n').map(valx=>valx.trim()).filter(Boolean);
const aftr=keyz=>{const itrz=lins.indexOf(keyz);return itrz<0?'':lins[itrz+1]||''};const posn=lins.indexOf('Xem cửa hàng');const desc=((main.split('Mô tả chi tiết')[1]||'').split('Thông số kỹ thuật')[0]||'').trim();
const prce=lins.findIndex(valx=>/đ\s*\(Trả góp|[\d.]{9,}\s*đ/.test(valx));const telz=allz('a[href^="tel:"]').map(ancr=>ancr.getAttribute('href').slice(4)).find(numv=>!/^(1900|1800|0(877999888))/.test(numv))||'';
const shop=allz('a[href^="/cua-hang"]').find(ancr=>posn>1&&norm(ancr.textContent).includes(norm(lins[posn-2])))||getz('a[href^="/cua-hang"]');
return JSON.stringify(Object.assign({},argz,{titl:hdln,desc_text:desc,year:yearFrom(hdln)||argz.year,gear:gear(aftr('Hộp số'))||argz.gear,fuel:fuel(aftr('Nhiên liệu'))||argz.fuel,seat:aftr('Số chỗ'),kilo:argz.kilo||Number(((desc.match(/(?:odo|đã đi)\D{0,6}([\d.,]+)\s*km/i)||[])[1]||'').replace(/\D/g,''))||0,colr:((desc.match(/màu(?: xe)?\s*:\s*([^\n\-]+)/i)||[])[1]||'').trim(),post_tsms:argz.post_tsms||agoz((main.match(/Đăng ([^\n]+trước)/)||[])[1]),sell_addr:prce<0?'':lins[prce+1]||'',loca:prce<0?'':(lins[prce+1]||'').split(',').pop().trim(),
sell_name:posn>1?lins[posn-2]:'',sell_iden:shop?shop.getAttribute('href'):'',prof_link:shop?shop.href:'',sell_type:shop?'dealer':'',sell_phon:telz,sell_mail:mail(desc),live_coun:Number(aftr('Đang bán'))||0,sold_coun:Number(aftr('Đã bán'))||0,insp_flag:/đạt kiểm định/i.test(main),
imgs_link:[...new Set(allz('img').filter(itrz=>!itrz.closest('a[href^="/xe/"]')&&/\/carpla-ecom\/(?!carplaprod)/.test(itrz.src)).map(itrz=>itrz.src.split('?')[0]))],full_json:JSON.stringify({main:main.slice(0,6000)})}))}
return ''})
