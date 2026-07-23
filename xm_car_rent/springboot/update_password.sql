-- 更新所有用户密码为 admin
UPDATE `user` SET `password` = 'admin';

-- 更新所有管理员密码为 admin
UPDATE `admin` SET `password` = 'admin';

-- 查看更新结果
SELECT '用户表密码已更新' as message, COUNT(*) as user_count FROM `user`;
SELECT '管理员表密码已更新' as message, COUNT(*) as admin_count FROM `admin`;
