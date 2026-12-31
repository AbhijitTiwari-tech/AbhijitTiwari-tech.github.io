# Abhijit Tiwari

Site reliability and DevOps engineer, New Delhi.

**Website:** https://abhijittiwari-tech.github.io
**Resume:** [PDF](site/Abhijit_Tiwari_Resume.pdf)
**LinkedIn:** https://www.linkedin.com/in/abhijittiwari11/

## Certifications

- [KCSA: Kubernetes and Cloud Native Security Associate](https://www.credly.com/badges/4cf7a1b4-f4ac-4987-be51-664b53b957d0/public_url)
- [KCNA: Kubernetes and Cloud Native Associate](https://www.credly.com/badges/f0911abe-8f68-4e0d-9157-91bc2f7b2c2d)
- ITIL Foundation, Skillsoft, October 2024

## How this site is deployed

A push to `main` runs [`scripts/check.sh`](scripts/check.sh), then deploys `site/` to GitHub Pages. The checks fail the release if a local link is broken or a phone number appears on the page or in the resume.

To run the checks locally, install `pdftotext` and run `bash scripts/check.sh`.
