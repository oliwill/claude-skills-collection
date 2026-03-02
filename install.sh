#!/bin/bash
# Claude Skills 一键安装脚本
# 支持: 全部安装、分类安装、单技能安装

set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 配置
REPO_URL="https://github.com/your-username/claude-skills-collection.git"
CLAUDE_SKILLS_DIR="${HOME}/.claude/skills"
TEMP_DIR=$(mktemp -d)

# 打印带颜色的消息
print_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
print_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
print_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# 检查依赖
check_dependencies() {
    print_info "检查依赖..."
    if ! command -v git &> /dev/null; then
        print_error "未安装 git，请先安装: brew install git"
        exit 1
    fi
    if ! command -v rsync &> /dev/null; then
        print_error "未安装 rsync，请先安装"
        exit 1
    fi
    print_success "依赖检查通过"
}

# 显示菜单
show_menu() {
    echo ""
    echo "=========================================="
    echo "     Claude Skills 安装向导"
    echo "=========================================="
    echo "1) 全部安装 (所有 38+ 技能)"
    echo "2) 基础工具 (xlsx, pdf, docx, pptx)"
    echo "3) 数据分析 (csv-data-summarizer, postgres)"
    echo "4) 内容创作 (canvas-design, imagen, frontend-design)"
    echo "5) 开发工具 (git-pushing, mcp-builder, skill-creator)"
    echo "6) 研究学习 (notebooklm, tapestry, ship-learn-next)"
    echo "7) 选择性安装 (按需选择)"
    echo "8) 列出所有可用技能"
    echo "0) 退出"
    echo "=========================================="
}

# 获取所有可用技能
list_all_skills() {
    echo ""
    echo "所有可用技能:"
    echo "-------------"
    find skills -maxdepth 1 -type d ! -name skills | sort | while read dir; do
        skill_name=$(basename "$dir")
        if [ -f "$dir/SKILL.md" ]; then
            echo "  ✓ $skill_name"
        fi
    done
}

# 安装全部
install_all() {
    print_info "开始安装所有技能..."
    rsync -av --progress "$TEMP_DIR/skills/" "$CLAUDE_SKILLS_DIR/" --exclude='.git'
    print_success "所有技能安装完成！"
}

# 按分类安装
install_category() {
    local category=$1
    print_info "安装分类: $category"

    case $category in
        "基础工具")
            install_skills "xlsx pdf docx pptx"
            ;;
        "数据分析")
            install_skills "csv-data-summarizer postgres"
            ;;
        "内容创作")
            install_skills "canvas-design imagen frontend-design"
            ;;
        "开发工具")
            install_skills "git-pushing mcp-builder skill-creator"
            ;;
        "研究学习")
            install_skills "notebooklm tapestry ship-learn-next"
            ;;
    esac
}

# 安装指定技能
install_skills() {
    local skills=$1
    for skill in $skills; do
        if [ -d "$TEMP_DIR/skills/$skill" ]; then
            print_info "安装: $skill"
            rsync -av "$TEMP_DIR/skills/$skill/" "$CLAUDE_SKILLS_DIR/$skill/" --delete
            print_success "$skill 安装完成"
        else
            print_warning "技能 $skill 不存在，跳过"
        fi
    done
}

# 选择性安装
install_selective() {
    echo ""
    echo "可用技能列表:"
    skills=($(find "$TEMP_DIR/skills" -maxdepth 1 -type d ! -name skills | sort))
    for i in "${!skills[@]}"; do
        skill_name=$(basename "${skills[$i]}")
        echo "  $((i+1))) $skill_name"
    done

    echo ""
    read -p "输入技能编号 (用空格分隔多个): " selections

    for num in $selections; do
        if [[ $num =~ ^[0-9]+$ ]] && [ $num -gt 0 ] && [ $num -le ${#skills[@]} ]; then
            skill_dir="${skills[$((num-1))]}"
            skill_name=$(basename "$skill_dir")
            print_info "安装: $skill_name"
            rsync -av "$skill_dir/" "$CLAUDE_SKILLS_DIR/$skill_name/" --delete
            print_success "$skill_name 安装完成"
        fi
    done
}

# 清理
cleanup() {
    rm -rf "$TEMP_DIR"
}

# 主流程
main() {
    trap cleanup EXIT

    # 克隆或更新仓库
    print_info "获取最新技能包..."
    if [ -d "$TEMP_DIR/skills" ]; then
        cd "$TEMP_DIR/skills"
        git pull origin main 2>/dev/null || git clone --depth 1 "$REPO_URL" "$TEMP_DIR/repo"
        mv "$TEMP_DIR/repo/skills" "$TEMP_DIR/"
    else
        git clone --depth 1 "$REPO_URL" "$TEMP_DIR/repo"
        mv "$TEMP_DIR/repo/skills" "$TEMP_DIR/"
    fi

    # 主菜单
    while true; do
        show_menu
        read -p "请选择 [0-8]: " choice

        case $choice in
            1) install_all; break ;;
            2) install_category "基础工具"; break ;;
            3) install_category "数据分析"; break ;;
            4) install_category "内容创作"; break ;;
            5) install_category "开发工具"; break ;;
            6) install_category "研究学习"; break ;;
            7) install_selective; break ;;
            8) list_all_skills; ;;
            0) print_info "取消安装"; exit 0 ;;
            *) print_error "无效选择，请重试" ;;
        esac
    done

    echo ""
    print_success "安装完成！重启 Claude Code 以使用新技能。"
    echo ""
    echo "已安装技能:"
    ls -1 "$CLAUDE_SKILLS_DIR" | wc -l | xargs echo "  总数:"
}

# 脚本入口
if [ "${BASH_SOURCE[0]}" == "${0}" ]; then
    check_dependencies
    main "$@"
fi
