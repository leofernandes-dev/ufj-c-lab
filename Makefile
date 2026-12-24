CC = gcc
CFLAGS = -Wall -Wextra -g -std=c17
LDLIBS = -lm
BUILD_DIR = build

run:
	@test -n "$(SRC)" || (echo "Use: make run SRC=estruturas-de-dados/listas/lista.c"; exit 1)
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) "$(SRC)" -o "$(BUILD_DIR)/programa" $(LDLIBS)
	./$(BUILD_DIR)/programa

clean:
	rm -rf $(BUILD_DIR)
