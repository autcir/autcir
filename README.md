<div align="center">

# Ciro Autuori

<!-- markdownlint-disable-next-line MD001 -->
### I work with AI every day and show the real work, mistakes included

[![Typing SVG](https://readme-typing-svg.herokuapp.com?font=JetBrains+Mono&size=16&pause=1200&color=F3F4F6&center=true&vCenter=true&width=600&lines=I+work+with+AI+every+day;Rust+%C2%B7+Next.js+%C2%B7+self-hosted;Videos+on+YouTube+%40autcir;Free+gift+on+Patreon)](https://git.io/typing-svg)

🎥 Videos on [YouTube @autcir](https://www.youtube.com/@autcir) · 📱 [TikTok @autcir_](https://www.tiktok.com/@autcir_)<br>
💻 Sites and automations: [studiocentos.com](https://studiocentos.com) · 🎁 [Free gift on Patreon](https://www.patreon.com/AutCir)

[![Website](https://img.shields.io/badge/studiocentos.com-0f172a?style=for-the-badge&logo=googlechrome&logoColor=38bdf8)](https://studiocentos.com)
[![er0s](https://img.shields.io/badge/er0s-engine-0f172a?style=for-the-badge&logo=rust&logoColor=f74c00)](https://studiocentos.com/er0s)
[![YouTube](https://img.shields.io/badge/YouTube-@autcir-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@autcir)
[![TikTok](https://img.shields.io/badge/TikTok-@autcir__-000000?style=for-the-badge&logo=tiktok&logoColor=white)](https://www.tiktok.com/@autcir_)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Ciro_Autuori-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/ciroautuori)
[![Instagram](https://img.shields.io/badge/@autcir-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://instagram.com/autcir)

</div>

---

## 🧰 What I Work On

| Brand | Domain | Role & Platform |
| --- | --- | --- |
| 🛰️ **Kepler** | [kepler.studiocentos.com](https://kepler.studiocentos.com) | Open source (beta): a workspace for engineering with coding agents. Orders, isolated git worktrees, a second model that reviews |
| ⚡ **OpenVidia** | [openvidia.studiocentos.com](https://openvidia.studiocentos.com) | Open source: a small local proxy that pools your AI provider keys behind one endpoint |
| ⚙️ **EROS** | [studiocentos.com/er0s](https://studiocentos.com/er0s) | One business operating system with Financial, Legal and APS editions. Shared Rust core, vertical packages, isolated customer workspaces and human approval controls |
| 🏢 **StudioCentOS** | [studiocentos.com](https://studiocentos.com) | The commercial brand and EROS portfolio of Ciro Autuori, a self-employed software developer (autónomo) based in Spain |
| 🛒 **markettina** | [markettina.com](https://markettina.com) | Product rankings: browse the catalog and compare store offers |
| 🏙️ **salernos** | [salernos.it](https://salernos.it) | Independent guide to Salerno: what to see, eat and do, Luci d'Artista, getting around; free for local businesses to join |
| 📰 **AITG24** | [aitg24.it](https://aitg24.it/en) | News on artificial intelligence: every article states its source |
| 📖 **BookLab** | [booklab.studiocentos.com](https://booklab.studiocentos.com) | An assistant for writing a book, from the first idea to the laid-out manuscript |
| 📡 **Osservatorio** | [signal.studiocentos.com](https://signal.studiocentos.com/en) | Real radio telescope recordings, reopened to look for signals |
| 🎬 **AutCir** | [youtube.com/@autcir](https://www.youtube.com/@autcir) · [autcir.studiocentos.com](https://autcir.studiocentos.com) | YouTube channel (Italian, audio in 5 languages): I really test AI tools and automation on real work, mistakes included |

**Customer cases** — see [studiocentos.com](https://studiocentos.com/#prodotti).

---

## 🛰️ Building Now — Kepler

You describe a change, an orchestrator writes the orders, coding CLIs carry them out in their own git
worktrees, a second model reviews, and the result lands on a branch. Nothing is merged for you.

- **Rust control plane** (Axum, SQLx, PostgreSQL) with a React workspace, moving to Rust only.
- Projects with their own agent teams, a board, automations and a Brain of linked notes.
- Runs on your computer, on Linux: the agents use the coding tools you already have.
- [Site](https://kepler.studiocentos.com) · [Latest release](https://github.com/autcir/kepler/releases/latest) · [How it works](https://github.com/autcir/kepler#how-it-works) · Apache-2.0

---

## 🔧 EROS Architecture

One Rust codebase runs EROS across customer workspaces, with data isolated per organization:

- **Engine** (`er0s-*` crates, Rust) — the agent runtime: providers, the native Brain (memory + lessons), permissions and guardrails. No vendored forks, fully ours.
- **Laya** — local System1 decision engine: decides among closed options on the small on-server model, never authoritative over what it decides (replaces external judgment).
- **er0s-api** (Rust) — the only server: logic and data live here; the Next.js web layer is pure presentation (brand sites, back office, console).
- **Multi-tenant by design** — every client is an isolated organization; clients with their own node run it on their server with their own credentials. **Fail-closed** everywhere; the merge on `main` never deploys by itself.
- **Deterministic kernel first** — calculations run without model calls (zero token cost); models are connected only where the project requires them.

---

## 🐍 Contribution Activity

<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/autcir/autcir/output/github-contribution-grid-snake-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/autcir/autcir/output/github-contribution-grid-snake.svg">
    <img alt="GitHub Contribution Snake" src="https://raw.githubusercontent.com/autcir/autcir/output/github-contribution-grid-snake-dark.svg" width="100%">
  </picture>
</div>

[View contribution snakes by year](https://github.com/autcir/autcir/tree/output/history)

---

## ⚡ Tech Stack & Infrastructure

![Rust](https://img.shields.io/badge/Rust-CE422B?style=for-the-badge&logo=rust&logoColor=white)
![Next.js](https://img.shields.io/badge/Next.js_15-000000?style=for-the-badge&logo=nextdotjs&logoColor=white)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white)
![Python](https://img.shields.io/badge/Python_3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![Qdrant](https://img.shields.io/badge/Qdrant-DC2626?style=for-the-badge&logo=qdrant&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)
![TailwindCSS](https://img.shields.io/badge/TailwindCSS-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white)

---

## 🚀 Key Open-Source Repositories

- 🛰️ [**Kepler**](https://github.com/autcir/kepler) — A workspace for engineering with coding agents: Rust control plane, React workspace, PostgreSQL
- ⚡ [**Openvidia**](https://github.com/autcir/openvidia) — Multi-key proxy for NVIDIA NIM in Rust: key rotation, smart routing, live traffic metrics and a browser dashboard. Works with OpenCode, Codex CLI, Claude Code and Antigravity
- 💻 [**ArchLegion**](https://github.com/autcir/archlegion) — Automated Arch Linux DevOps workstation setup for Lenovo Legion (GPU switching, hardening, NVIDIA Optimus)
- 🦐 [**Awesome Salerno**](https://github.com/autcir/awesome-salerno) — Curated list of resources for Salerno, the Amalfi Coast and the Cilento

---

<div align="center">
  <sub>© 2026 Ciro Autuori · AutCir / StudioCentOS</sub>
</div>
