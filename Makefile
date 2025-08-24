CFLAGS := -Wall -Wextra
LINKFLAGS := -no-pie
CXX := g++
RM := rm -f
target := holamundo
objs := holamundo.o

#PHONY se utiliza para nombrar a los objetivos que no producen archivos
.PHONY = all clean say_hello

all: $(target)

deps := $(patsubst %.o,%.d,$(objs))
-include $(deps)
DEPFLAGS = -MMD -MF $(@:.o=.d)

$(target): $(objs)
	@echo "Linking and producing the ${target} application"
	@$(CXX) $(LINKFLAGS) -o $@ $^

%.o: %.c
	@echo "Compiling the ${<} file"
	@$(CXX $(CFLAGS) -c $< $(DEPFLAGS)

clean:
	@echo "Removing everything but the source files"
	@${RM} $(target) $(objs) $(deps)

say_hello:
	@echo "Hello World"
