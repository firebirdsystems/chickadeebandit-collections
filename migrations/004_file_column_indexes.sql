-- Index every column that holds a hub file id.
--
-- Under `file_acls.read: "rows"` a file opens for a member who can read a row
-- naming it, so every photo, thumbnail and download that is not the caller's
-- own upload looks its id up in these columns. Without an index each lookup
-- read the whole table.
CREATE INDEX IF NOT EXISTS app_collections__photos_file_id_idx
  ON app_collections__photos (file_id);
CREATE INDEX IF NOT EXISTS app_collections__photos_thumb_file_id_idx
  ON app_collections__photos (thumb_file_id);
CREATE INDEX IF NOT EXISTS app_collections__photos_cutout_file_id_idx
  ON app_collections__photos (cutout_file_id);
CREATE INDEX IF NOT EXISTS app_collections__photos_cutout_thumb_file_id_idx
  ON app_collections__photos (cutout_thumb_file_id);
