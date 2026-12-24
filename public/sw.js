// Service worker da app de avaliación de EF (Grupo 30).
// Para que se poida usar no pavillón aínda que non haxa cobertura:
//  · a app (index.html, iconas, biblioteca de Supabase) gárdase e ábrese sen rede;
//  · as consultas de datos van primeiro á rede e, se non hai, úsase a última copia (só lectura).
//  · gardar (POST, PATCH, DELETE) non pasa por aquí: se non hai rede, a app pon o gardado nunha cola e envíao despois.
const APP = "avaliacion-app-v16";
const DATOS = "avaliacion-datos";
const ARQUIVOS = ["./", "index.html", "manifest.webmanifest", "iconas/icona-192.png", "iconas/icona-512.png"];
const BIBLIOTECA = "https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.49.4/dist/umd/supabase.min.js";

self.addEventListener("install", ev => {
  // A biblioteca de Supabase vén doutro servidor: se nese momento non se pode descargar, gárdase no primeiro uso
  ev.waitUntil(caches.open(APP).then(c => c.addAll(ARQUIVOS).then(() => c.add(BIBLIOTECA).catch(() => { }))).then(() => self.skipWaiting()));
});
self.addEventListener("activate", ev => {
  ev.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== APP && k !== DATOS).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});
// Primeiro a rede (así sempre se ve o último); se falla, a copia gardada
async function redePrimeiro(req, caixa) {
  try {
    const r = await fetch(req);
    if (r.ok) { const c = await caches.open(caixa); c.put(req, r.clone()); }
    return r;
  } catch (e) {
    const copia = await caches.match(req, { ignoreSearch: caixa === APP && req.mode === "navigate" });
    if (copia) return copia;
    throw e;
  }
}
self.addEventListener("fetch", ev => {
  const req = ev.request, url = new URL(req.url);
  if (req.method !== "GET") return;
  if (url.pathname.includes("/auth/v1/")) return;                       // a sesión nunca se garda
  if (url.pathname.includes("/rest/v1/")) { ev.respondWith(redePrimeiro(req, DATOS)); return; }
  if (url.origin === self.location.origin) { ev.respondWith(redePrimeiro(req, APP)); return; }
  if (url.hostname === "cdn.jsdelivr.net") ev.respondWith(caches.match(req).then(r => r || fetch(req).then(resp => {
    if (resp.ok) { const copia = resp.clone(); caches.open(APP).then(c => c.put(req, copia)); }
    return resp;
  })));
});
