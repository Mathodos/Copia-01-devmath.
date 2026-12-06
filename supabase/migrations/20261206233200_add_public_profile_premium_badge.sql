-- Exibe somente o estado booleano do Premium no perfil público.
-- A tabela privada de assinaturas permanece inacessível ao frontend.

CREATE OR REPLACE FUNCTION private.ma_get_public_profile_premium(p_username text)
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path TO ''
AS $function$
    SELECT COALESCE((
        SELECT private.ma_user_has_active_premium(p.id)
        FROM public.profiles p
        WHERE auth.uid() IS NOT NULL
          AND lower(p.username) = lower(trim(p_username))
          AND (
              NOT EXISTS (
                  SELECT 1
                  FROM public.account_restrictions ar
                  WHERE ar.user_id = p.id
                    AND ar.restriction_type = 'pending_deletion'
              )
              OR EXISTS (
                  SELECT 1
                  FROM public.profiles viewer
                  WHERE viewer.id = auth.uid()
                    AND lower(viewer.tipo_usuario) = 'dev'
              )
          )
          AND (SELECT private.ma_check_current_account_access())
        LIMIT 1
    ), false);
$function$;

REVOKE ALL ON FUNCTION private.ma_get_public_profile_premium(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION private.ma_get_public_profile_premium(text) TO authenticated;

CREATE OR REPLACE FUNCTION public.get_public_profile_premium(p_username text)
RETURNS boolean
LANGUAGE sql
STABLE
SET search_path TO ''
AS $function$
    SELECT private.ma_get_public_profile_premium(p_username);
$function$;

REVOKE ALL ON FUNCTION public.get_public_profile_premium(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.get_public_profile_premium(text) TO authenticated;
