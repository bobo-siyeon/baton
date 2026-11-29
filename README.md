# 바통 BATON · 세계가 같은 주제로 말을 잇는다

사진 한 장과 두 문장으로 세계 친구들과 이야기를 이어가는 페이지입니다. 링크로 접속해 바로 써 볼 수 있습니다.

- **공개 주소**: https://bobo-siyeon.github.io/baton/
- **구성**: `index.html` 한 파일. HTML·CSS·JS와 주제 사진이 모두 안에 들어 있어 다른 파일이나 라이브러리 없이 그대로 동작합니다.

## 다섯 가지 주제

| 키 | 화면 표기 | 영문 |
|---|---|---|
| `lunch` | 학교 급식 | SCHOOL LUNCH |
| `kpop` | K-POP | K-POP VIBES |
| `pets` | 반려동물 | PET FRIENDS |
| `city` | 동네 핫플 | CITY STREETS |
| `hobby` | 내 취미 | MY HOBBY |

## 무엇이 되나요

1. **주제별 구경** — 상단 벤토 그리드나 필터 칩으로 다섯 주제를 오가며 카드를 봅니다.
2. **한 장 이어 쓰기** — ‘내 차례’를 누르면 작성 창이 열립니다. 주제 → 이름·도시 → 사진 → 두 문장 순서.
3. **사진 자동 축소** — 올릴 때 브라우저에서 가로 1500px JPEG로 줄여 5MB 이하로 올립니다.
4. **한↔영 자동 번역** — MyMemory 무료 API. 쓰는 동안 오른쪽에 번역이 실시간으로 보이고, 응답이 없으면 내장 단어 사전으로 대신 옮깁니다.
5. **지도 위 릴레이** — 도시를 고르면 위도·경도가 세계 지도 핀이 되고, 이어진 순서대로 점선이 그려집니다.
6. **디지털 여권** — 실제로 이어진 나라가 도장으로 채워집니다(12칸). 점선 도장은 예시 카드의 나라입니다.
7. **공유** — 위쪽 지구본 버튼은 페이지 주소를, 카드 안 버튼은 그 카드로 바로 가는 링크(`#p=카드id`)를 복사합니다.

## 데이터

- **DB**: Supabase `posts` 테이블 — `topic` 값은 `lunch`·`kpop`·`pets`·`city`·`hobby` 다섯 가지입니다.
- **사진**: Supabase Storage `baton-photos` 버킷(public, 5MB 제한)
- 브라우저 코드에는 **anon public key만** 들어 있습니다. `service_role` key는 어디에도 없습니다.
- 같은 이름으로 15초에 한 번만 쓸 수 있게 DB 트리거로 막아 두었습니다.

## 고치기

`src/` 조각을 고친 뒤 `python3 build.py`로 `index.html`을 다시 만듭니다.

- `src/head.html` — 제목·메타
- `src/style.css`, `src/extra.css` — 디자인
- `src/page.html` — 화면 구조
- `src/app.js` — 도시 목록(`CITY_ROWS`), 주제와 예시 카드(`THEMES`), 저장·번역 로직
- `img/*.jpg` — 주제 타일 사진 (빌드할 때 index.html 안에 base64로 들어갑니다)

만든 `index.html`을 GitHub에 올리면 1~2분 안에 사이트에 반영됩니다.

## 기존 프로젝트를 이어 쓸 때

예전 3주제(`beaver`·`ai`·`daily`)로 만든 테이블이 남아 있다면, 아래 두 줄을 Supabase SQL Editor에서 한 번 실행해 주세요.

```sql
alter table public.posts drop constraint if exists posts_topic_check;
alter table public.posts add constraint posts_topic_check
  check (topic in ('lunch','kpop','pets','city','hobby'));
```

`sql/schema.sql`은 새 프로젝트를 처음 만들 때 쓰는 초기 스크립트입니다.

## 주의

- 올린 글·사진은 누구나 볼 수 있습니다. 이름은 별명도 괜찮지만 전화번호·집 주소·학교 이름은 쓰지 않도록 안내하고 있습니다.
- 예시 카드(점선 핀, ‘예시’ 배지)는 서비스 소개용으로 지어낸 이야기입니다.
