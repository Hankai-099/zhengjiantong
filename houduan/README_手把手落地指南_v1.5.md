# 证书通 v1.5 开箱即用开发包（手把手）
日期：2026-01-24

目标：让**技术小白**也能从 0 跑通闭环：启动基础服务 → 导入建表SQL → 插入示例数据 → 启动后端 → Postman/curl 联调 → 接小程序/Web。

## 1) 一键启动基础服务
```bash
docker compose up -d
```
- Adminer：http://127.0.0.1:8080
- MinIO 控制台：http://127.0.0.1:9001

## 2) 导入建表SQL + 示例数据
在 Adminer 里执行：
1) 先执行你生成的建表SQL（v1.4）：`证书通_数据库建表_v1.4_全中文注释_发证主体完善.sql`
2) 再执行本目录：`seed_示例数据.sql`

## 3) MinIO 建桶
在 MinIO 里创建 bucket：`cert-files`（Private）

## 4) 后端最小启动（示例：NestJS）
```bash
cd server
cp ../.env.example ./.env
npm i
npm run start:dev
```
访问：`GET http://127.0.0.1:3000/health`

## 5) 联调（用 Postman / curl）
- Postman：导入 `postman_collection_证书通_v1.5.json`
- curl：执行 `./curl_联调命令集合.sh`

## 6) 最短闭环顺序（务必照做）
Day1：health + DB/Redis/MinIO 跑起来  
Day2：管理员2FA登录（短信+邮件，先mock）+ RBAC + org隔离  
Day3：组织/部门CRUD（学校/学院/教务办/社团/班级）  
Day4：模板CRUD（先固定模板）+ 编码规则 + 单发证书（生成PDF+token）  
Day5：verify验签 + 小程序“我的证书/下载/扫码验证”  
Day6-7：公章+用印+盖章worker  
Day8-10：批量导入导出（xlsx/csv）+ 失败报告 + 重试失败

## 7) 本包附带的“直接可用”文件
- docker-compose.yml：MySQL/Redis/MinIO/Adminer
- .env.example：环境变量模板（新手照填）
- seed_示例数据.sql：学校->学院->班级/教务办/社团 示例
- 导入模板_证书批量发放_示例.xlsx / .csv：批量导入样例
- template_layout_json_示例.json：模板布局样例（HTML->PDF或PDF绘制用）
- seal_positions_json_示例.json：盖章坐标样例
- nginx_反代示例.conf：上线反代示例
