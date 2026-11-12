INSERT INTO `ragnarok`.`login`
(
    `account_id`, `userid`, `user_pass`, `sex`, `email`,
    `group_id`, `state`, `unban_time`, `expiration_time`,
    `logincount`, `lastlogin`, `last_ip`, `character_slots`,
    `pincode`, `pincode_change`, `vip_time`, `old_group`,
    `web_auth_token`, `web_auth_token_enabled`
)
WITH RECURSIVE seq(n) AS (
    SELECT 11
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 100
)
SELECT
    2000010 + n,
    CONCAT('henrytest', n),
    'henrytest',
    'M',
    'athena@athena.com',
    99,
    0,
    0,
    0,
    170,
    '2026-06-15 23:59:25',
    '127.0.0.1',
    0,
    '1996',
    0,
    0,
    0,
    NULL,
    0
FROM seq;