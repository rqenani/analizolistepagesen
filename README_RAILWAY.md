# Deploy në Railway (Dockerfile)

Railway nuk gjeti plan me Nixpacks sepse root-i s’kishte files tipike (requirements.txt, package.json).
Kjo paketë ka **Dockerfile në root**, prandaj zgjidhja është "Deploy from Dockerfile".

## Hapat
1) Krijo një projekt të ri në Railway → New → **Empty Project**.
2) Shto një **Service** → **Deploy from GitHub** (repo private ose publike) **ose** zgjidh **Dockerfile** nëse Railway e ofron.
   - Nëse je me GitHub: ngarko këtë projekt si repo (private), sigurohu që `Dockerfile` është në **root**.
3) Te "Variables", vendos:
   - `API_KEY` = (sekreti yt)
   - `ALLOWED_ORIGINS` = `https://pamerak.al,https://qenaniaccounting.com` (ose origjinet e tua)
4) Deploy. Railway do të lexojë `Dockerfile` dhe do të startojë shërbimin me:
   - `uvicorn main:app --host 0.0.0.0 --port $PORT`
5) Testo endpointet: `GET /api/health` me header `x-api-key: <API_KEY>`.

> Shënim: Nëse do të përdorësh Nixpacks, do duhej një `requirements.txt` në **root** dhe një `start` command.
> Me Dockerfile nuk ke nevojë për Nixpacks fare.