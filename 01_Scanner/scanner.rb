#! /usr/bin/env ruby

TOKEN_TYPES = {:PLUS => '+', :MINUS => '-', :SLASH => '/', :STAR => '*', :INTEGER => 'intlit'}

class Token
  attr_reader :type, :value

  def initialize(type, value)
    @type = type
    @value = value
  end

  def to_s
    str = "Token #{TOKEN_TYPES[@type]}"
    if @type == :INTEGER
      str += ", value #{@value}"
    end
    str
  end
end

class Scanner
  def initialize(filename)
    @source = File.read(filename)
    @position = 0
    @line = 1
  end

  def next_token
    skip_whitespace

    return Token.new(:EOF, nil) if end_of_input?

    char = current_char

    case char
    when '+'
      advance
      Token.new(:PLUS, '+')
    when '-'
      advance
      Token.new(:MINUS, '-')
    when '*'
      advance
      Token.new(:STAR, '*')
    when '/'
      advance
      Token.new(:SLASH, '/')
    else
      if digit?(char)
        scan_integer
      else
        puts "Unrecognised character #{char} on line #{@line}"
        exit(1)
      end
    end
  end

  private

  def scan_integer
    start = @position

    advance while !end_of_input? && digit?(current_char)

    value = @source[start...@position].to_i
    Token.new(:INTEGER, value)
  end

  def skip_whitespace
    advance while !end_of_input? && whitespace?(current_char)
  end

  def advance
    @position += 1
  end

  def current_char
    @source[@position]
  end

  def end_of_input?
    @position >= @source.length
  end

  def digit?(char)
    char >= '0' && char <= '9'
  end

  def whitespace?(char)
    if char == "\n"
      @line += 1
    end
    char.match?(/\s/)
  end
end

if ARGV.first.nil?
  puts "Usage: #{$PROGRAM_NAME} infile"
  exit(1)
end

scanner = Scanner.new(ARGV[0])

loop do
  token = scanner.next_token
  if token.type != :EOF
    puts(token)
  else
    break
  end
end
