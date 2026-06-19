NAME		= ircserv
CXX		= c++
CXXFLAGS	= -Wall -Wextra -Werror -std=c++98
INCLUDES	= -I includes

OBJDIR		= obj

SRCS		= main.cpp \
		  srcs/Server.cpp \
		  srcs/Channel.cpp \
		  srcs/ParseBuffer.cpp \
		  srcs/IrcParser.cpp \
		  srcs/IrcMessage.cpp \
		  srcs/CommandValidator.cpp

OBJS		= $(addprefix $(OBJDIR)/, $(SRCS:.cpp=.o))

all:		$(NAME)

$(NAME):	$(OBJS)
		$(CXX) $(CXXFLAGS) $(OBJS) -o $(NAME)

$(OBJDIR)/%.o:	%.cpp
		@mkdir -p $(dir $@)
		$(CXX) $(CXXFLAGS) $(INCLUDES) -c $< -o $@

clean:
		rm -rf $(OBJDIR)

fclean:		clean
		rm -f $(NAME)

re:		fclean all

.PHONY:		all clean fclean re