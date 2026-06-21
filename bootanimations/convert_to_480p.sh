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
    ffmpeg -loglevel error -i "$f" -vf "scale=134:-1" "bootanimation_480x854/loop1/$(basename "$f")"
done

# 转换 loop2
for f in bootanimation_1080x1920/loop2/*.png; do
    ffmpeg -loglevel error -i "$f" -vf "scale=134:-1" "bootanimation_480x854/loop2/$(basename "$f")"
done

# 生成开机动画的 desc.txt (直接写入新分辨率)
cat <<EOF > bootanimation_480x854/desc.txt
134 788 60
c 1 1 loop1 #ffffff
c 0 0 loop2 #ffffff
EOF
echo "Bootanimation 处理完成！"

# ==========================================
# 2. 处理关机动画 (Shutanimation)
# 目标尺寸: 36x36
# ==========================================
echo "开始处理 Shutanimation..."
mkdir -p shutanimation_480x854/loop

# 转换 loop
for f in shutanimation_1080x1920/loop/*.jpg; do
    # 强制缩放为 36x36 的正方形
    ffmpeg -loglevel error -i "$f" -vf "scale=36:36" "shutanimation_480x854/loop/$(basename "$f")"
done

# 获取原版关机动画的帧率和播放逻辑 (假设原版 desc.txt 存在)
# 这里我们直接覆写分辨率，保留后面的逻辑
cat <<EOF > shutanimation_480x854/desc.txt
36 36 60
c 0 0 loop
EOF
# 注意：如果你的关机 desc 逻辑不是这句，请手动改一下这里

echo "Shutanimation 处理完成！"
