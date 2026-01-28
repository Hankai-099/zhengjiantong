// 引入依赖
const express = require('express');
const cors = require('cors');
const swaggerJsdoc = require('swagger-jsdoc');
const swaggerUi = require('swagger-ui-express');

// 初始化服务
const app = express();
const port = 3000;

// 跨域配置
app.use(cors());
app.use(express.json());

// Swagger配置
const swaggerOptions = {
  definition: {
    openapi: '3.0.0',
    info: {
      title: '证件通-后端接口文档',
      version: '1.0.0',
      description: '微信小程序证件通后端接口'
    },
    servers: [{ url: 'http://localhost:3000', description: '本地开发环境' }]
  },
  apis: ['./app.js']
};
const swaggerDocs = swaggerJsdoc(swaggerOptions);
app.use('/api-docs', swaggerUi.serve, swaggerUi.setup(swaggerDocs));

// 健康检查接口
/**
 * @swagger
 * /health:
 *   get:
 *     summary: 服务健康检查
 *     description: 测试后端是否正常运行
 *     responses:
 *       200:
 *         description: 服务正常
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 status: {type: string, example: success}
 *                 msg: {type: string, example: 后端服务正常运行}
 *                 time: {type: string, example: 2026/1/26 22:00:00}
 */
app.get('/health', (req, res) => {
  res.json({
    status: 'success',
    msg: '后端服务正常运行',
    time: new Date().toLocaleString()
  });
});

// 启动服务
app.listen(port, () => {
  console.log('✅ 后端服务启动成功：http://localhost:3000');
  console.log('📚 Swagger文档地址：http://localhost:3000/api-docs');
});
