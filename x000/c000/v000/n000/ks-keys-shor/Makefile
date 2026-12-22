CFLAGS = -Wall -Wextra -O2
BIN = $(HOME)/.local/bin

all: $(BIN)/ks-keys-shor

$(BIN)/ks-keys-shor: ru-keys-shor.c ut-keys-func.c ut-keys-func.h
	$(CC) $(CFLAGS) -o $@ ru-keys-shor.c ut-keys-func.c -lX11 -lXi -lXtst

