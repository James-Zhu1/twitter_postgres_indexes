SET maintenance_work_mem = '4GB';
SET max_parallel_maintenance_workers = 6;

-- 01, 02, 03: filter by tag (id_tweets included so 01 can answer from the index alone)
CREATE INDEX tweet_tags_tag_idx ON tweet_tags(tag, id_tweets);

-- 02, 05: look up a tweet's tags by id
CREATE INDEX tweet_tags_idtweets_idx ON tweet_tags(id_tweets, tag);

-- 03: join tweet_tags → tweets
CREATE INDEX tweets_idtweets_idx ON tweets(id_tweets);

-- 04, 05: full-text search
CREATE INDEX tweets_text_idx ON tweets USING gin (to_tsvector('english', text));

ANALYZE tweets;
ANALYZE tweet_tags;
