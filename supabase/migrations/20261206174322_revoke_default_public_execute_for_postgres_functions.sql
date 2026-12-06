-- Functions created by postgres must opt in to API execution explicitly.
-- Existing functions and their current grants are not changed.
-- New public RPCs must receive an explicit EXECUTE grant for their intended roles.

ALTER DEFAULT PRIVILEGES FOR ROLE postgres
  REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC;
