#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Zachary 的本地服务与核心控制入口。
"""
import sys
import argparse
from pathlib import Path


def main():
    print("==================================================")
    print("Zachary 的本地服务已启动，一切正常...")
    print("==================================================")

    parser = argparse.ArgumentParser(
        description="Zachary 的本地服务控制台",
        formatter_class=argparse.RawTextHelpFormatter
    )
    parser.add_argument(
        "--version", action="store_true", help="查看当前版本"
    )
    
    args = parser.parse_args()
    if args.version:
        print("版本: 1.0.0")
        return 0

    print("请输入有效的命令或参数。输入 --help 查看使用帮助。")
    return 0


if __name__ == "__main__":
    sys.exit(main())
