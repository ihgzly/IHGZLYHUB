-- Staging only. Run as a complete script in an isolated session.
-- A failed transaction must be rolled back before reusing the session.
begin read only;
set local role anon;
do $anon$
begin
  if current_user <> 'anon' or auth.uid() is not null then
    raise exception 'Expected an anonymous session';
  end if;
  if exists (select 1 from pg_proc where pronamespace = 'public'::regnamespace
             and prosecdef and has_function_privilege(current_user, oid, 'execute'))
     or exists (select 1 from pg_class where relnamespace = 'public'::regnamespace
             and relkind in ('r','p') and (not relrowsecurity or
             has_table_privilege(current_user, oid, 'INSERT,UPDATE,DELETE,TRUNCATE'))) then
    raise exception 'Check RLS and anonymous grants';
  end if;
  if exists (select 1 from public.ihgzly_catalog_items where not is_published) then
    raise exception 'Unpublished catalog visible';
  end if;
  begin
    perform 1 from public.ihgzly_provider_applications limit 1;
    raise exception 'Unexpected anonymous table access';
  exception when insufficient_privilege then null;
  end;
end $anon$;
reset role;
set local role authenticated;
set local "request.jwt.claim.sub" = '00000000-0000-4000-8000-000000000071';
do $member$
begin
  if current_user <> 'authenticated' or auth.uid() is distinct from
       '00000000-0000-4000-8000-000000000071'::uuid then
    raise exception 'Synthetic identity missing';
  end if;
  if exists (select 1 from public.ihgzly_profiles)
     or exists (select 1 from public.ihgzly_customer_addresses)
     or exists (select 1 from public.ihgzly_customer_carts)
     or exists (select 1 from public.ihgzly_bookings)
     or exists (select 1 from public.ihgzly_service_requests)
     or exists (select 1 from public.ihgzly_account_memberships)
     or exists (select 1 from public.ihgzly_platform_admins)
     or exists (select 1 from public.ihgzly_catalog_items where not is_published)
     or (public.ihgzly_provider_service_inbox()->'requests') is distinct from '[]'::jsonb then
    raise exception 'Unexpected synthetic account visibility';
  end if;
  begin
    perform 1 from public.ihgzly_provider_applications limit 1;
    raise exception 'Unexpected authenticated table access';
  exception when insufficient_privilege then null;
  end;
  begin
    perform public.ihgzly_provider_application_queue();
    raise exception 'Unexpected queue access';
  exception when insufficient_privilege then null;
  end;
end $member$;
select current_user as tested_role, 'passed' as isolation_checks;
rollback;
