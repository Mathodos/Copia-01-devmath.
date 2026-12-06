-- Private helper functions must opt in to API execution explicitly.
-- This affects only future functions created by postgres in the private schema.
-- Existing functions and their explicit grants are unchanged.

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA private
  REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC;
