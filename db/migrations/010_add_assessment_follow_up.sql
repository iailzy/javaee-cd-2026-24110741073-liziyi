USE campus_psychology;

SET @follow_up_exists = (
    SELECT COUNT(*)
    FROM information_schema.columns
    WHERE table_schema = DATABASE()
      AND table_name = 'assessments'
      AND column_name = 'follow_up_status'
);

SET @follow_up_sql = IF(
    @follow_up_exists = 0,
    'ALTER TABLE assessments
        ADD COLUMN follow_up_status VARCHAR(20) NOT NULL DEFAULT ''PENDING'' AFTER needs_follow_up,
        ADD COLUMN follow_up_note VARCHAR(600) NULL AFTER follow_up_status,
        ADD COLUMN assigned_counselor_id BIGINT NULL AFTER follow_up_note,
        ADD COLUMN updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP AFTER created_at,
        ADD CONSTRAINT fk_assessment_counselor FOREIGN KEY (assigned_counselor_id) REFERENCES users(id)',
    'SELECT 1'
);

PREPARE follow_up_statement FROM @follow_up_sql;
EXECUTE follow_up_statement;
DEALLOCATE PREPARE follow_up_statement;

SET @followup_index_exists = (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'assessments'
      AND index_name = 'idx_assessment_followup'
);

SET @drop_followup_index_sql = IF(
    @followup_index_exists > 0,
    'ALTER TABLE assessments DROP INDEX idx_assessment_followup',
    'SELECT 1'
);

PREPARE drop_followup_index_statement FROM @drop_followup_index_sql;
EXECUTE drop_followup_index_statement;
DEALLOCATE PREPARE drop_followup_index_statement;

SET @risk_index_exists = (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'assessments'
      AND index_name = 'idx_assessment_risk'
);

SET @risk_index_column_count = (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'assessments'
      AND index_name = 'idx_assessment_risk'
      AND column_name IN ('risk_level', 'follow_up_status', 'created_at')
);

SET @drop_risk_index_sql = IF(
    @risk_index_exists > 0 AND @risk_index_column_count < 3,
    'ALTER TABLE assessments DROP INDEX idx_assessment_risk',
    'SELECT 1'
);

PREPARE drop_risk_index_statement FROM @drop_risk_index_sql;
EXECUTE drop_risk_index_statement;
DEALLOCATE PREPARE drop_risk_index_statement;

SET @risk_index_exists_after_drop = (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'assessments'
      AND index_name = 'idx_assessment_risk'
);

SET @add_risk_index_sql = IF(
    @risk_index_exists_after_drop = 0,
    'ALTER TABLE assessments ADD INDEX idx_assessment_risk (risk_level, follow_up_status, created_at)',
    'SELECT 1'
);

PREPARE add_risk_index_statement FROM @add_risk_index_sql;
EXECUTE add_risk_index_statement;
DEALLOCATE PREPARE add_risk_index_statement;
