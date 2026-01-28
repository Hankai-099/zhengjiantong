-- =========================================================
-- seed_示例数据.sql
-- =========================================================
INSERT INTO orgs (id, name, type, status, org_kind, org_level, parent_org_id, org_code)
VALUES
(1, 'XX大学', 'issuer', 'active', 'school', 1, NULL, 'XXU'),
(2, '计算机学院', 'issuer', 'active', 'college', 2, 1, 'CS'),
(3, '2023级1班', 'issuer', 'active', 'class', 4, 2, 'CS23A'),
(4, '教务办', 'issuer', 'active', 'office', 2, 1, 'JW'),
(5, '社团联合会', 'issuer', 'active', 'club', 3, 1, 'CLUB');

INSERT INTO org_departments (org_id, name, dept_code, dept_kind, status)
VALUES
(2, '学院学生工作办公室', 'XGB', 'office_division', 'active'),
(4, '考试中心', 'KSZX', 'office_division', 'active'),
(5, '主席团', 'ZXT', 'office_division', 'active');

INSERT INTO users (id, org_id, name, mobile, email, status)
VALUES
(1001, 2, '学院管理员A', '13800000001', 'admin_cs@xxu.edu.cn', 'active');

INSERT INTO user_roles (org_id, user_id, role)
VALUES
(2, 1001, 'issuer_admin'),
(2, 1001, 'seal_admin');
