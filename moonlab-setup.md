# Moonlab 云端登录配置

网站登录和资料同步使用 Supabase。学习数据保存在 `moonlab_user_data` 表中，并由 RLS 限制每个账号只能读取、写入自己的行。

## 配置步骤

1. 创建 Supabase 项目。
2. 在 Authentication 的 Users 页面创建你的账号并设置密码。关闭公开注册；只创建你自己的账号。若有邮件确认设置，创建时将账号标记为已确认。
3. 在 SQL Editor 执行 [`moonlab-schema.sql`](moonlab-schema.sql)。
4. Project URL 和 publishable key 已填入 [`moonlab-config.js`](moonlab-config.js)。邮箱不写入网页源代码。
5. 将 `index.html`、`moonlab-config.js` 一起部署到 HTTPS 网站。同一账号在其他设备登录即可读取云端资料。

不要把 service-role/secret key 或数据库密码放进网页。publishable key 会随网页公开，这是预期行为；数据安全依赖 SQL 中的 RLS 策略。

Supabase 免费项目可能在一段时间不活跃后暂停，且免费套餐不提供自动数据库备份。请定期从网站导出 JSON 并保存在坚果云或其他备份位置。

## 迁移旧设备资料

在旧版网站所在的浏览器打开更新后的页面，先点“导出本机旧数据”，保存 JSON 文件。完成以上云端配置并部署后，在新网址的登录页面点“导入 JSON 备份”，再登录。若云端已有资料，导入时可选择用备份覆盖其中同名数据项；首次使用时会直接把备份写入云端。

导入与同步按 Moonlab 的本地存储键逐项保存。建议保留导出的 JSON 文件作为额外备份。

## 账号与访问范围

在 Supabase 关闭公开注册，并确保 Auth Users 中只保留你的个人账号。网站页面在登录前隐藏；网页静态代码仍可能被下载查看，但未经认证的访问者无法读取云端学习数据，RLS 也会阻止其读取其他账号的数据。若需要连静态页面本身也无法被未授权访问，应在部署层再加 Cloudflare Access 等访问代理。
