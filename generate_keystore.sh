#!/bin/bash
# ===================================================================
# Android 签名文件生成脚本
# 功能: 生成开发和生产的签名文件
# 使用方法: ./generate_keystore.sh [dev|prod]
# ===================================================================
# 配置参数
KEYSTORE_PATH="android/app/key/myApp.jks"
KEY_ALIAS="myApp"
KEY_PASSWORD="myApp@2026"
STORE_PASSWORD="myApp@2026"
VALIDITY_DAYS=10000

echo "生成 Android 签名文件..."
echo "密钥库路径: $KEYSTORE_PATH"
echo "密钥别名: $KEY_ALIAS"

# 检查是否已存在
if [ -f "$KEYSTORE_PATH" ]; then
    echo "警告: 签名文件已存在!"
    read -p "是否覆盖? (y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "取消操作"
        exit 1
    fi
fi

# 生成 keystore
keytool -genkey -v \
    -keystore "$KEYSTORE_PATH" \
    -alias "$KEY_ALIAS" \
    -keyalg RSA \
    -keysize 2048 \
    -validity $VALIDITY_DAYS \
    -storepass "$STORE_PASSWORD" \
    -keypass "$KEY_PASSWORD" \
    -dname "CN=, OU=, O=, L=, S=, C=CN"

echo "签名文件生成完成!"
echo "位置: $KEYSTORE_PATH"

# 生成 key.properties
cat > android/key.properties << EOF
storePassword=$STORE_PASSWORD
keyPassword=$KEY_PASSWORD
keyAlias=$KEY_ALIAS
storeFile=myApp.jks
EOF

echo "key.properties 已生成"