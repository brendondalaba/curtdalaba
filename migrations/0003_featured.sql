-- Admins feature a sermon to pin it, with a badge, to the top of every
-- member's "Not yet played" list. Once a member starts or finishes it, it
-- sorts like any other sermon for them.
alter table sermons
  add column featured integer not null default 0 check (featured in (0, 1));
