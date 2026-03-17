# 使用 Node.js 24 LTS 镜像作为基础
FROM node:24

# 全局安装 openclaw 应用程序
RUN npm install -g openclaw

# 设置工作目录
WORKDIR /app

# 定义容器启动时执行的命令，并确保容器在后台启动后保持运行
CMD openclaw gateway run && tail -f /dev/null
