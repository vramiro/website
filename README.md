# victor.cl

Plain static site: `index.html`, `style.css`, `img/`. No build step.
Preview: open `index.html`, or `python3 -m http.server`.

## Deploy (Scaleway Object Storage)

Every push to `master` runs `.github/workflows/deploy-scaleway.yml`, which syncs the site to a
bucket and enables bucket website hosting. One-time setup:

1. Create a bucket in Scaleway (e.g. region `fr-par`). Name it after the domain if you'll CNAME it.
2. Create an API key scoped to Object Storage.
3. In GitHub → Settings → Secrets and variables → Actions:
   - Secrets: `SCW_ACCESS_KEY`, `SCW_SECRET_KEY`
   - Variables: `SCW_BUCKET`, optionally `SCW_REGION` (default `fr-par`)
4. Run the workflow (Actions → Deploy → Run workflow) or push to `master`.

Site URL: `https://<bucket>.s3-website.<region>.scw.cloud`.
For a custom domain with HTTPS, put Scaleway Edge Services in front of the bucket.
