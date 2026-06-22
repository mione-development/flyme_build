#!/bin/bash

# ==========================================
# 1. 处理开机动画 (Bootanimation)
# 目标尺寸: 134x788
# ==========================================
echo "开始处理 Bootanimation..."
mkdir -p bootanimation_480x854/loop1
mkdir -p bootanimation_480x854/loop2

# 转换 loop1
for f in bootanimation_1080x1920/loop1/*.png; do
    # 强制宽度 134，高度等比缩放
    ffmpeg -loglevel error -i "$f" -vf "scale=-1:493" "bootanimation_480x854/loop1/$(basename "$f")"
done

# 转换 loop2
for f in bootanimation_1080x1920/loop2/*.png; do
    ffmpeg -loglevel error -i "$f" -vf "scale=-1:493" "bootanimation_480x854/loop2/$(basename "$f")"
done

# 生成开机动画的 desc.txt (直接写入新分辨率)
cat <<EOF > bootanimation_480x854/desc.txt
142 493 60
c 1 1 loop1 #000000
c 0 0 loop2 #000000
EOF
echo "Bootanimation 处理完成！"
cd bootanimation_480x854
zip -0 -r ../bootanimation_480x854.zip desc.txt loop1 loop2
cd ..
# ==========================================
# 2. 处理关机动画 (Shutanimation)
# 目标尺寸: 36x36
# ==========================================
echo "开始处理 Shutanimation..."
mkdir -p shutanimation_480x854/loop

# 转换 loop
for f in shutanimation_1080x1920/loop/*.png; do
    # 强制缩放为 44x44 的正方形
    ffmpeg -loglevel error -i "$f" -vf "scale=44:44" "shutanimation_480x854/loop/$(basename "$f")"
done

# 获取原版关机动画的帧率和播放逻辑 (假设原版 desc.txt 存在)
# 这里我们直接覆写分辨率，保留后面的逻辑
cat <<EOF > shutanimation_480x854/desc.txt
44 44 60
c 0 0 loop #000000
EOF
# 注意：如果你的关机 desc 逻辑不是这句，请手动改一下这里

echo "Shutanimation 处理完成！"
cd shutanimation_480x854
zip -0 -r ../shutanimation_480x854.zip desc.txt loop
cd ..
zipinfo -v bootanimation_480x854.zip | rg "compression method" | head
zipinfo -v shutanimation_480x854.zip | rg "compression method" | head
