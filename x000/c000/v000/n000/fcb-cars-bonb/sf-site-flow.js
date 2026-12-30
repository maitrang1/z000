(({task,argz})=>{
const getz=(slct,root)=>(root||document).querySelector(slct);
const text=(slct,root)=>{const elem=getz(slct,root);return elem?elem.textContent.replace(/\s+/g,' ').trim():''};
const norm=strz=>(strz||'').toLowerCase().replace(/[^\p{L}\p{N}]/gu,'');
const gear=strz=>/bán tự/i.test(strz)?'semi-automatic':/tự động|\bAT\b|CVT|DCT|AMT/i.test(strz)?'automatic':/tay|sàn|\bMT\b/i.test(strz)?'manual':'';
const fuel=strz=>/hybrid|\b[PM]?HEV\b/i.test(strz)?'hybrid':/(thuần|xe|động cơ|máy|chạy) điện|(^|\n)\s*điện\s*($|\n)|\bB?EV\b/i.test(strz)?'electric':/xăng/i.test(strz)?'gasoline':/dầu/i.test(strz)?'diesel':'';
const tels=strz=>((strz||'').match(/(?:\+84|\b0)(?:[ .\-]?\d){9}(?!\d)/g)||[]).map(valx=>valx.replace(/[ .\-]/g,''));
const cash=strz=>{const bill=strz.match(/(\d+)\s*Tỷ/i),mtch=strz.match(/(\d+)\s*Triệu/i);return (bill?Number(bill[1])*1000:0)+(mtch?Number(mtch[1]):0)};
const fold=strz=>(strz||'').normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/đ/gi,'d').toLowerCase();
const holz=(strz,part)=>{const runs=fold(part).match(/[a-z]+|\d+/g);if(!runs)return false;const lead=/^\d/.test(runs[0])?'\\d':'[a-z]',tail=/\d$/.test(runs[runs.length-1])?'\\d':'[a-z]';return new RegExp('(?<!'+lead+')'+runs.join('[^a-z0-9]*')+'(?!'+tail+')').test(fold(strz))};
const mods=()=>[argz.mode,...(argz.mods||[])].filter(Boolean),brns=()=>[argz.bran,...(argz.brns||[])].filter(Boolean);
if(task==='modl'){const need=norm(argz.mode);const ancr=[...document.querySelectorAll('a[href]')].find(ancr=>{const root=ancr.href.split(argz.head)[1];return !!root&&!/[\/?#]/.test(root)&&(norm(root)===need||norm(root.replace(/[_\-]?\d\.?\d$/,''))===need)});return ancr?ancr.href:''}
if(task==='list'){if(!getz('.breadcrum'))return '';
return JSON.stringify([...document.querySelectorAll('li.car-item')].map(cell=>{const ancr=getz('a[href]',cell),hdln=text('h3',cell),year=Number((hdln.match(/(\d{4})\s*$/)||[])[1])||0,name=hdln.replace(/\s*-\s*\d{4}\s*$/,''),hits=brns().some(bran=>mods().some(modz=>holz(name,bran+' '+modz)));
const prce=getz('[itemprop=price]',cell);return {site_iden:((ancr&&ancr.href.match(/-(\d+)$/))||[])[1]||'',site_link:ancr?ancr.href:'',titl:hdln,bran:hits?argz.bran:'',mode:hits?argz.mode:'',year,pric:prce?Math.round(Number(prce.getAttribute('content'))/1e6):0,gear:gear(text('.cb6_02',cell)),fuel:fuel(text('.cb6_02',cell)),loca:text('.cb4',cell)}}).filter(cand=>cand.site_iden))}
if(task==='full'){if(!getz('#sgg'))return '';const spec={};for(const root of document.querySelectorAll('#sgg .row,#sgg .row_last')){const keyz=text('.label',root).replace(/:$/,'');if(keyz)spec[keyz]=text('.inp',root)}
const dobj=text('.notes').match(/(\d{2})\/(\d{2})\/(\d{4})/),body=(getz('.des_txt')||{}).innerText||'',boxz=getz('.contact-box'),name=getz('.cname',boxz||document),addr=boxz?((boxz.innerText.match(/Địa chỉ:\s*([^\n]+)/)||[])[1]||'').trim():'',web=name&&name.href?name.href:'',head=text('.title h1'),need=norm(argz.bran+argz.mode),base=head.replace(/^Xe\s+/i,'').replace(/\s*\d{4}\s*-.*$/,'');
let cutz=0,seen='';while(cutz<base.length&&seen.length<need.length){seen+=norm(base[cutz]);cutz++}
const crmb=[...document.querySelectorAll('.breadcrum span[itemprop=name]')].map(valx=>valx.textContent.trim()),posn=crmb.indexOf('Ô tô');
return JSON.stringify(Object.assign({},argz,{bran:argz.bran||(posn<0?'':crmb[posn+1]||''),mode:argz.mode||(posn<0?'':crmb[posn+2]||''),titl:head.replace(/^Xe\s+/i,''),vari:need&&seen===need?base.slice(cutz).trim():'',desc_text:body.trim(),year:Number(spec['Năm sản xuất'])||argz.year,kilo:Number((spec['Số Km đã đi']||'').replace(/\D/g,''))||0,pric:cash(head)||argz.pric,gear:gear(spec['Hộp số']||''),fuel:fuel(spec['Động cơ']||''),colr:spec['Màu ngoại thất']||'',seat:spec['Số chỗ ngồi']||'',cond:spec['Tình trạng']||'',post_tsms:dobj?Date.UTC(+dobj[3],+dobj[2]-1,+dobj[1])-7*36e5:0,
sell_iden:web||(name?name.textContent.trim():''),sell_name:name?name.textContent.trim():'',sell_phon:tels(body)[0]||'',sell_mail:(body.match(/[\w.+-]+@[\w-]+\.[\w.]{2,}/)||[''])[0],sell_addr:addr,webs_link:web,imgs_link:[...new Set([...document.querySelectorAll('#medium_img a.highslide')].map(valx=>valx.href))],full_json:JSON.stringify({head,note:text('.notes'),spec})}))}
if(task==='show'){const elem=getz('.contact-box .cphone [onclick]');if(!elem)return '';elem.scrollIntoView({block:'center'});const root=elem.getClientRects()[0];return root?Math.round(root.x+root.width/2)+' '+Math.round(root.y+root.height/2):''}
if(task==='phon'){const boxz=getz('.contact-box .cphone');return boxz?tels(boxz.innerText)[0]||'':''}
return ''})
