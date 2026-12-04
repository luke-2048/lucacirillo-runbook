# lucacirillo-runbook

Personal site and CV of Luca Cirillo, systems engineer.
Live at **https://lucacirillo-runbook.vercel.app**

The site is a small infrastructure project in itself: a static page, hosted on Vercel, with the Vercel project described in Terraform and deployed automatically from GitHub.

## How it works

```
git push (main)  ──▸  GitHub  ──▸  Vercel  ──▸  lucacirillo-runbook.vercel.app
                                     ▲
terraform apply  ────────────────────┘  (creates and configures the project)
```

- **GitHub** holds both the site and the infrastructure code.
- **Terraform** creates the Vercel project and links it to this repository.
- **Vercel** publishes `site/` on every push to `main`, and a preview for every other branch.

## Structure

```
site/
  index.html              the whole page: text, SVG illustrations, CSS animations
  cv/CV_Luca_Cirillo_EN.pdf   full CV, linked from the download buttons
  assets/                 favicon and social preview image
  vercel.json             security headers and caching rules
terraform/
  versions.tf             Terraform and Vercel provider versions
  variables.tf            project name and repository
  main.tf                 the Vercel project, connected to GitHub
  outputs.tf              project ID and public address
```

No framework and no build step: the browser gets exactly what is in `site/`.

## Deploy from scratch

Requirements: Terraform 1.5 or later, a Vercel account with the GitHub integration installed, and a Vercel API token.

```bash
export VERCEL_API_TOKEN="..."   # never commit it
cd terraform
terraform init
terraform plan
terraform apply
```

After that, every `git push` to `main` updates the site.

## Updating the CV

Replace `site/cv/CV_Luca_Cirillo_EN.pdf` with the new version, keeping the same file name, then commit and push.

## Notes

- Terraform state is kept locally and excluded from the repository (`.gitignore`), because it can contain sensitive values.
- Animations respect the system "reduce motion" setting.

Deployed with Terraform on Vercel.
