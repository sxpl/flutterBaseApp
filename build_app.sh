#!/bin/bash

# ==============================================================
# Flutter 跨平台打包脚本
# 功能: 自动执行Flutter Android/iOS应用打包，并按指定规则重命名输出文件
# 重命名规则:
#   Android: 应用名称_版本号+构建号_月日时分.apk
#   iOS: 应用名称_版本号+构建号_月日时分.ipa
# ==============================================================
# 使用方法:
#   ./build_app.sh android     # 打包Android
#   ./build_app.sh ios         # 打包iOS
#   ./build_app.sh all         # 打包Android和iOS
#   ./build_app.sh             # 显示帮助
# ==============================================================

set -e

# ========== 颜色输出函数 ==========
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

print_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
print_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
print_error() { echo -e "${RED}[ERROR]${NC} $1"; }
print_step() { echo -e "${PURPLE}[STEP]${NC} $1"; }
print_header() { echo -e "${CYAN}$1${NC}"; }

# ========== 初始化变量 ==========
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLATFORM=""
FLAVOR="dev"
BUILD_NUMBER=""
MAIN_TARGET="lib/main.dart"
OUTPUT_DIR="build/outputs"
TIMESTAMP=$(date "+%m%d%H%M")

# ========== 解析参数 ==========
parse_args() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            android|ios|all|clean|help)
                PLATFORM="$1"
                shift
                ;;
            --flavor)
                FLAVOR="$2"
                shift 2
                ;;
            --target)
                MAIN_TARGET="$2"
                shift 2
                ;;
            --build-number)
                BUILD_NUMBER="$2"
                shift 2
                ;;
            *)
                print_error "未知参数: $1"
                exit 1
                ;;
        esac
    done
}

# ========== 检查环境 ==========
check_environment() {
    print_step "检查环境配置..."

    if ! command -v flutter &> /dev/null; then
        print_error "Flutter未安装"
        exit 1
    fi

    cd "$PROJECT_ROOT"

    if [ ! -f "pubspec.yaml" ]; then
        print_error "不在Flutter项目目录"
        exit 1
    fi

    # 读取应用信息
    APP_NAME=$(grep "^name:" pubspec.yaml | sed 's/name: //' | tr -d ' ')
    VERSION_INFO=$(grep "^version:" pubspec.yaml | sed 's/version: //' | tr -d ' ')
    VERSION_NUMBER=$(echo "$VERSION_INFO" | cut -d'+' -f1)
    BUILD_NUMBER=${BUILD_NUMBER:-$(echo "$VERSION_INFO" | cut -d'+' -f2)}
    BUILD_NUMBER=${BUILD_NUMBER:-1}

    print_info "应用: $APP_NAME"
    print_info "版本: $VERSION_NUMBER+$BUILD_NUMBER"
    print_info "时间戳: $TIMESTAMP"
}

# ========== 清理项目 ==========
clean_project() {
    print_step "清理项目..."
    flutter clean
    rm -rf "$OUTPUT_DIR" 2>/dev/null || true
    print_success "清理完成"
}

# ========== Android打包函数 ==========
build_android() {
    print_header "🤖 开始Android打包..."

    # 生成APK文件名
    APK_NAME="${APP_NAME}_${VERSION_NUMBER}+${BUILD_NUMBER}_${TIMESTAMP}.apk"
    if [ "$FLAVOR" != "dev" ]; then
        APK_NAME="${APP_NAME}_${FLAVOR}_${VERSION_NUMBER}+${BUILD_NUMBER}_${TIMESTAMP}.apk"
    fi
    APK_PATH="$OUTPUT_DIR/android/$APK_NAME"

    print_info "目标APK: $APK_NAME"

    # 执行构建
    print_step "构建Android APK..."
    flutter build apk \
        --release \
        --flavor "$FLAVOR" \
        --target "$MAIN_TARGET" \
        --build-number="$BUILD_NUMBER"

    # 检查APK
    APK_SOURCE_PATH="build/app/outputs/flutter-apk/app-${FLAVOR}-release.apk"
    if [ ! -f "$APK_SOURCE_PATH" ]; then
        print_error "APK未找到: $APK_SOURCE_PATH"
        exit 1
    fi

    # 复制到输出目录
    mkdir -p "$(dirname "$APK_PATH")"
    cp "$APK_SOURCE_PATH" "$APK_PATH"

    print_success "✅ Android APK构建成功!"
    print_info "📱 位置: $APK_PATH"
    print_info "📏 大小: $(du -h "$APK_PATH" | cut -f1)"
}

