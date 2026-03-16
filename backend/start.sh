#!/bin/bash

# ============================================
# Azathoth Website Backend 启动脚本
# 用法: bash start.sh
# ============================================

# JRE 路径，按需修改
JAVA_HOME="/usr/lib/jvm/java-25"

# JVM 参数
JVM_OPTS="-Xms512m -Xmx1024m \
  --enable-native-access=ALL-UNNAMED \
  --add-opens java.base/sun.nio.ch=ALL-UNNAMED \
  --add-opens java.base/java.lang=ALL-UNNAMED \
  --add-opens java.base/java.lang.reflect=ALL-UNNAMED \
  --add-opens java.base/java.io=ALL-UNNAMED \
  --add-opens java.base/java.nio=ALL-UNNAMED \
  --add-opens java.base/java.util=ALL-UNNAMED \
  --add-opens java.base/sun.security.ssl=ALL-UNNAMED \
  --add-opens java.base/jdk.internal.misc=ALL-UNNAMED \
  -Dio.netty.tryReflectionSetAccessible=true \
  --illegal-access=permit"

# JAR 文件名
JAR_NAME="azathoth-website-backend.jar"

# 服务端口
export PORT=8083

# ============================================

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
JAR_PATH="$SCRIPT_DIR/$JAR_NAME"
JAVA_BIN="$JAVA_HOME/bin/java"

if [ ! -f "$JAVA_BIN" ]; then
    echo "[ERROR] 找不到 java: $JAVA_BIN"
    echo "请修改脚本顶部的 JAVA_HOME 变量"
    exit 1
fi

if [ ! -f "$JAR_PATH" ]; then
    echo "[ERROR] 找不到 JAR: $JAR_PATH"
    echo "请先执行 ./gradlew buildFatJar"
    exit 1
fi

# 自动杀掉占用端口的旧进程
OLD_PID=$(lsof -ti :$PORT 2>/dev/null)
if [ -n "$OLD_PID" ]; then
    echo "[INFO] 端口 $PORT 被占用 (PID: $OLD_PID)，正在终止..."
    kill -9 $OLD_PID
    sleep 1
fi

echo "[INFO] JAVA: $JAVA_BIN"
echo "[INFO] JAR:  $JAR_PATH"
echo "[INFO] JVM:  $JVM_OPTS"
echo "[INFO] 启动中..."

exec "$JAVA_BIN" $JVM_OPTS -jar "$JAR_PATH"
