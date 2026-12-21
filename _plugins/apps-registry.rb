# frozen_string_literal: true

# 루트 apps.csv 를 site.data['apps'] 로 읽어 들인다.
#
# 왜 플러그인인가 — apps.csv 는 **크로스 프로모션의 단일 소스**다. 모든 앱이 실행 중에
# https://fadongkwon.com/apps.csv 를 받아가므로 루트에 그대로 서빙되어야 하고, 그래서
# Jekyll 이 자동으로 읽어 주는 `_data/` 에 둘 수 없다. 사본을 만들면 둘이 갈라진다.
# 이 훅이 같은 파일을 빌드 시점에 읽어 Liquid 에서 쓸 수 있게 한다.
#
# 갱신 흐름: 게임 저장소에서 `pnpm publish:registry` 로 apps.csv 를 이 저장소에 복사·푸시
#   → 그 푸시가 빌드를 돌리고 → /apps/ · /ko/apps/ 목록이 자동으로 최신이 된다.
#   즉 **앱을 낼 때마다 글을 고칠 필요가 없다.**
#
# 컬럼: id,name,tagline,emoji,play_package,toss_scheme,play,toss,name_en,tagline_en,
#       icon,tagline_toss,tags,pos,kids,released,langs,name_ja,tagline_ja,... (총 31개)
#   langs 는 그 앱이 지원하는 UI 언어(ko;en;ja;…), name_xx/tagline_xx 는 언어별 표기다.
#   앱 안의 '이런 앱도 있어요' 리스트가 뷰어 언어로 나오도록 2026-09-17 에 추가됐다.
#   이 사이트는 한/영뿐이라 name_en/tagline_en 만 쓰면 되고, 나머지는 읽지 않아도 된다.
#   play / toss 는 '1' 이면 그 플랫폼에 라이브. 둘 다 0 이면 미출시라 목록에서 뺀다.
#   pos 는 유사도 1차원 좌표(가까운 값 = 비슷한 앱)라 정렬에 쓰면 같은 계열이 붙는다.
require 'csv'

# ⚠️ 훅은 반드시 :post_read 다. :after_init 에 넣으면 그 뒤 Jekyll 이 _data 를 읽으면서
#    site.data 를 **통째로 새 해시로 교체**해 여기서 넣은 키가 사라진다.
#    빌드는 성공하고 페이지도 200 이지만 목록이 빈 채로 나간다(2026-09-11 실제로 겪음).
# 앱 id 와 소개 글 슬러그가 다른 경우만 여기 적는다. 나머지는 id 로 자동으로 맞는다.
#   반응속도(reaction)·기억력 카드(memory-card)는 단독 소개 글이 없다
#   (2026-09-04 '미니게임 6종 동시 출시 회고'가 대신 다룬다). 링크를 걸고 싶으면
#   'six-games-retrospective' 를 넣으면 되지만, 그 글은 앱 소개가 아니라 회고다.
APP_POST_SLUG = {
  'tarot' => 'tarot-fortune'
}.freeze

# 사이트에서는 게임(GAMES /games/)으로 보여 주는 앱(2026-10-09 사용자 결정). 스토어 등록은 비게임이고
# apps.csv tags 에도 '게임'이 없지만(초창기 국내 게임 등급 절차를 피해 비게임으로 냈다), 방문자에게는 게임이다.
# apps.csv 는 앱들의 크로스 프로모션이 같이 쓰는 단일 소스라 거기 tags 는 바꾸지 않고 사이트에서만 덮는다.
SITE_GAME_IDS = %w[juice-spinner spin-the-bottle].freeze

# 슬러그 → 문서 표. **아직 공개되지 않은 예약 글은 뺀다** — 생성되지 않은 페이지로
# 링크하면 htmlproofer 가 빌드를 죽인다(tools/check_scheduled.py 가 감시하는 바로 그 사고).
def build_post_doc_index(docs, site)
  index = {}
  docs.each do |doc|
    next if !site.config['future'] && doc.date && doc.date > site.time
    slug = File.basename(doc.relative_path, '.*').sub(/\A\d{4}-\d{2}-\d{2}-/, '')
    index[slug] = doc
  end
  index
end

