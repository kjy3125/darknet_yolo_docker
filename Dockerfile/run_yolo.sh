#!/bin/bash
# ====================================================
# YOLOv3 실행 스크립트 (URL 입력 + 확실한 이미지 변환)
# ====================================================

URL=$1

# ----------------------------------------
# 1. 입력 이미지 준비
# ----------------------------------------
if [ -z "$URL" ]; then
    echo "[INFO] No image URL provided. Using default sample: data/dog.jpg"
    INPUT_PATH="data/dog.jpg"
else
    echo "[INFO] Downloading image from: $URL"
    wget -O input_raw "$URL" >/dev/null 2>&1

    # 이미지 형식 자동 감지 및 변환 (OpenCV 호환 보장)
    if file input_raw | grep -qiE "JPEG|PNG|image"; then
        mv input_raw input.jpg
    else
        echo "[INFO] Converting downloaded data to JPEG format..."
        apt-get update >/dev/null 2>&1 && apt-get install -y imagemagick >/dev/null 2>&1
        convert input_raw input.jpg
    fi

    INPUT_PATH="input.jpg"
fi

# ----------------------------------------
# 2. YOLOv3 탐지 수행
# ----------------------------------------
echo "[INFO] Running YOLOv3 detection on $INPUT_PATH ..."
./darknet detect cfg/yolov3.cfg yolov3.weights "$INPUT_PATH"

# ----------------------------------------
# 3. 결과 파일 확인
# ----------------------------------------
if [ -f "predictions.jpg" ]; then
    echo "[SUCCESS] Bounding boxes saved as predictions.jpg"
else
    echo "[WARNING] Detection finished, but predictions.jpg was not generated."
fi
