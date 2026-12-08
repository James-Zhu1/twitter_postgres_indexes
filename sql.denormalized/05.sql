/*
 * Calculates the hashtags that are commonly used for English tweets containing the word "coronavirus"
 */
SELECT
    tag,
    count(*) AS count
FROM (
    SELECT DISTINCT
        data->>'id' AS id_tweets,
        '#' || (hashtag->>'text') AS tag
    FROM tweets_jsonb,
         jsonb_array_elements(COALESCE(data->'extended_tweet'->'entities', data->'entities')->'hashtags') AS hashtag
    WHERE to_tsvector('english', COALESCE(data->'extended_tweet'->>'full_text', data->>'text')) @@ to_tsquery('english', 'coronavirus')
      AND data->>'lang' = 'en'
    UNION ALL
    SELECT DISTINCT
        data->>'id' AS id_tweets,
        '$' || (symbol->>'text') AS tag
    FROM tweets_jsonb,
         jsonb_array_elements(COALESCE(data->'extended_tweet'->'entities', data->'entities')->'symbols') AS symbol
    WHERE to_tsvector('english', COALESCE(data->'extended_tweet'->>'full_text', data->>'text')) @@ to_tsquery('english', 'coronavirus')
      AND data->>'lang' = 'en'
) t
GROUP BY tag
ORDER BY count DESC, tag
LIMIT 1000;
