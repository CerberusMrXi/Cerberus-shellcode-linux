# Cerberus Shell Makefile
# Author: Sudeepa Wanigarathna

CXX = g++
CXXFLAGS = -std=c++17 -O2 -pthread -fno-stack-protector -z execstack
LDFLAGS = -pthread

TARGET = cerberus
SOURCE = cerberus.cpp

all: $(TARGET)

$(TARGET): $(SOURCE)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SOURCE) $(LDFLAGS)

debug: CXXFLAGS += -g -O0 -DDEBUG
debug: $(TARGET)

release: CXXFLAGS += -O3 -DNDEBUG
release: $(TARGET)

clean:
	rm -f $(TARGET) *.o *.gch

install: $(TARGET)
	@echo "Installing Cerberus Shell..."
	@sudo cp $(TARGET) /usr/local/bin/
	@sudo chmod 755 /usr/local/bin/$(TARGET)
	@sudo mkdir -p /etc/cerberus
	@sudo cp config.yaml /etc/cerberus/ 2>/dev/null || true
	@echo "Installation complete!"

uninstall:
	@echo "Uninstalling Cerberus Shell..."
	@sudo rm -f /usr/local/bin/$(TARGET)
	@sudo rm -rf /etc/cerberus
	@echo "Uninstallation complete!"

test: $(TARGET)
	@echo "Testing Cerberus Shell..."
	@./$(TARGET) --ip 127.0.0.1 --port 4444 --dry-run --verbose

help:
	@echo "Cerberus Shell Makefile"
	@echo "  make         - Build release version"
	@echo "  make debug   - Build debug version"
	@echo "  make release - Build optimized release"
	@echo "  make clean   - Remove build files"
	@echo "  make install - Install system-wide"
	@echo "  make uninstall - Remove from system"
	@echo "  make test    - Run dry-run test"

.PHONY: all debug release clean install uninstall test help
