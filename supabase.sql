-- 공강메이트 · Supabase SQL Editor에 붙여넣고 Run
create table if not exists meetups (
  id            text primary key default gen_random_uuid()::text,
  title         text not null,
  category      text not null,            -- 밥 / 카페 / 스터디 / 운동 / 과제
  campus_zone   text not null,
  start_at      timestamptz,              -- 일반 모임 시작 시각
  daily_time    text,                     -- 'HH:MM' 이면 매일 반복되는 샘플 모임
  duration_min  integer default 60,
  capacity      integer default 4,
  host_name     text,
  host_id       text,
  mood_tags     jsonb default '[]'::jsonb,
  description   text default '',
  members       jsonb default '[]'::jsonb, -- [{id,nick,dept,on?,in?}]
  created_at    timestamptz default now()
);
create table if not exists messages (
  id           text primary key,
  meetup_id    text references meetups(id) on delete cascade,
  author_id    text,
  author_name  text,
  dept         text,
  text         text,
  on_date      text default '',
  created_at   timestamptz default now()
);

-- 수업용: 인증 없이 바로 읽고 쓰기
alter table meetups  disable row level security;
alter table messages disable row level security;

-- 타임라인 실시간 반영
alter publication supabase_realtime add table meetups;

-- 매일 같은 시각에 반복되는 시연용 샘플 모임 6개
insert into meetups (id,title,category,campus_zone,daily_time,duration_min,capacity,host_name,host_id,mood_tags,description,members) values
('s1','학식 같이 먹을 사람, 오늘 돈까스래요','밥','학생식당','12:00',40,4,'기계과 23학번','seed','["말 많이 해도 OK","처음 와도 환영"]','3교시 끝나고 바로 가요. 2층 창가 쪽에 자리 잡을게요.','[{"id":"f_a","nick":"기계과 23학번","dept":"기계과"},{"id":"f_b","nick":"전자과 24학번","dept":"전자과"}]'),
('s2','공업수학 기말 범위 같이 풀어요','스터디','도서관 1층','13:30',90,5,'기계설계과 22학번','seed','["조용히 집중","같은 과 환영"]','라플라스 변환 단원 위주로 기출 풀이해요.','[{"id":"f_c","nick":"기계설계과 22학번","dept":"기계설계과"},{"id":"f_a","nick":"기계과 23학번","dept":"기계과"},{"id":"f_d","nick":"항공기계과 23학번","dept":"항공기계과"}]'),
('s3','공강 2시간, 카페에서 과제 같이 해요','카페','학생회관 카페','15:00',120,3,'디지털마케팅과 24학번','seed','["조용히 집중"]','각자 과제하는 모각작이에요. 말 안 걸어도 돼요.','[{"id":"f_e","nick":"디지털마케팅과 24학번","dept":"디지털마케팅과"},{"id":"f_f","nick":"산업경영과 23학번","dept":"산업경영과"}]'),
('s4','체육관 배드민턴 2:2 한 판','운동','체육관','16:30',60,4,'전기정보과 22학번','seed','["처음 와도 환영"]','라켓 2개 여분 있어요. 운동화만 챙겨 오세요.','[{"id":"f_g","nick":"전기정보과 22학번","dept":"전기정보과"},{"id":"f_h","nick":"컴퓨터정보공학과 23학번","dept":"컴퓨터정보공학과"},{"id":"f_i","nick":"건축과 24학번","dept":"건축과"}]'),
('s5','혼밥 탈출, 후문 국밥 저녁','밥','후문 거리','18:30',50,4,'컴퓨터시스템공학과 23학번','seed','["빨리 먹고 헤어져요","처음 와도 환영"]','야간 수업 전에 든든하게 먹어요. 더치페이!','[{"id":"f_j","nick":"컴퓨터시스템공학과 23학번","dept":"컴퓨터시스템공학과"}]'),
('s6','캡스톤 회로도 같이 봐줄 사람','과제','7호관 라운지','10:30',60,3,'전자과 22학번','seed','["같은 과 환영"]','아두이노 센서 회로인데 전원부가 자꾸 불안정해요. 커피 살게요.','[{"id":"f_k","nick":"전자과 22학번","dept":"전자과"}]')
on conflict (id) do nothing;
