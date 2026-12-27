#!/usr/bin/env python3
"""kr645_rounds.csv에 신규 회차를 append한다 (update-lotto-rounds 액션이 실행).

1차 데이터 출처는 동행복권 데이터의 GitHub Pages 미러(smok95.github.io/lotto),
미러 반영이 지연될 경우 동행복권 공식 JSON 엔드포인트(selectPstLt645Info.do)로 폴백한다.
CSV 마지막 줄의 회차 다음부터 순서대로 조회해, 신규 회차가 없을 때까지 이어붙인다.
표준 라이브러리만 사용 — 러너와 로컬 어디서든 python3 하나로 돈다.
"""
import json
import sys
import urllib.error
import urllib.request

MIRROR = "https://smok95.github.io/lotto/results/{}.json"
DHLOTTERY = "https://www.dhlottery.co.kr/lt645/selectPstLt645Info.do?srchLtEpsd={}"
CSV_PATH = sys.argv[1] if len(sys.argv) > 1 else "kr645_rounds.csv"


def _fetch_from_mirror(no: int):
    try:
        with urllib.request.urlopen(MIRROR.format(no), timeout=15) as res:
            data = json.load(res)
    except (urllib.error.URLError, TimeoutError, json.JSONDecodeError):
        return None
    numbers = data.get("numbers")
    date = str(data.get("date", ""))
    if data.get("draw_no") != no or not isinstance(numbers, list) or len(numbers) != 6:
        return None
    if not isinstance(data.get("bonus_no"), int):
        return None
    day = date.split("T")[0]
    if len(day) != 10:
        return None
    return f"{no},{','.join(str(n) for n in numbers)},{data['bonus_no']},{day}"


def _fetch_from_dhlottery(no: int):
    req = urllib.request.Request(
        DHLOTTERY.format(no),
        headers={"User-Agent": "Mozilla/5.0", "Accept": "application/json"},
    )
    try:
        with urllib.request.urlopen(req, timeout=15) as res:
            payload = json.load(res)
    except (urllib.error.URLError, TimeoutError, json.JSONDecodeError):
        return None
    items = (payload.get("data") or {}).get("list") or []
    if not items:
        return None
    item = items[0]
    if item.get("ltEpsd") != no:
        return None
    numbers = [item.get(f"tm{i}WnNo") for i in range(1, 7)]
    bonus = item.get("bnsWnNo")
    ymd = str(item.get("ltRflYmd", ""))
    if not all(isinstance(n, int) for n in numbers) or not isinstance(bonus, int):
        return None
    if len(ymd) != 8 or not ymd.isdigit():
        return None
    day = f"{ymd[:4]}-{ymd[4:6]}-{ymd[6:8]}"
    return f"{no},{','.join(str(n) for n in numbers)},{bonus},{day}"


def fetch_round(no: int):
    return _fetch_from_mirror(no) or _fetch_from_dhlottery(no)


def main() -> None:
    with open(CSV_PATH, encoding="utf-8") as f:
        lines = [ln.strip() for ln in f if ln.strip()]
    last = int(lines[-1].split(",")[0])

    added = 0
    no = last + 1
    while True:
        line = fetch_round(no)
        if line is None:
            break
        lines.append(line)
        print(f"appended round {no}: {line}")
        added += 1
        no += 1

    if added:
        with open(CSV_PATH, "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(lines) + "\n")
    print(f"added={added}")
    # 액션의 후속 스텝(커밋 여부 분기)이 읽는 출력
    github_output = __import__("os").environ.get("GITHUB_OUTPUT")
    if github_output:
        with open(github_output, "a", encoding="utf-8") as f:
            f.write(f"added={added}\n")


if __name__ == "__main__":
    main()
