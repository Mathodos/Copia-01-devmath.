# Supabase migrations

## Estado em 2026-12-06

O projeto Supabase `yeinyqmpofdlpskvqqlz` informa **132 migrations aplicadas**, da primeira versão `20261121185527` até `20261207014500` (`add_sky_and_pink_profile_themes`).

> **Importante:** este arquivo é um inventário do histórico retornado pelo Supabase, não contém os SQLs originais e não é um conjunto de migrations executáveis. Os arquivos SQL históricos não estavam presentes no repositório quando este inventário foi criado. Não recrie migrations antigas apenas a partir dos nomes, nem execute novamente DDL histórico sobre produção.

## Histórico aplicado no projeto

- `20261121185527` `create_user_last_activity`
- `20261121185815` `add_legacy_study_days_import`
- `20261121191240` `create_avatar_storage_and_public_profiles`
- `20261121215121` `restrict_profile_updates_to_editable_fields`
- `20261122000516` `create_friendship_requests_system`
- `20261122002603` `friendship_recovery_and_chat_retention`
- `20261122003723` `secure_friend_chat_access_and_realtime`
- `20261122003906` `add_secure_chat_rpc_operations`
- `20261122003912` `add_friend_conversation_lookup_rpc`
- `20261122004003` `require_active_conversation_for_chat_reads`
- `20261122010112` `add_chat_unread_message_tracking`
- `20261122143004` `create_user_settings_and_friend_request_preferences`
- `20261122220312` `profile_achievement_titles`
- `20261122230045` `create_weekly_student_ranking_rpc`
- `20261122230924` `friend_challenges_core`
- `20261122231010` `friend_challenge_pair_validation`
- `20261122231118` `friend_challenge_fraction_bank_correction`
- `20261122231136` `friend_challenge_question_order_fix`
- `20261122231232` `friend_challenge_chat_invitation`
- `20261122231335` `friend_challenge_push_message_id`
- `20261123154243` `add_algebra_learning_activities`
- `20261123160604` `add_funcoes_activity_types_and_answer_keys`
- `20261123161445` `add_fractions_and_powers_activities`
- `20261123162806` `add_porcentagem_financeira_activities`
- `20261123163819` `add_probability_activities`
- `20261123200754` `fix_expired_friend_challenge_response`
- `20261123202807` `add_chat_prefix_profile_search`
- `20261123203429` `add_chat_profile_search_count`
- `20261123221248` `create_account_self_deletions`
- `20261123221853` `add_account_self_deletion_workflows`
- `20261123221909` `harden_account_self_deletion_email_tokens`
- `20261123221923` `make_account_self_deletion_confirmation_single_use`
- `20261123222031` `schedule_account_self_service_cleanup`
- `20261123222329` `use_service_role_grants_for_self_deletion_rpcs`
- `20261124033059` `add_title_achievement_system`
- `20261124033139` `optimize_subject_title_checks`
- `20261124033528` `fix_friend_challenge_ranking_positions`
- `20261124035317` `fix_subject_achievement_completion_rule`
- `20261124040248` `grant_featured_title_profile_update`
- `20261124043056` `increase_daily_friend_challenge_limit_to_five`
- `20261124205432` `add_mixed_friend_challenges_and_refresh_fraction_questions`
- `20261124222632` `add_friend_challenge_achievement_titles`
- `20261124223003` `serialize_friend_challenge_achievement_checks`
- `20261124223848` `add_public_profile_trophy_count`
- `20261124223914` `index_friend_challenges_winner_id`
- `20261125201636` `revoke_public_execute_on_achievement_triggers`
- `20261125203827` `add_account_session_revocation_and_access_check`
- `20261125204104` `move_account_access_check_to_private_schema`
- `20261125204212` `remove_duplicate_account_session_revocation_rpc`
- `20261125204438` `add_restricted_account_rls_guard`
- `20261125215336` `guard_authenticated_security_definer_rpcs`
- `20261125215653` `add_restricted_account_storage_realtime_guard`
- `20261126015246` `create_dev_role_permissions`
- `20261126015449` `enforce_dev_permissions_on_teacher_and_alert_rpcs`
- `20261126015547` `harden_dev_role_assignment_validation`
- `20261126020852` `add_message_moderation_reports`
- `20261126020911` `restrict_message_report_submission_to_service_role`
- `20261126021046` `harden_message_report_rate_limit_and_audit`
- `20261126021106` `fix_message_report_conversation_validation`
- `20261126102957` `remove_dev_panel_and_related_admin_features`
- `20261128021206` `add_dev_security_overview_rpc`
- `20261128025556` `make_teacher_demotion_reapplication_safe`
- `20261128030555` `create_teacher_plans_management`
- `20261128032850` `allow_authenticated_read_active_teacher_plans`
- `20261128034107` `fix_public_read_active_teacher_plans_rls`
- `20261128041600` `limit_teacher_plans_to_two`
- `20261128042946` `teacher_contracts_and_acceptance_v1`
- `20261128043156` `teacher_contract_account_cleanup_and_access_guard`
- `20261128043239` `tighten_teacher_contract_table_privileges`
- `20261128043256` `require_explicit_teacher_contract_acceptance`
- `20261128120454` `add_dev_progress_administration`
- `20261128120753` `harden_dev_progress_admin_functions`
- `20261128120848` `clear_featured_title_when_admin_revokes`
- `20261128120902` `fix_title_revocation_audit_and_featured`
- `20261128122956` `add_admin_trophy_management`
- `20261128123024` `add_secure_public_wrappers_for_admin_trophies`
- `20261128123103` `harden_trophy_admin_rpc_permissions`
- `20261128140208` `allow_dev_friend_challenges_and_rankings`
- `20261128143047` `ma_register_study_day_for_all_activity`
- `20261128143713` `create_user_daily_study_goals`
- `20261128144052` `add_weekly_plan_to_user_daily_goals`
- `20261128231519` `create_user_custom_study_goals`
- `20261128235619` `add_divine_sovereign_title`
- `20261129115322` `create_simulado_question_bank_100`
- `20261129120824` `create_secure_simulados_runtime`
- `20261129121037` `add_simulado_past_result_lookup`
- `20261129130144` `create_monthly_simulado_assessments`
- `20261129130227` `fix_monthly_simulado_question_answer_reference`
- `20261129130342` `index_and_guard_monthly_simulado_start`
- `20261129134434` `adjust_monthly_simulado_schedule_mar_dec`
- `20261129153219` `premium_manual_entitlements_and_level_gates`
- `20261129153318` `premium_review_level_gates`
- `20261205015927` `protect_premium_level_question_content`
- `20261205015941` `wrap_premium_level_questions_rpc`
- `20261205113416` `add_push_notification_idempotency_and_rate_limit`
- `20261205113548` `add_public_service_wrappers_for_push_dispatch`
- `20261205113613` `add_push_dispatch_retention_cleanup`
- `20261205114849` `tighten_public_api_role_privileges`
- `20261205115614` `version_avatar_storage_objects`
- `20261205120603` `fix_simulado_monthly_allowed_edition_months`
- `20261205132153` `enforce_server_side_level_and_phase_progression`
- `20261205132340` `exclude_pending_deletion_from_public_rankings`
- `20261205132443` `serialize_manual_premium_entitlement_changes`
- `20261205134154` `block_confirmed_self_deletion_in_account_access`
- `20261205135357` `block_confirmed_self_deletions_until_cleanup`
- `20261205135526` `revoke_public_execute_on_profile_trigger_functions`
- `20261205135547` `optimize_teacher_contracts_rls_auth_uid_initplan`
- `20261205135620` `merge_teacher_plans_select_policies`
- `20261205143548` `create_profile_theme_preferences`
- `20261205143807` `move_profile_theme_logic_to_private_schema`
- `20261205152455` `add_premium_profile_banners`
- `20261205152512` `fix_profile_banner_path_validation`
- `20261205152640` `grant_profile_banner_private_helpers`
- `20261205172911` `fix_self_deletion_service_role_claim_lookup`
- `20261205175449` `add_profile_frame_system`
- `20261205180401` `add_mythic_darkness_profile_frame`
- `20261205181113` `allow_darkness_profile_frame`
- `20261205193748` `add_epic_crystal_profile_frame`
- `20261205205211` `add_profile_frame_unlock_requirements`
- `20261205205546` `backfill_historical_profile_frames`
- `20261205210151` `add_admin_profile_frame_management`
- `20261205221001` `premium_acquisition_notifications`
- `20261205221016` `fix_premium_notification_trigger_type`
- `20261205235532` `20261205230000_add_celestial_profile_frame`
- `20261206001857` `add_mythic_blood_profile_frame`
- `20261206174151` `revoke_public_execute_on_verified_study_day_helpers`
- `20261206174257` `revoke_default_public_execute_in_private_schema`
- `20261206174329` `revoke_default_public_execute_for_postgres_functions`
- `20261206222254` `add_profile_share_card_customization`
- `20261206233207` `add_public_profile_premium_badge`
- `20261207013006` `add_purple_profile_theme`
- `20261207014500` `add_sky_and_pink_profile_themes`