# ========== iOS打包函数（简化版） ==========
build_ios() {
    print_header "🍎 开始iOS打包..."

    # 检查环境
    if [ "$(uname)" != "Darwin" ]; then
        print_error "iOS构建需要macOS"
        exit 1
    fi

    # 生成IPA文件名
    IPA_NAME="${APP_NAME}_${VERSION_NUMBER}+${BUILD_NUMBER}_${TIMESTAMP}.ipa"
    IPA_PATH="$OUTPUT_DIR/ios/$IPA_NAME"

    print_info "目标IPA: $IPA_NAME"

    # 清理
    if [ -d "build/ios" ]; then
        rm -rf build/ios/archive build/ios/iphoneos build/ios/export build/ios/Runner.ipa
    fi

    # 方案1: 直接构建.app然后导出为IPA（这是成功的方案）
    print_step "方案1: 构建iOS应用..."
    flutter build ios --release --no-codesign \
        --target "$MAIN_TARGET" \
        --build-number="$BUILD_NUMBER" \
        --verbose 2>&1 | tee /tmp/flutter_ios.log

    # 查找.app文件
    APP_PATH=$(find build/ios -name "*.app" -type d 2>/dev/null | head -1)

    if [ ! -d "$APP_PATH" ]; then
        print_error "未找到.app文件"
        exit 1
    fi

    print_success "✅ .app构建成功: $(basename "$APP_PATH")"

    # 导出为IPA
    export_app_to_ipa "$APP_PATH"

    # 最终验证
    if [ -f "$IPA_PATH" ]; then
        print_success "🎉 iOS IPA构建完成!"
        print_info "📱 位置: $IPA_PATH"
        print_info "📏 大小: $(du -h "$IPA_PATH" | cut -f1)"
    else
        print_error "❌ IPA生成失败"
        exit 1
    fi
}

# ========== 导出.app为.ipa ==========
export_app_to_ipa() {
    local app_path="$1"
    local app_name=$(basename "$app_path" .app)

    print_step "导出 $app_name.app 为 IPA..."

    # 创建临时目录
    TEMP_DIR=$(mktemp -d)
    mkdir -p "$TEMP_DIR/Payload"

    # 复制.app文件
    cp -R "$app_path" "$TEMP_DIR/Payload/"

    # 创建IPA
    cd "$TEMP_DIR"
    zip -qr "Runner.ipa" Payload

    # 移动IPA到项目目录
    mv "Runner.ipa" "$PROJECT_ROOT/build/ios/"

    cd "$PROJECT_ROOT"

    # 清理临时目录
    rm -rf "$TEMP_DIR"

    # 检查IPA是否创建
    local source_ipa="build/ios/Runner.ipa"
    if [ ! -f "$source_ipa" ]; then
        print_error "IPA创建失败"
        return 1
    fi

    print_success "✅ IPA创建成功: $source_ipa"

    # 复制到输出目录
    mkdir -p "$(dirname "$IPA_PATH")"
    cp "$source_ipa" "$IPA_PATH"

    if [ -f "$IPA_PATH" ]; then
        print_success "✅ IPA已保存到: $IPA_PATH"
        return 0
    else
        print_error "❌ IPA复制失败"
        return 1
    fi
}

# ========== 打开输出目录 ==========
open_output_directory() {
    print_step "打开输出目录..."

    if [ -d "$OUTPUT_DIR" ]; then
        # 显示文件列表
        echo ""
        echo "📁 输出目录内容:"
        echo "========================"

        if [ -d "$OUTPUT_DIR/android" ]; then
            echo "📱 Android APKs:"
            find "$OUTPUT_DIR/android" -name "*.apk" 2>/dev/null | xargs ls -lh 2>/dev/null || echo "  暂无文件"
            echo ""
        fi

        if [ -d "$OUTPUT_DIR/ios" ]; then
            echo "🍎 iOS IPAs:"
            find "$OUTPUT_DIR/ios" -name "*.ipa" 2>/dev/null | xargs ls -lh 2>/dev/null || echo "  暂无文件"
            echo ""
        fi

        # 打开目录（macOS）
        if [ "$(uname)" = "Darwin" ]; then
            open "$OUTPUT_DIR"
        fi
    else
        print_warning "输出目录不存在"
    fi
}

# ========== 主函数 ==========
main() {
    print_header "🚀 Flutter 打包脚本"
    echo "========================================"

    parse_args "$@"

    if [ -z "$PLATFORM" ]; then
        echo "使用方法: $0 [android|ios|all|clean]"
        echo "示例: $0 android --flavor prod"
        exit 0
    fi

    case "$PLATFORM" in
        "clean")
            clean_project
            exit 0
            ;;
        "help")
            echo "帮助信息..."
            exit 0
            ;;
    esac

    check_environment
    clean_project

    case "$PLATFORM" in
        "android")
            build_android
            ;;
        "ios")
            build_ios
            ;;
        "all")
            build_android
            echo ""
            build_ios
            ;;
    esac

    open_output_directory

    print_header "✨ 打包完成! ✨"
    echo ""
    print_info "📊 构建摘要:"
    print_info "  应用: $APP_NAME"
    print_info "  版本: $VERSION_NUMBER+$BUILD_NUMBER"
    print_info "  时间: $(date)"
    echo ""
}

main "$@"