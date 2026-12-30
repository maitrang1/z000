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
const data=()=>{const numv=getz('#__NEXT_DATA__');return numv?JSON.parse(numv.textContent).props.pageProps:null};
if(task==='modl'){const need=norm(argz.mode);const ancr=[...document.querySelectorAll('a[href]')].find(ancr=>{const root=ancr.href.split(argz.head)[1];return !!root&&!/[\/?#]/.test(root)&&(norm(root)===need||norm(root.replace(/[_\-]?\d\.?\d$/,''))===need)});return ancr?ancr.href:''}
if(task==='list'){const dobj=data();const list=dobj&&dobj.classified&&dobj.classified.items;if(!Array.isArray(list))return '';
return JSON.stringify(list.map(itrz=>{const okay=hits(itrz.title);return {site_iden:String(itrz.id),site_link:'https://muaban.net'+itrz.url,titl:itrz.title,bran:okay?argz.bran:'',mode:okay?argz.mode:'',year:yearFrom(itrz.title),pric:Math.round((itrz.price||0)/1e6),loca:itrz.location||'',post_tsms:Date.parse(itrz.publish_at)||0}}))}
if(task==='full'){const dobj=data();const cand=dobj&&(dobj.classified||dobj);if(!cand||!cand.title)return '';const parz={};for(const part of cand.parameters||[])parz[part.label]=part.value;
const boxz=document.createElement('div');boxz.innerHTML=(cand.body||'').replace(/<br\s*\/?>/gi,'\n');const desc=boxz.textContent.trim();
return JSON.stringify(Object.assign({},argz,{bran:argz.bran||parz['Hãng xe']||'',mode:argz.mode||parz['Dòng xe']||'',titl:cand.title,desc_text:desc,vari:'',year:Number(parz['Năm sản xuất'])||argz.year,kilo:Number(String(parz['Số km đã đi']||'').replace(/\D/g,''))||0,pric:Math.round((cand.price||0)/1e6)||argz.pric,gear:gear(parz['Hộp số']||''),fuel:fuel(parz['Nhiên liệu']||''),seat:String(parz['Số chỗ']||''),cond:parz['Tình trạng']||'',post_tsms:Date.parse(cand.publish_at)||argz.post_tsms,loca:cand.location||cand.address||'',
sell_iden:String(cand.user_id||''),sell_name:cand.contact_name||'',sell_type:cand.is_company?'company':'',sell_addr:cand.address||'',sell_phon:tels(desc)[0]||'',sell_mail:mail(desc),imgs_link:(cand.images||[]).map(itrz=>itrz.url),full_json:JSON.stringify({parz,id:cand.id,phone_display:cand.phone_display})}))}
if(task==='show')return spot(getz('.show-phone'));
if(task==='phon'){const bill=getz('.phone-contact');return bill?tels(bill.innerText)[0]||'':''}
return ''})
