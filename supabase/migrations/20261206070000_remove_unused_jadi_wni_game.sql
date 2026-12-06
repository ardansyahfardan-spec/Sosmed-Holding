-- Remove the unused Jadi WNI game backend.
-- Existing game tables were empty; unrelated app data and storage are preserved.

drop function if exists public.jadi_wni_create_room(text);
drop function if exists public.jadi_wni_get_room(uuid);
drop function if exists public.jadi_wni_join_room(text, text);
drop function if exists public.jadi_wni_leave_room(uuid);
drop function if exists public.jadi_wni_save_state(uuid, jsonb);
drop function if exists public.jadi_wni_send_chat(uuid, text);
drop function if exists public.jadi_wni_set_ready(uuid, boolean, text);
drop function if exists public.jadi_wni_start_room(uuid, jsonb);

drop table if exists public.jadi_wni_messages cascade;
drop table if exists public.jadi_wni_players cascade;
drop table if exists public.jadi_wni_rooms cascade;
