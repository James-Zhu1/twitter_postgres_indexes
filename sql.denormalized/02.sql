/*
 * Calculates the hashtags that are commonly used with the hashtag #coronavirus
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
    WHERE COALESCE(data->'extended_tweet'->'entities', data->'entities')->'hashtags' @> '[{"text":"coronavirus"}]'
) t
GROUP BY (1)
ORDER BY count DESC, tag
LIMIT 1000;