# 구로데미 숏츠 포스트 → 앱 id 매핑.
# front matter 의 categories 에 'Kurodeme Shorts' 가 있고 play_url(/play/<id>/) 또는 app_id 가 있으면
# 자동으로 /games/, /apps/ 카드의 숏츠 버튼과 해당 앱 소개 글 하단 숏츠 임베드에 연결된다.
def build_shorts_index(docs, site)
  index = {}
  docs.each do |doc|
    next if !site.config['future'] && doc.date && doc.date > site.time
    cats = Array(doc.data['categories']).map(&:to_s)
    next unless cats.include?('Kurodeme Shorts')

    app_id = doc.data['app_id'].to_s.strip
    if app_id.empty?
      m = doc.data['play_url'].to_s.match(%r{/play/([^/]+)/?})
      app_id = m[1] if m
    end
    next if app_id.empty?

    index[app_id] = {
      'url' => doc.url,
      'title' => doc.data['title'].to_s,
      'youtube_id' => doc.data['youtube_id'].to_s.strip,
      'app_id' => app_id
    }
  end
  index
end

Jekyll::Hooks.register :site, :post_read do |site|
  path = File.join(site.source, 'apps.csv')
  next unless File.exist?(path)

  ko_docs = build_post_doc_index(site.posts.docs, site)
  en_docs = build_post_doc_index(site.collections['en_posts']&.docs || [], site)
  ko_shorts = build_shorts_index(site.posts.docs, site)
  en_shorts = build_shorts_index(site.collections['en_posts']&.docs || [], site)

  # 웹 플레이 빌드는 별도 저장소(fadongkwon-soft/play)로 분리돼 있어 site.source/play/<id>/ 폴더가 없다.
  # _data/web_play_ids.json(web-play-deploy.mjs가 자동 갱신) + play/index.md 링크 집합을 함께 읽어
  # 자격증 8종·tarot-ping 포함 전체 131개 앱의 ▶ 바로 하기 버튼을 복원한다.
  data_play_ids = Array(site.data['web_play_ids']).map(&:to_s)
  play_index_path = File.join(site.source, 'play', 'index.md')
  md_play_ids = if File.exist?(play_index_path)
                  File.read(play_index_path, encoding: 'bom|utf-8').scan(%r{href="/play/([^/"]+)/"}).flatten
                else
                  []
                end
  play_ids = (data_play_ids + md_play_ids).uniq

  rows = CSV.read(path, headers: true, encoding: 'bom|utf-8', skip_blanks: true).map do |r|
    h = r.to_h
    h['live'] = h['play'].to_s.strip == '1' || h['toss'].to_s.strip == '1'
    h['on_play'] = h['play'].to_s.strip == '1'
    h['on_toss'] = h['toss'].to_s.strip == '1'
    h['kids_app'] = h['kids'].to_s.strip == '1'
    # 정렬 키. pos 가 비어 있으면 맨 뒤로 보낸다.
    h['sort'] = h['pos'].to_s.strip.empty? ? 999_999 : h['pos'].to_i
    h['tag_list'] = h['tags'].to_s.split(';').map(&:strip).reject(&:empty?)
    # 토스 딥링크 랜딩 페이지가 실제로 있는 앱만 그 링크를 낸다.
    # (없는 앱에 링크하면 htmlproofer 가 빌드를 죽인다 — saju-lotto 가 실제로 없다)
    landing = File.join(site.source, 'toss', "#{h['id']}.html")
    h['toss_landing'] = File.exist?(landing) ? "/toss/#{h['id']}/" : nil
    # Play 도 같은 모양의 중간 랜딩을 둔다(tools/gen_store_landings.py 가 생성).
    play_landing = File.join(site.source, 'play-store', "#{h['id']}.html")
    h['play_landing'] = File.exist?(play_landing) ? "/play-store/#{h['id']}/" : nil
    # 아이콘은 CSV 가 절대 URL(앱이 실행 중에 받아가므로) — 사이트에서는 상대 경로로 쓴다.
    h['icon_path'] = h['icon'].to_s.sub(%r{\Ahttps?://[^/]+}, '')
    # 게임/비게임은 tags 의 '게임' 유무로 갈린다(현재 게임 21 / 비게임 8).
    h['is_game'] = h['tag_list'].include?('게임') || SITE_GAME_IDS.include?(h['id'])
    # 출시일. registry/apps.csv 의 released 컬럼이 근거다(비면 정렬 맨 뒤).
    h['released'] = h['released'].to_s.strip
    h['released_key'] = h['released'].empty? ? '0000-00-00' : h['released']
    # 웹 플레이(/play/<id>/)가 배포돼 있으면 경로를 넘긴다.
    h['web_play'] = (File.directory?(File.join(site.source, 'play', h['id'])) || play_ids.include?(h['id'])) ? "/play/#{h['id']}/" : nil
    # 소개 글 링크. 글이 없거나 아직 예약 상태면 nil 이라 템플릿이 링크를 만들지 않는다.
    slug = APP_POST_SLUG.fetch(h['id'], h['id'])
    ko_doc = ko_docs[slug]
    en_doc = en_docs[slug]
    h['post_ko'] = ko_doc&.url
    h['post_en'] = en_doc&.url
    # 구로데미 숏츠 자동 연결 (카드 숏츠 버튼 + 앱 소개 글 하단 숏츠 임베드)
    h['shorts_ko'] = ko_shorts[h['id']]
    h['shorts_en'] = en_shorts[h['id']]
    ko_doc.data['app_shorts'] = h['shorts_ko'] if ko_doc && h['shorts_ko']
    en_doc.data['app_shorts'] = h['shorts_en'] if en_doc && h['shorts_en']
    h
  end

  # 토스 허브 소속(2026-10-26). 토스는 계정당 앱 수 한도 때문에 개별 앱 자리를 허브로 바꿨다
  # (앱 정보 변경). 그 결과 toss=0 이 된 앱이 목록에서 '심사 중'으로 보였는데 사실은 허브 안에서
  # 그대로 쓸 수 있다. 소속표 _data/hub_members.json 은 게임 저장소 publish:registry 가 hubs/*/hub.json 으로 만든다.
  # 토스에 라이브인 허브(toss=1)에 든 앱만 '허브에서 열기'로 표시하고, 나머지 toss=0 은 '토스 미출시'다.
  members = site.data['hub_members'] || {}
  by_id = rows.to_h { |h| [h['id'], h] }
  rows.each do |h|
    h['is_hub'] = h['id'].start_with?('hub-') || h['id'] == 'cert-hub'
    hub_key = if h['is_hub']
                h['id']
              else
                found_hid, = members.find { |_, list| list.include?(h['id']) }
                found_hid
              end
    topic = if hub_key
              t = hub_key.sub(/\Ahub-/, '').sub(/-hub\z/, '')
              t == 'cert' ? 'cert' : t
            else
              'etc'
            end
    h['hub_topic'] = topic

    h['toss_hub'] = nil
    next if h['on_toss']
    hub_id, = members.find { |hid, list| list.include?(h['id']) && by_id[hid] && by_id[hid]['on_toss'] }
    next unless hub_id
    hub = by_id[hub_id]
    h['toss_hub'] = {
      'id' => hub_id, 'name' => hub['name'], 'name_en' => hub['name_en'],
      'landing' => hub['toss_landing'], 'scheme' => hub['toss_scheme']
    }
    h['live'] = true
  end

  # 허브앱 먼저, 그 안에서 출시 역순(최신 먼저)
  live = rows.select { |h| h['live'] }
             .sort_by { |h| [h['is_hub'] ? 0 : 1, -(h['released_key'].delete('-').to_i), h['sort']] }
  site.data['apps'] = live
  site.data['apps_games'] = live.select { |h| h['is_game'] }
  site.data['apps_others'] = live.reject { |h| h['is_game'] }
  site.data['apps_all'] = rows
  site.data['apps_count'] = live.length
  # 플랫폼별 출시 현황도 그대로 넘긴다. 목록에서 걸러 내지 않고 **칸마다 상태를 보여준다** —
  # 한쪽만 라이브인 앱이 실제로 있다(2026-09-11: 신규 3종은 Play 라이브·토스 심사 대기).
  site.data['apps_play_count'] = rows.count { |h| h['on_play'] }
  site.data['apps_toss_count'] = rows.count { |h| h['on_toss'] }

  # 빈 목록이 조용히 배포되는 것을 막는다. apps.csv 가 있는데 한 개도 못 읽었다면
  # 컬럼 이름이나 훅 시점이 깨진 것이므로 빌드를 세운다(페이지는 200 이라 아무도 못 잡는다).
  raise "apps-registry: apps.csv 를 읽었는데 라이브 앱이 0개다 (컬럼·훅 시점 확인)" if live.empty?

  linked = live.count { |h| h['post_ko'] }
  Jekyll.logger.info 'apps-registry:', "소개 글 연결: #{linked}/#{live.length}"
  Jekyll.logger.info 'apps-registry:',
                     "apps.csv 적재: 라이브 #{live.length} / Play #{site.data['apps_play_count']} "                      "/ 토스 #{site.data['apps_toss_count']} (전체 #{rows.length})"
end
