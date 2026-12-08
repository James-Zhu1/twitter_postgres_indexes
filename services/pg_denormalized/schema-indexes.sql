SET maintenance_work_mem = '4GB';

-- queries 01, 02, 03: hashtag containment (@>)
CREATE INDEX tweets_jsonb_hashtags_idx ON tweets_jsonb
    USING gin ((COALESCE(data->'extended_tweet'->'entities', data->'entities')->'hashtags') jsonb_path_ops);

-- queries 04, 05: full-text search
CREATE INDEX tweets_jsonb_text_idx ON tweets_jsonb
    USING gin (to_tsvector('english', COALESCE(data->'extended_tweet'->>'full_text', data->>'text')));
