---
title: "Integrating Toss's Transfer SDK and Handling AML Compliance Docs"
description: "Adding Toss's money-transfer SDK to our party hub app, submitting the console application, and preparing the required Anti-Money Laundering (AML) verification PDF."
date: 2026-12-07 00:20:00 +0900
categories: [Devlog, Platform]
pin: false
image:
  path: /assets/img/20261207_toss-transfer-sdk-and-aml-checklist/cover.jpg
  alt: Summary cover for Toss Transfer SDK integration and AML compliance workflow
permalink: /posts/toss-transfer-sdk-and-aml-checklist/
alt_url: /ko/posts/toss-transfer-sdk-and-aml-checklist/
tags: [apps-in-toss, toss, mini-app, solo-developer, devlog]
---

After spotting notice `55643` on the Apps in Toss console about the mini-app transfer feature, I decided to pilot Toss's transfer SDK inside **Fadongkwon Party Hub** (`61415`)—the most natural fit in our lineup for group games and coffee bets.

## 1. Starting with the Party Hub

Party and random-picker games are typically opened when friends or coworkers are settling a small bet. Letting the loser jump straight into a Toss transfer right after the result screen makes the mini-app genuinely useful.

- I wired the transfer SDK flow into our shared hub package, upgraded the Apps in Toss web framework to **v3.12.1**, and uploaded a test bundle (`20261206-50`) for device verification.
- Once verified, I moved on to the console's transfer-feature application form.

## 2. The compliance step: AML verification PDF

Unlike standard UI features, enabling money transfers requires submitting a **Counterparty Anti-Money Laundering (AML) Verification Form** alongside business registration details.

- Pulling from our business registration certificate and representative details, I populated the official template, embedded a clean signature image, and exported it as a submission-ready **PDF**.
- After uploading the document in the console, I logged a follow-up item in our operations checklist: verify approval, test a live transfer, submit for full release, and decide whether to expand `"transfer"` to our other two game hubs (*Match Hub* and *Sports Hub*).

## 3. Keeping the rollout modular

Instead of upgrading SDK versions and submitting reviews across dozens of apps at once, piloting on **one high-fit hub first** keeps review overhead low. Because the integration lives inside the shared hub package, expanding to additional hubs later only requires enabling `"transfer"` in the hub config and building with SDK `3.12.1`.

> When adopting financial or utility SDKs on a super-app platform, standardizing the compliance paperwork alongside the code makes future rollouts dramatically faster.
{: .prompt-info }
