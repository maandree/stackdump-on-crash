.POSIX:

CONFIGFILE = config.mk
include $(CONFIGFILE)

OBJ =\
	stackdump-on-crash.o

all: stackdump-on-crash

.c.o:
	$(CC) -c -o $@ $< $(CFLAGS) $(CPPFLAGS)

stackdump-on-crash: $(OBJ)
	$(CC) -o $@ $(OBJ) $(LDFLAGS)

clean:
	-rm -f -- *.o *.su stackdump-on-crash

.SUFFIXES:
.SUFFIXES: .o .c

.PHONY: all clean
