-- Command DB initialization (IAM + future command-side BCs)
-- Each BC gets its own schema within this instance

CREATE DATABASE IF NOT EXISTS iam;

-- Add additional command-side BC schemas here:
-- CREATE DATABASE IF NOT EXISTS <bc_name>;
