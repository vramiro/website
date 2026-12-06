# victor.cl

Plain static site: `index.html`, `style.css`, `img/`. No build step.
Preview: open `index.html`, or `docker build -t site . && docker run --rm -p 8080:8080 site`.

## Deploy (Scaleway Serverless Containers)

`Dockerfile` packages the site in non-root nginx on port 8080. `.github/workflows/deploy.yml`
builds and smoke-tests the image on every PR and push; on `master` it also pushes the image to
Scaleway Container Registry and points the container at it, which redeploys it.

### One-time setup (region `fr-par` unless you set `SCW_REGION`)

1. **Container Registry**: create a namespace, e.g. `vramiro`, in the same project.
2. **Serverless Containers**: create a namespace, then a container in it:
   - Image: `nginxinc/nginx-unprivileged:1.27-alpine` as a placeholder (CI replaces it)
   - Port `8080`, smallest resources (e.g. 100 mVCPU / 128 MB), min scale `0`, max scale `1`
   - Copy its **container ID** and its default endpoint (`*.functions.fnc.fr-par.scw.cloud`).
3. **API key** (IAM): an application with `ContainersFullAccess` and
   `ContainerRegistryFullAccess` on that project. Use its secret key below.
4. **GitHub → Settings → Secrets and variables → Actions**
   - Secret: `SCW_SECRET_KEY`
   - Variables: `SCW_CONTAINER_ID`, `SCW_REGISTRY_NAMESPACE`, optionally `SCW_REGION`
5. Merge to `master` or run the workflow manually. Check the default endpoint loads.

### Domain (Scaleway DNS)

1. In the `victor.cl` zone, add `www CNAME <container-endpoint>.`
   For the bare `victor.cl`, add an `ALIAS` record to the same target (untested with Serverless
   Containers; fall back to `www` if the domain check fails).
2. In the container's **Endpoints** tab, add `www.victor.cl` (and `victor.cl`).
   Scaleway issues the Let's Encrypt certificate once DNS resolves.
