# 공강메이트 (gonggang-mate)

빌드 과정이 없는 정적 웹앱입니다. `index.html` 한 파일로 동작합니다.

## 1. GitHub에 올리기
1. github.com → New repository → 이름 `gonggang-mate` → Create
2. "uploading an existing file" → `index.html`, `supabase.sql`, `README.md` 드래그 → Commit changes

## 2. Vercel 배포
1. vercel.com → Continue with GitHub → Add New → Project
2. `gonggang-mate` Import → Framework Preset: Other → Deploy
3. 생성된 `https://….vercel.app` 주소가 제출용 링크입니다.

## 3. (선택) Supabase 실제 DB 연결
키를 넣지 않으면 목업 모드로 작동합니다(참여·단톡이 각자 브라우저에만 남음).
1. Supabase SQL Editor에 `supabase.sql` 전체를 붙여넣고 Run
2. Project Settings → API에서 Project URL과 anon public key 복사
3. GitHub에서 `index.html`을 연필 아이콘으로 열고, 스크립트 맨 위 두 줄의 따옴표 안에 공백 없이 붙여넣기
4. Commit하면 Vercel이 자동으로 다시 배포합니다.

학교 메일로 6자리 인증번호를 실제로 보내려면 Supabase → Authentication → Email Templates의 Magic Link 템플릿에 `{{ .Token }}`을 넣어야 합니다. 기본 메일 발송 한도가 낮아서 시연에서는 "건너뛰기"를 권장합니다.

주의: RLS를 끈 수업용 설정이라 anon key를 가진 누구나 데이터를 고치거나 지울 수 있습니다.
