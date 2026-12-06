---
layout: page
title: PLAY — Games right in your browser
description: Play Hangul, Math & English Monsters, Backgammon, Marble Race, Sudoku, Tarot and more right in your browser — no install needed.
permalink: /play/
icon: fas fa-gamepad
lang: en
locale: en_US
alt_url: /ko/play/
---

Learning games you can try right here, no install needed. They work on phones, tablets and desktops. Progress is saved in this browser only.

{::nomarkdown}
<div class="play-grid">
  <div class="play-card">
    <a class="play-thumb" href="/play/hangul-monsters/" target="_blank" rel="noopener"><img src="/app-icons/hangul-monsters.png" alt="Hangul Monsters"></a>
    <div class="play-body">
      <b>Hangul Monsters</b>
      <small>Listen and pick the right letter or word to catch monsters. From consonants and vowels to words and sentences, all free.</small>
      <a class="play-btn" href="/play/hangul-monsters/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
  <div class="play-card">
    <a class="play-thumb" href="/play/math-monsters/" target="_blank" rel="noopener"><img src="/app-icons/math-monsters.png" alt="Math Monsters"></a>
    <div class="play-body">
      <b>Math Monsters</b>
      {% include app-badge.html id='math-monsters' %}
      <small>Solve problems to catch monsters. Addition, subtraction, multiplication and division at three difficulties, all free.</small>
      <a class="play-btn" href="/play/math-monsters/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
  <div class="play-card">
    <a class="play-thumb" href="/play/english-monsters/" target="_blank" rel="noopener"><img src="/app-icons/english-monsters.png" alt="English Monsters"></a>
    <div class="play-body">
      <b>English Monsters</b>
      <small>Learn English words on cards, then catch monsters in a 10-question hunt. 3,000 curriculum words and 127 irregular verbs, all free.</small>
      <a class="play-btn" href="/play/english-monsters/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
</div>

<h3>Board · Puzzle · Arcade · Tarot (Free web preview)</h3>
<div class="play-grid">
  <div class="play-card">
    <a class="play-thumb" href="/play/backgammon/" target="_blank" rel="noopener"><img src="/app-icons/backgammon.png" alt="Backgammon"></a>
    <div class="play-body">
      <b>Backgammon</b>
      <small>Classic 2-player &amp; AI backgammon board with clean moves and doubling cube.</small>
      <a class="play-btn" href="/play/backgammon/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
  <div class="play-card">
    <a class="play-thumb" href="/play/marble-race/" target="_blank" rel="noopener"><img src="/app-icons/marble-race.png" alt="Marble Race"></a>
    <div class="play-body">
      <b>Marble Race</b>
      <small>Physics marble racing &amp; random draw — pick your marble and watch the obstacle course.</small>
      <a class="play-btn" href="/play/marble-race/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
  <div class="play-card">
    <a class="play-thumb" href="/play/sudoku/" target="_blank" rel="noopener"><img src="/app-icons/sudoku.png" alt="Sudoku"></a>
    <div class="play-body">
      <b>Sudoku</b>
      <small>Clean 9x9 Sudoku with notes, daily puzzle and four difficulty levels.</small>
      <a class="play-btn" href="/play/sudoku/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
  <div class="play-card">
    <a class="play-thumb" href="/play/tower-stack/" target="_blank" rel="noopener"><img src="/app-icons/tower-stack.png" alt="Tower Stack"></a>
    <div class="play-body">
      <b>Tower Stack</b>
      <small>One-tap timing stacker — drop blocks cleanly and build as high as you can.</small>
      <a class="play-btn" href="/play/tower-stack/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
  <div class="play-card">
    <a class="play-thumb" href="/play/ultimate-ttt/" target="_blank" rel="noopener"><img src="/app-icons/ultimate-ttt.png" alt="Ultimate Tic-Tac-Toe"></a>
    <div class="play-body">
      <b>Ultimate Tic-Tac-Toe</b>
      <small>9x9 strategic tic-tac-toe where every move sends your opponent to the next board.</small>
      <a class="play-btn" href="/play/ultimate-ttt/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
  <div class="play-card">
    <a class="play-thumb" href="/play/left-right/" target="_blank" rel="noopener"><img src="/app-icons/left-right.png" alt="Left or Right"></a>
    <div class="play-body">
      <b>Left or Right</b>
      <small>Fast reflex sorting arcade — swipe left or right before time runs out.</small>
      <a class="play-btn" href="/play/left-right/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
  <div class="play-card">
    <a class="play-thumb" href="/play/tarot/" target="_blank" rel="noopener"><img src="/app-icons/tarot.png" alt="Tarot Fortune"></a>
    <div class="play-body">
      <b>Tarot Fortune</b>
      <small>78 Rider-Waite tarot cards — draw daily 1-card or 3-card readings right in your browser.</small>
      <a class="play-btn" href="/play/tarot/" target="_blank" rel="noopener">▶ Play now</a>
    </div>
  </div>
</div>
<style>
.play-grid{display:grid;gap:14px;margin:1.2rem 0}
.play-card{display:flex;gap:16px;align-items:flex-start;padding:16px;border:1px solid var(--main-border-color,#e5e5e5);border-radius:14px;background:var(--card-bg,transparent)}
.play-thumb{flex:none;line-height:0}
.play-thumb img{width:72px;height:72px;border-radius:16px;display:block}
.play-body{display:flex;flex-direction:column;gap:.25rem;min-width:0}
.play-body b{font-size:1.05rem}
.play-body small{display:block;color:var(--text-muted-color,#666);line-height:1.45}
.play-btn{display:inline-block;align-self:flex-start;margin-top:.5rem;padding:.4rem 1rem;border-radius:999px;background:#4f8cff;color:#fff!important;font-weight:700;font-size:.9rem;text-decoration:none!important;border-bottom:none!important}
.play-btn:hover{background:#3b78ea}
</style>
{:/nomarkdown}

> The same games are also available as apps on Google Play and Apps in Toss. No ads, no in-app purchases.
{: .prompt-tip }

- Hangul Monsters: [Google Play](https://play.google.com/store/apps/details?id=com.fadongkwon.hangul_monsters) · [Apps in Toss](https://fadongkwon.com/toss/hangul-monsters/) · [Post](/posts/hangul-monsters/)
- Math Monsters: [Google Play](https://play.google.com/store/apps/details?id=com.fadongkwon.math_monsters) · [Apps in Toss](https://fadongkwon.com/toss/math-monsters/) · [Post](/posts/math-monsters/)
- English Monsters: [Google Play](https://play.google.com/store/apps/details?id=com.fadongkwon.english_monsters) (in review) · [Post](/posts/english-monsters/)

<small>Hangul Monsters' speaking mode needs a browser with microphone speech recognition (Chrome). The first tap on 🎤 asks for microphone permission; once allowed, it starts right away. The games themselves follow your browser language (9 languages supported).</small>
