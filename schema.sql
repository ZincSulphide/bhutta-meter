create table stalls (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 60),
  spot text default '' check (char_length(spot) <= 80)
);

create table ratings (
  id bigint generated always as identity primary key,
  stall bigint not null references stalls(id) on delete cascade,
  rater text not null check (char_length(rater) between 1 and 30),
  "char" int not null check ("char" between 1 and 5),
  masala int not null check (masala between 1 and 5),
  juice int not null check (juice between 1 and 5),
  vibes int not null check (vibes between 1 and 5),
  note text default '' check (char_length(note) <= 140),
  at bigint not null
);

-- anyone with the site can read and add; nobody can edit or delete from the site
alter table stalls enable row level security;
alter table ratings enable row level security;
create policy "read stalls" on stalls for select to anon using (true);
create policy "add stalls" on stalls for insert to anon with check (true);
create policy "read ratings" on ratings for select to anon using (true);
create policy "add ratings" on ratings for insert to anon with check (true);
grant select, insert on stalls, ratings to anon;
