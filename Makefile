CC = gcc

CFLAGS = -Wall

SRCS = main.c isOdd.c
OBJS = main.o isOdd.o

TARGET = isOdd

all: $(TARGET)

$(TARGET): main.o isOdd.o
	$(CC) main.o isOdd.o -o $(TARGET)

main.o: main.c isOdd.h
	$(CC) $(CFLAGS) -c main.c

isOdd.o: isOdd.c isOdd.h
	$(CC) $(CFLAGS) -c isOdd.c

clean:
	rm -f *.o $(TARGET)