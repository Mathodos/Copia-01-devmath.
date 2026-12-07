-- Adiciona os temas azul celeste e rosa à personalização Premium de perfil.

ALTER TABLE private.user_profile_themes
    DROP CONSTRAINT user_profile_themes_accent_color_check;

ALTER TABLE private.user_profile_themes
    ADD CONSTRAINT user_profile_themes_accent_color_check
    CHECK (accent_color IN (
        'blue', 'red', 'green', 'yellow', 'orange', 'graphite',
        'purple', 'sky', 'pink'
    ));

CREATE OR REPLACE FUNCTION private.ma_set_my_profile_theme(p_accent_color text)
RETURNS text
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $function$
DECLARE
    v_user_id uuid := auth.uid();
    v_color text := lower(trim(COALESCE(p_accent_color, '')));
BEGIN
    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'authentication_required' USING ERRCODE = '28000';
    END IF;

    IF NOT private.ma_check_current_account_access() THEN
        RAISE EXCEPTION 'Conta sem permissão de acesso.' USING ERRCODE = '42501';
    END IF;

    IF v_color NOT IN (
        'blue', 'red', 'green', 'yellow', 'orange', 'graphite',
        'purple', 'sky', 'pink'
    ) THEN
        RAISE EXCEPTION 'Cor de perfil inválida.' USING ERRCODE = '22023';
    END IF;

    IF NOT private.ma_user_has_active_premium(v_user_id) THEN
        RAISE EXCEPTION 'A personalização de perfil exige acesso Premium.' USING ERRCODE = '42501';
    END IF;

    INSERT INTO private.user_profile_themes (user_id, accent_color, updated_at)
    VALUES (v_user_id, v_color, now())
    ON CONFLICT (user_id)
    DO UPDATE SET accent_color = EXCLUDED.accent_color, updated_at = now();

    RETURN v_color;
END;
$function$;
