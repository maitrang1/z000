'use strict';
const fakeTabl=(name,titl,view,cols,rows,opts)=>({name,titl,view,cols,...opts,rows:rows.map(vals=>Object.fromEntries(cols.map((colz,inde)=>[colz,vals[inde]])))});
const BRAN_LIST=[['Toyota','Vios'],['Honda','City'],['Mazda','CX-5'],['Kia','Seltos'],['Ford','Ranger'],['Hyundai','Accent']];
const GROU_LIST=[['g1','Demo Car Market North',412],['g2','Demo Dealers South',268],['g3','Demo Trade-in Club',97]];
const TEXT_LIST=['Vios 2020, one owner, 42k km. 445 million.','Still available?','City RS 2022 white, papers ready. Price 520.','Sold, thanks everyone.','Looking for a CX-5 under 700.','Photos attached. Inspection welcome this weekend.'];
const fakeRows=(numb,make)=>Array.from({length:numb},(unus,inde)=>make(inde));
const FAKE_APPS=[
{name:'as-sche',titl:'Scheduler',icon:'calendar-clock',stat:'warn',note:'1 job failed',tabl:[
fakeTabl('jobs','Jobs','tabl',['iden','type','spec','onon','gate','tout'],[['zalo-sync','loop','15m',true,false,'5m'],['cont-scan','loop','30m',true,false,'10m'],['cars-bund','cron','0 * * * *',true,false,'10m'],['clou-sync','cron','0 19 * * *',false,false,'30m'],['post-send','once','1798000000',true,true,'60s']],{keep:true}),
fakeTabl('runs','Run log','tabl',['time','iden','code','dura','outp'],[['12-22 09:15','zalo-sync',0,4200,'12 new messages'],['12-22 09:00','cars-bund',1,900,'DbzBusy: retry on next pass'],['12-22 08:45','cont-scan',0,15800,'40 rows scanned']],{lock:true}),
fakeTabl('exec','Commands','tabl',['iden','note','linu'],[['za-zalo-grou','Archive group chats','/demo/za-zalo-grou'],['cs-cont-scan','Scan messages','/demo/cs-cont-scan']],{keep:true})]},
{name:'za-zalo-grou',titl:'Group chats',icon:'message-circle',stat:'good',note:'Synced 5 min ago',tabl:[
fakeTabl('mess','Messages','chat',['iden','grou','name','tsms','kind','text'],fakeRows(90,inde=>['m'+(inde+1),GROU_LIST[inde%3][0],'Seller '+'ABCDE'[inde%5],'12-'+String(20-Math.floor(inde/15)).padStart(2,'0')+' '+(8+inde%12)+':'+String(inde*7%60).padStart(2,'0'),'text',TEXT_LIST[inde%6]])),
fakeTabl('grou','Groups','tabl',['iden','name','mess'],GROU_LIST)]},
{name:'cb-cars-bund',titl:'Car bundles',icon:'car',stat:'warn',note:'13 need review',tabl:[
fakeTabl('bund','Bundles','card',['iden','bran','mode','capt','phot','conf','warn','tsms'],fakeRows(64,inde=>['b'+(inde+1),...BRAN_LIST[inde%6],BRAN_LIST[inde%6].join(' ')+' '+(2018+inde%6)+', '+(20+inde%50)+'k km',3+inde%9,inde%5?'high':'low',inde%5?'':'Check model','12-'+String(1+inde%20).padStart(2,'0')]))]},
{name:'cs-cont-scan',titl:'Content scan',icon:'scan-search',stat:'good',note:'Last scan today',tabl:[
fakeTabl('pric','Prices','tabl',['iden','grou','mess','valu','rawz','conf'],fakeRows(40,inde=>['p'+(inde+1),'g'+(1+inde%3),'m'+(inde+1),(400+inde*9)*1e6,String(400+inde*9),'0.9'])),
fakeTabl('spam','Spam flags','tabl',['iden','grou','mess','flag'],[])]},
{name:'au-user',titl:'People',icon:'user',stat:'good',note:'3 contacts',tabl:[
fakeTabl('user','People','tabl',['iden','name','lang','born','phon'],[['u1','Demo Person One','vi','1990-01-01','000-000-0001'],['u2','Demo Person Two','en','1985-05-05','000-000-0002'],['u3','Demo Person Three','vi','1998-09-09','000-000-0003']])]},
{name:'ap-prod',titl:'Products',icon:'package',stat:'erro',note:'Database busy, retry soon',tabl:[]}
];
