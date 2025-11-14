# =====================================================
# Darknet + YOLOv3 자동 실행 환경 (URL 입력 지원)
# =====================================================
FROM ubuntu:20.04

# ----------------------------
# 환경 설정 (타임존, 비대화 모드)
# ----------------------------
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Seoul

# ----------------------------
# 필수 패키지 설치
# ----------------------------
RUN apt-get update && apt-get install -y \
    git wget build-essential libopencv-dev python3 python3-pip tzdata && \
    apt-get clean

# ----------------------------
# 작업 디렉토리
# ----------------------------
WORKDIR /app

# ----------------------------
# Darknet 설치
# ----------------------------
RUN git clone https://github.com/pjreddie/darknet . && make

# ----------------------------
# YOLOv3 가중치 다운로드
# ----------------------------
RUN wget https://pjreddie.com/media/files/yolov3.weights

# ----------------------------
# ENTRYPOINT 스크립트 통합
# ----------------------------
ENTRYPOINT ["/bin/bash", "-c", "\
URL=$1; \
if [ -z \"$URL\" ]; then \
  echo 'No image URL provided. Using default dog.jpg'; \
  ./darknet detect cfg/yolov3.cfg yolov3.weights data/dog.jpg; \
else \
  echo 'Downloading image from: '$URL; \
  wget -O input.jpg \"$URL\" >/dev/null 2>&1; \
  ./darknet detect cfg/yolov3.cfg yolov3.weights input.jpg; \
fi","--"]
