const menuToggle=document.querySelector('#menuToggle');
const mainNav=document.querySelector('#mainNav');
menuToggle?.addEventListener('click',()=>mainNav.classList.toggle('open'));
mainNav?.querySelectorAll('a').forEach(a=>a.addEventListener('click',()=>mainNav.classList.remove('open')));
const trackingForm=document.querySelector('#trackingForm');
trackingForm?.addEventListener('submit',e=>{e.preventDefault();document.querySelector('#trackingMessage').textContent='Le suivi en ligne sera activé après la configuration sécurisée de la base de données. Pour le moment, contacte ElectroCorner avec ton code.';});
const quoteForm=document.querySelector('#quoteForm');
quoteForm?.addEventListener('submit',e=>{e.preventDefault();document.querySelector('#quoteMessage').textContent='Le formulaire visuel est prêt. Il reste à le relier à la base de données et à la réception des demandes avant publication.';});