## Procedimento obrigatório para novas alterações

1. Criar um arquivo SQL novo nesta pasta, com timestamp UTC no formato `YYYYMMDDHHMMSS_nome_descritivo.sql`.
2. Revisar o SQL antes da aplicação, incluindo impacto em RLS, grants, funções, triggers, índices e dados existentes.

> **Privilégios de funções:** o default global do role `postgres` agora não concede `EXECUTE` a `PUBLIC` para funções novas. Toda RPC que o frontend precisar chamar deve receber `GRANT EXECUTE` explícito apenas para os roles necessários (`authenticated` e/ou `anon`). Helpers internos devem permanecer sem grants de API.
3. Aplicar a migration uma única vez no projeto Supabase e conferir o resultado.
4. Confirmar que a versão e o nome aparecem no histórico do Supabase.
5. Commitar o arquivo SQL junto com as alterações de frontend/Edge Function relacionadas.
6. Nunca editar uma migration já aplicada. Correções devem ser novas migrations incrementais.
7. Não armazenar secrets, tokens, chaves privadas ou dados pessoais nos arquivos SQL.

## Recuperação do histórico anterior

Para reconstruir os SQLs anteriores, recuperar as definições originais de fontes confiáveis (commits, backups ou exportação controlada do banco) e revisar dependências e ordem de execução. Um dump do estado atual pode servir como baseline para um ambiente novo, mas não substitui automaticamente a sequência histórica de migrations nem deve ser aplicado sobre a produção existente.
