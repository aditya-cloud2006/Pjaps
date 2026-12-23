var COVER=window.PROBSCI_COVER_URL||"";
(function(){
const $=s=>document.querySelector(s),$$=s=>[...document.querySelectorAll(s)],still=matchMedia('(prefers-reduced-motion: reduce)').matches;
if(COVER){$$('img[data-cover]').forEach(i=>{if(!i.getAttribute('src'))i.src=COVER;});}
const head=$('header'),nav=$('header nav'),menu=$('#menu');let prev=0;
if(menu&&nav){
  menu.onclick=()=>menu.setAttribute('aria-expanded',nav.classList.toggle('open'));
  nav.onclick=()=>{nav.classList.remove('open');menu.setAttribute('aria-expanded',false);};
}
const steps=$('.steps'),lineBar=$('.line i'),st=$$('.step');
function scroll(){
  const y=scrollY;
  if(head){
    head.classList.toggle('solid',y>20);
    head.classList.toggle('hide',y>prev&&y>300&&!(nav&&nav.classList.contains('open')));
  }
  prev=y;
  if(steps&&lineBar){
    const r=steps.getBoundingClientRect(),p=still?1:Math.min(1,Math.max(0,(innerHeight*.85-r.top)/(innerHeight*.5)));
    lineBar.style.setProperty('--p',p);
    st.forEach((s,i)=>s.classList.toggle('lit',p>i*.28||still));
  }
}
addEventListener('scroll',scroll,{passive:true});scroll();
if('IntersectionObserver' in window){
  const io=new IntersectionObserver(l=>l.forEach(e=>{if(e.isIntersecting){e.target.classList.add('in');io.unobserve(e.target);}}),{threshold:.08});
  $$('.rv').forEach(e=>io.observe(e));
}else{
  $$('.rv').forEach(e=>e.classList.add('in'));
}
// articles accordion & topic filter
const arts=$$('.art'),chips=$$('.tools .chip');
const open=(a,on)=>{a.classList.toggle('open',on);if(a.firstElementChild)a.firstElementChild.setAttribute('aria-expanded',on);};
arts.forEach(a=>{if(a.firstElementChild)a.firstElementChild.onclick=()=>{const on=!a.classList.contains('open');arts.forEach(x=>open(x,false));open(a,on);};});
function filter(topic,q,label){
  let n=0;
  arts.forEach(a=>{
    const topics=(a.dataset.topic||'').split(' ');
    const ok=(topic==='all'||topics.includes(topic))&&(!q||((a.dataset.search||'')+' '+a.textContent).toLowerCase().includes(q));
    a.hidden=!ok;if(ok)n++;a.classList.add('in');
  });
  chips.forEach(c=>c.setAttribute('aria-pressed',!q&&c.dataset.topic===topic));
  const note=$('#note');
  if(note)note.textContent=(topic==='all'&&!q)?'All '+arts.length+' articles in this issue.':'Showing '+n+' of '+arts.length+' articles'+(q?' tagged “'+label+'”':'')+'.';
  const none=$('#none');
  if(none)none.style.display=n?'none':'block';
}
const run=f=>document.startViewTransition&&!still?document.startViewTransition(f):f();
arts.forEach((a,i)=>a.style.viewTransitionName='a'+i);
chips.forEach(c=>c.onclick=()=>run(()=>filter(c.dataset.topic,'')));
$$('.tags .chip').forEach(t=>t.onclick=()=>{filter('all',(t.dataset.q||t.textContent).toLowerCase(),t.textContent);const el=$('#articles');if(el)el.scrollIntoView();});
const resetBtn=$('#reset');
if(resetBtn)resetBtn.onclick=()=>filter('all','');
// search dialog
const dlg=$('dialog'),inp=$('#q'),res=$('#results');
function search(){
  if(!res||!inp)return;
  const q=inp.value.trim().toLowerCase();res.textContent='';
  if(arts.length){
    arts.filter(a=>!q||((a.dataset.search||'')+' '+a.textContent).toLowerCase().includes(q)).forEach(a=>{
      const b=document.createElement('button'),s=document.createElement('small');b.type='button';
      b.textContent=a.querySelector('.t')?a.querySelector('.t').textContent:a.textContent;
      s.textContent=a.querySelector('.au')?a.querySelector('.au').textContent:'';b.append(s);
      b.onclick=()=>{dlg.close();filter('all','');arts.forEach(x=>open(x,x===a));setTimeout(()=>a.scrollIntoView({block:'center'}),60);};
      res.append(b);
    });
  }else if(q){
    const p=document.createElement('p');p.textContent='Press Enter to search the full journal archive for “'+inp.value.trim()+'”.';res.append(p);
  }else{
    const p=document.createElement('p');p.textContent='Type a keyword, title, or author and press Enter.';res.append(p);
  }
  if(arts.length&&!res.children.length){const p=document.createElement('p');p.textContent='No article matches that. Try an author name or an ingredient.';res.append(p);}
}
const show=()=>{if(!dlg)return;inp.value='';search();dlg.showModal();inp.focus();};
const searchBtn=$('#search');
if(searchBtn)searchBtn.onclick=show;
if(inp)inp.oninput=search;
if(dlg)dlg.onclick=e=>{if(e.target===dlg)dlg.close();};
if(inp)inp.onkeydown=e=>{
  if(e.key==='Enter'){
    const b=res?res.querySelector('button'):null;
    if(b){b.click();}
    else if(inp.value.trim()&&window.PROBSCI_SEARCH_URL){
      location.href=window.PROBSCI_SEARCH_URL+'?query='+encodeURIComponent(inp.value.trim());
    }
  }
};
addEventListener('keydown',e=>{if((e.ctrlKey||e.metaKey)&&e.key==='k'&&dlg){e.preventDefault();dlg.open?dlg.close():show();}});
// citation toast
let tm;function toast(m){const t=$('#toast');if(!t)return;t.textContent=m;t.classList.add('show');clearTimeout(tm);tm=setTimeout(()=>t.classList.remove('show'),2600);}
$$('[data-cite]').forEach(b=>b.onclick=()=>{const x=b.dataset.cite;(navigator.clipboard?navigator.clipboard.writeText(x):Promise.reject()).then(()=>toast('Citation copied'),()=>toast(x));});
// issue deck
const cards=$$('.deck a'),deck=$('.deck');let cur=0,sx=null,drag=false;
if(deck&&cards.length){
  function lay(){const gap=innerWidth<620?70:170;cards.forEach((c,i)=>{const d=i-cur,a=Math.abs(d);
    c.style.transform='translateX('+(d*gap)+'px) translateZ('+(-a*160)+'px) rotateY('+(-Math.sign(d)*Math.min(a,1)*38)+'deg)';c.style.zIndex=10-a;c.style.opacity=a>3?0:1;c.tabIndex=d?-1:0;});}
  const go=n=>{cur=Math.max(0,Math.min(cards.length-1,n));lay();};
  const prevBtn=$('#prev'),nextBtn=$('#next');
  if(prevBtn)prevBtn.onclick=()=>go(cur-1);
  if(nextBtn)nextBtn.onclick=()=>go(cur+1);
  deck.onpointerdown=e=>{sx=e.clientX;drag=false;};
  addEventListener('pointerup',e=>{if(sx===null)return;const d=e.clientX-sx;sx=null;if(Math.abs(d)>40){drag=true;go(cur-Math.sign(d)*Math.max(1,Math.round(Math.abs(d)/170)));}});
  cards.forEach((c,i)=>c.onclick=e=>{if(drag||i!==cur){e.preventDefault();if(!drag)go(i);drag=false;}});
  addEventListener('resize',lay);lay();
}
// cover tilt
const cov=$('.cov');
if(cov){
  cov.onpointermove=e=>{const r=cov.getBoundingClientRect();cov.style.setProperty('--ry',((e.clientX-r.left)/r.width-.5)*30+'deg');cov.style.setProperty('--rx',(.5-(e.clientY-r.top)/r.height)*22+'deg');};
  cov.onpointerleave=()=>{cov.style.removeProperty('--ry');cov.style.removeProperty('--rx');};
}
})();
