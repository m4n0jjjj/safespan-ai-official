ALTER POLICY "Read own roles" ON public.user_roles USING (user_id=(select auth.uid()) OR (select public.has_role((select auth.uid()),'admin')));
GRANT INSERT,UPDATE,DELETE ON public.user_roles TO authenticated;
CREATE POLICY "Admins grant roles" ON public.user_roles FOR INSERT TO authenticated WITH CHECK ((select public.has_role((select auth.uid()),'admin')));
CREATE POLICY "Admins change roles" ON public.user_roles FOR UPDATE TO authenticated USING ((select public.has_role((select auth.uid()),'admin'))) WITH CHECK ((select public.has_role((select auth.uid()),'admin')));
CREATE POLICY "Admins remove roles" ON public.user_roles FOR DELETE TO authenticated USING ((select public.has_role((select auth.uid()),'admin')));
ALTER POLICY "Own profile" ON public.profiles USING(user_id=(select auth.uid())) WITH CHECK(user_id=(select auth.uid()));
CREATE POLICY "Admin profile read" ON public.profiles FOR SELECT TO authenticated USING ((select public.has_role((select auth.uid()),'admin')));