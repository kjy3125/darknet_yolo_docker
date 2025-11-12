# Darknet + YOLOv3 실행 환경 만들기
FROM ubuntu:20.04

# ----------------------------
# tzdata 입력창 방지 (자동 설정)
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
# Darknet 소스 빌드
# ----------------------------
RUN git clone https://github.com/pjreddie/darknet . && make

# ----------------------------
# YOLOv3 가중치 다운로드
# ----------------------------
RUN wget https://pjreddie.com/media/files/yolov3.weights

# ----------------------------
# 컨테이너 실행 시 YOLOv3 자동 실행
# ----------------------------
COPY run_yolo.sh /app/run_yolo.sh
RUN chmod +x /app/run_yolo.sh

ENTRYPOINT ["/app/run_yolo.sh"]
