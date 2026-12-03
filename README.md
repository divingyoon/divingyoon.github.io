# divingyoon.github.io

개인 홈페이지. Jekyll 로 만들고 GitHub Pages 가 push 할 때마다 알아서 빌드한다.

## 글 고치기

글은 `_data/` 의 파일 여섯 개에만 있다. 파일 맨 위 주석에 항목 모양이 적혀 있으니 그대로 따라 쓰면 된다.

| 바꿀 것 | 파일 |
| --- | --- |
| 이름·직위·소속·이메일·주소·링크(GitHub, Scholar 등)·연구 관심사 | `_data/profile.yml` |
| 소개 글(영어) | `index.md` |
| 소개 글(한국어) | `ko/index.md` |
| 학력·경력 | `_data/experience.yml` (비어 있으면 구역과 메뉴가 숨는다) |
| 소식 | `_data/news.yml` (최신을 맨 위에) |
| 논문 | `_data/publications.yml` (최신을 맨 위에). 종류 `type` 은 journal·conference·demo·poster |
| 기관 로고 | 그림은 `assets/img/logos/` 에, 목록은 `_data/profile.yml` 의 `logos:` (비우면 줄이 숨는다) |
| 프로젝트 | `_data/projects.yml` (비어 있으면 구역과 메뉴가 숨는다) |
| 메뉴·구역 이름 같은 고정 문구 | `_data/ui.yml` |
| 사진 | `assets/img/profile.jpg` 를 같은 이름으로 덮어쓴다(세로 3:4 권장) |
| 색·글꼴·크기 | `assets/css/style.css` 맨 위 `:root` |

값을 `""` 로 비우면 그 항목은 화면에 나오지 않는다. 영어(`en`)와 한국어(`ko`)를 같이 적는다.

YAML 은 들여쓰기(공백 2칸)와 `- ` 로 시작하는 줄이 중요하다. 제목에 `:` 가 들어가면 제목 전체를 따옴표로 감싼다.

## 내 컴퓨터에서 미리 보기

처음 한 번:

```bash
scripts/setup.sh      # sudo 없이 ../.tools 에 Ruby·Jekyll 설치(10분쯤)
```

그다음부터:

```bash
scripts/serve.sh      # http://127.0.0.1:4000 , 끄기 Ctrl+C
scripts/build.sh      # _site/ 로 한 번 만들기(오류 확인용)
```

`serve.sh` 를 켜 두면 파일을 저장할 때마다 다시 만든다. `_config.yml` 을 고쳤을 때만 껐다 켠다.

## 공개

GitHub 에 `divingyoon.github.io` 저장소를 만들어 이 폴더를 main 으로 push 하면 https://divingyoon.github.io 에 뜬다. Settings > Pages 의 Source 는 "Deploy from a branch", main, `/ (root)`.

## 다른 문서

- `DESIGN.md`: 참고한 사이트와 측정값(글꼴·크기·색)
- `DEVIATIONS.md`: 참고 사이트와 다르게 한 곳과 이유
