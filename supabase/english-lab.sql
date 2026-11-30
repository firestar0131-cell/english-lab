-- Pending application to the existing fitness Supabase project.
BEGIN;
CREATE TABLE public.english_lab_accounts (
 user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
 payload jsonb NOT NULL,
 revision bigint NOT NULL DEFAULT 0 CHECK(revision >= 0),
 updated_at timestamptz NOT NULL DEFAULT now(),
 CHECK(coalesce(payload->>'version'='1' AND jsonb_typeof(payload->'attempts')='array' AND jsonb_typeof(payload->'mistakes')='array' AND jsonb_typeof(payload->'reviews')='object',false))
);
ALTER TABLE public.english_lab_accounts ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.english_lab_accounts FROM anon,authenticated;
GRANT SELECT, INSERT, UPDATE ON public.english_lab_accounts TO authenticated;
CREATE POLICY own_learning ON public.english_lab_accounts FOR SELECT TO authenticated USING(user_id=(SELECT auth.uid()));
CREATE POLICY own_learning_insert ON public.english_lab_accounts FOR INSERT TO authenticated WITH CHECK(user_id=(SELECT auth.uid()));
CREATE POLICY own_learning_update ON public.english_lab_accounts FOR UPDATE TO authenticated USING(user_id=(SELECT auth.uid())) WITH CHECK(user_id=(SELECT auth.uid()));
CREATE FUNCTION public.save_english_lab(expected_revision bigint,next_payload jsonb)
RETURNS jsonb LANGUAGE plpgsql SECURITY INVOKER SET search_path='' AS $$
DECLARE saved public.english_lab_accounts;
BEGIN
 IF auth.uid() IS NULL THEN RAISE EXCEPTION 'Authentication required' USING ERRCODE='42501'; END IF;
 IF octet_length(next_payload::text)>10485760 THEN RAISE EXCEPTION 'Payload too large'; END IF;
 IF expected_revision=-1 THEN
  INSERT INTO public.english_lab_accounts(user_id,payload) VALUES(auth.uid(),next_payload) ON CONFLICT DO NOTHING RETURNING * INTO saved;
 ELSE
  UPDATE public.english_lab_accounts SET payload=next_payload,revision=revision+1,updated_at=now() WHERE user_id=auth.uid() AND revision=expected_revision RETURNING * INTO saved;
 END IF;
 IF saved.user_id IS NULL THEN RAISE EXCEPTION 'Another device updated this account' USING ERRCODE='PT409'; END IF;
 RETURN jsonb_build_object('payload',saved.payload,'revision',saved.revision);
END; $$;
REVOKE ALL ON FUNCTION public.save_english_lab(bigint,jsonb) FROM PUBLIC,anon;
GRANT EXECUTE ON FUNCTION public.save_english_lab(bigint,jsonb) TO authenticated;
COMMIT;

