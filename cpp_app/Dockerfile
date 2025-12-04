FROM ubuntu:24.04

RUN apt-get update &&\
    apt-get install -y g++ gdb ffmpeg &&\
    apt-get clean

WORKDIR /app

COPY main.cpp .

RUN g++ -g -o main main.cpp

CMD ["./main"]