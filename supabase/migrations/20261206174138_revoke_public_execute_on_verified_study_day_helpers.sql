-- Internal trigger helpers must not be callable directly through the Data API.
-- The trigger function executes as its owner (postgres), so this does not
-- prevent verified study-day registration during legitimate activity inserts.

REVOKE EXECUTE ON FUNCTION private.ma_register_study_day_from_activity()
  FROM PUBLIC, anon, authenticated;

-- This helper accepts an arbitrary user_id and is intended to be called only
-- by the trusted trigger helper above.
REVOKE EXECUTE ON FUNCTION private.ma_register_verified_study_day(uuid)
  FROM PUBLIC, anon, authenticated;
