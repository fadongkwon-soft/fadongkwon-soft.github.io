---
title: "My Very First In-App Purchase Sale: ₩1,900 on New Year's Day 2027"
description: "Just one day after rolling out a shared Remove-Ads IAP module, my Nursing Assistant Exam Prep app received its very first paid order on January 1, 2027. A small milestone for the spreadsheet, but a huge turning point for a solo developer."
date: 2027-01-02 23:59:00 +0900
categories: [Devlog, Milestone]
permalink: /posts/first-iap-sale/
alt_url: /ko/posts/first-iap-sale/
pin: false
image:
  path: /assets/img/20270102_first-iap-sale/cover.jpg
  alt: Warm sunlit pastel editorial 16:9 illustration of a smartphone on a minimalist wooden desk glowing with a shield-checkmark icon and soft golden celebratory sparks beside coffee and a small succulent
tags: [in-app-purchase, iap, first-sale, remove-ads, indie-dev, milestone]
---

When I wrote about [rolling out a shared Remove-Ads IAP module](/posts/play-billing-remove-ads-iap/) on the last day of 2026, a quiet doubt sat in the back of my mind:

*"Would anyone actually pay to remove ads in a free quiz or casual game app?"*

The answer arrived faster than I ever expected.
On **January 1, 2027**—just one day after opening the purchase option—the Google Play Console order screen showed my studio's very first paid in-app purchase:

- **App:** Nursing Assistant Exam Prep (간호조무사 모의고사)
- **Product:** Remove Ads (one-time permanent unlock)
- **Amount:** ₩1,900 (about $1.40)
- **Status:** Charged

On paper, it's less than a cup of coffee. For a solo studio that had relied almost entirely on ad impressions until now, though, seeing a real person decide an app was worth paying for directly felt like crossing an invisible line.

## Why the First Buyer Came From an Exam Prep App

Looking back, it makes complete sense.

Unlike a quick two-minute arcade break, an exam prep app is a study tool people return to every day under real pressure. When you're working through mock exams, removing the bottom banner and the every-25-questions interstitial for a single small payment is an immediate, tangible upgrade to focus.

It was a clear reminder: you don't need aggressive paywalls—just a fair, well-placed option where uninterrupted focus genuinely matters.

## What I Did Before Celebrating: End-to-End Verification

Right after the initial excitement, a much more practical worry kicked in:

*"What if they paid and an ad still slips through?"*

So before anything else, I walked through the entire purchase and ad-suppression flow end to end:

1. **Purchase Acknowledgment:** Google Play automatically refunds unacknowledged orders after three days. I double-checked that both the live purchase callback and cold-start restore path acknowledge the order reliably—and confirmed the order was already finalized as Charged.
2. **Immediate Banner Removal:** The moment a purchase succeeds, both the native banner view and its spacing bar collapse immediately, giving back the full screen height.
3. **Interstitial & Prompt Suppression:** Both the web layer and native ad manager block interstitials as soon as ownership is recorded, so even the pre-ad notice disappears completely.
4. **Reinstall & Device Restore:** Ownership is cached locally for instant ad-free startup and automatically re-synced with Google Play on reinstall or device change.

The audit also surfaced a couple of small polish items for other platforms and games with optional rewarded ads, which I've queued up for the next maintenance pass.

## What Comes Next

That single ₩1,900 order on New Year's Day is proof that a solo app portfolio doesn't have to live on ad impressions alone.

I'm continuing the rollout of the Remove-Ads option across every remaining non-kids hub and standalone game on both Google Play and Toss—making sure every buyer gets the clean, uninterrupted experience they paid for.

To that very first customer: thank you, and best of luck on your exam!

- [Try the Nursing Assistant Exam Prep app on the web](/play/nursing-quiz/)
- [View on Google Play](/play-store/nursing-quiz/)
- [Previous post: Beyond Ads — Building a Shared Remove-Ads IAP Module](/posts/play-billing-remove-ads-iap/)
