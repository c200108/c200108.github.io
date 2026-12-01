#!/bin/sh
# EdgeOne Pages 构建脚本：主站文件 + blog 仓库合并到 dist/
# GitHub Pages 会自动把 blog 仓库挂在 /blog/，EdgeOne 不会，所以在这里手动合并。
set -e
rm -rf dist
mkdir dist
tar --exclude=./.git --exclude=./dist --exclude=./edgeone.json --exclude=./build-edgeone.sh --exclude=./.github --exclude=./.blog-version --exclude=./.gitignore -cf - . | tar -xf - -C dist
git clone --depth 1 https://github.com/c200108/blog.git dist/blog
rm -rf dist/blog/.git
echo "dist 文件数: $(find dist -type f | wc -l)"
