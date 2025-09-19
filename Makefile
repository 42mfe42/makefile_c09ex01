NAME = libft.a

CC = cc

CFLAGS = -Wall -Wextra -Werror -I $(MY_INCL_DIR)

MY_SOURCE = ft_putchar.c \
			ft_swap.c \
			ft_putstr.c \
			ft_strlen.c \
			ft_strcmp.c

MY_INCLUDE = ft.h

MY_SRCS_DIR = ./srcs/

MY_INCL_DIR = ./includes/

# addprefix will attach prefixes to all elements in the list of elements :$(addprefix prefix, list)
SRCS = $(addprefix $(MY_SRCS_DIR), $(MY_SOURCE))
INCL = $(addprefix $(MY_INCL_DIR), $(MY_INCLUDE))
#substitution, not a compile command (cannot use whitespace), declares what do build, those are target(.o)
OBJS = $(SRCS:.c =.o)

all: $(NAME)

# r put the .o files into libft.a (replace if already present)
# c create libft.a if it doesn’t exist yet
# s generate the symbol table so the linker can find functions in the library efficiently
$(NAME): $(OBJS)
	ar rcs $(NAME) $(OBJS)

# tells how to create any .o from .c
# $<  means  .c file (single prerequisite)
# $@   means  .o file (target) both one at a time
%.o:	%.c
	$(CC) $(CFLAGS) -c $< -o $@

# -f means force, doesn't prompt id the file exists, ignores error if doesnt
clean:
	rm -f $(OBJS)

fclean: clean
	rm -f $(NAME)

re:	fclean all

.PHONY: all clean fclean re


# any_rules:
# 	echo "I'm running this rule"


# //stackoverflow:
# SOURCES := $(wildcard *.cpp */*.cpp)
# subdirs := $(wildcard */)
# sources := $(wildcard $(addsuffix *.cpp,$(subdirs)))
# objects := $(patsubst %.cpp,%.o,$(sources))

# $(objects) : %.o : %.cpp

# @ supress the printing the commands

# • Create the Makefile that will compile a library libft.a.
# • Your Makefile should print all the commands it’s running.
# • Your Makefile should not run any unnecessary commands.
# • The Makefile will get its source files from the "srcs" directory.
# • These files will be: ft_putchar.c, ft_swap.c, ft_putstr.c, ft_strlen.c, ft_strcmp.c.
# • The Makefile will get its header files from the "includes" directory.
# • These files will be: ft.h.
# • It should compile the .c files with cc and with -Wall -Wextra -Werror flags in
# that order.
# • The lib should be at the root of the exercise.
# • .o files should be near their corresponding .c files.
# • The Makefile should also implement the following rules: clean, fclean, re, all,
# and of course libft.a.
# • Running just make should be equivalent to make all.
# • The all rule should be equivalent to make libft.a.
# • The clean rule should remove all the temporary generated files.
# 8
# C Piscine C 09
# • The fclean rule should be like a make clean, plus removing all the binaries gen-
# erated with make all.
# • The re rule should be like a make fclean followed by make all.
# • Your Makefile should not compile any file unnecessarily.
# • We’ll only fetch your Makefile and test it with our files.