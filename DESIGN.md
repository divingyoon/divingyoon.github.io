# DESIGN.md

사이트의 모양은 아래 측정값을 따른다. 값은 `assets/css/style.css` 의 `:root` 한 곳에 모여 있다.

## 참고 양식 (고정)

| 무엇 | 출처 | 측정 방법 |
| --- | --- | --- |
| 틀 전체(글꼴·크기·폭·색·논문 목록 모양) | https://ankurhanda.github.io/ | Playwright `getComputedStyle`, 1440px·390px, 원본 HTML·CSS |
| 프로필 사진 배치 | https://yukezhu.me/ | 같은 방법, 1440px·390px |
| 강조색·한국어 글꼴 | https://www.rlwrld.ai/ko/company | 같은 방법 |

측정 원본(JSON·스크린샷)은 세션 scratchpad 에 있었다: `ankur_d.json`, `ankur_m.json`, `ankur.html`, `yuke_d.json`, `rlwrld_d.json`, `shots/*.png`.

## 글꼴

| 자리 | 값 | 출처 |
| --- | --- | --- |
| 본문(영어) | `Newsreader, "Times New Roman", Times, serif` 19px, 줄 간격 28.5px(1.5) | ankur |
| 이름(h1) | Newsreader 32px 700 | ankur |
| 메뉴·구역 제목(h2)·작은 글자 | `Inter, "Helvetica Neue", Helvetica, Arial, sans-serif` 15px, h2 600, 메뉴 링크 500 | ankur |
| 본문(한국어 페이지) | `Pretendard Variable` (jsDelivr pretendard v1.3.9 dynamic subset) | rlwrld |

영어 글꼴 줄 끝에 `Pretendard Variable` 을 넣어, 영어 페이지에 섞인 한국어 논문 제목도 Pretendard 로 나오게 했다.

## 크기·배치

| 항목 | 값 | 출처 |
| --- | --- | --- |
| 컨테이너 | 960px, 가운데 | ankur |
| 왼쪽 메뉴 | 190px, sticky(top 50px) | ankur |
| 본문 열 | 650px | ankur |
| 모바일(≤ 850px) | 메뉴가 맨 위로, 패딩 30px 20px, 본문 19px 유지 | ankur(메뉴 위치는 지시) |
| 프로필 사진 | 200 x 267 사각, 소개 글 오른쪽 float / 모바일 120 x 160 | yuke |
| 논문 항목 | 번호 + 굵은 밑줄 제목 + 회색 글자 링크(소문자) + 이탤릭 학회·연도, 썸네일 없음 | ankur |
| 애니메이션 | 없음(테마 전환 손잡이 이동만 0.2s) | ankur |

## 색

| 이름 | 라이트 | 다크 | 출처 |
| --- | --- | --- | --- |
| 배경 `--bg` | #fdfcf7 | #121212 | ankur |
| 글자 `--text` | #1a1a1b | #e8e8e8 | ankur |
| 메타·메뉴 `--meta` | #555555 | #999999 | ankur |
| 선 `--border` | #e0ddd0 | #333333 | ankur |
| 강조 `--mint` | #23b399 | #23b399 | rlwrld |
| 강조 옅은 바탕 `--mint-soft` | #23b399 15 % | 같음 | rlwrld 보조색 대신(아래) |

민트를 쓰는 곳: 링크 밑줄(2px)과 hover 바탕, 현재 메뉴·현재 언어 밑줄, 테마 전환 버튼, 수상 표시, 키보드 초점 테두리. 민트는 글자색으로 쓰지 않는다.

## 대비 확인 (WCAG, 4.5:1 이상)

| 조합 | 라이트 | 다크 |
| --- | --- | --- |
| 본문 글자 / 배경 | 16.9 | 15.3 |
| 메타 / 배경 | 7.3 | 6.6 |
| 논문 링크(doi) / 배경 | 7.3 | 6.6 |
| 수상 표시 #121212 / 민트 | 7.1 | 7.1 |
| hover 글자 / 민트 옅은 바탕 | 14.8 | 12.3 |

민트 밑줄은 글자가 아니라 장식이라 대비 기준(3:1)만 본다. 라이트 배경에서 2.6:1 이지만 밑줄 위 글자가 본문색 굵은 글씨라 링크를 알아보는 데 지장이 없다.
