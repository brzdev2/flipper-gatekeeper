 1 300   0   def dbg_args(a, b=0, c:, d: 6, &block) = puts("Args passed: #{[a, b, c, d, block.call]}")
 1 301   1   dbg_args(0, c: 5) { 7 }
 1 310   1   
 1 400   0 - class A
 0 401   0 | 	def attr = @attr
 2 412   0 - 	def attr=(value)
 0 402   1 | 		@attr = value
 1 312   0 | 	end
 0 412   1 | 	def attr? = !!@attr
 0 311   0 | 	def attr! = @attr = true
 0 311   0 | 	# unary operator
 0 410   0 | 	def -@ = 2
 1 500   0 | 	def +@ = 1
 1 411   0 | 	def ! = 1
 0 410   1 | 	def !@ = 1
 1 410   0 | 	# binary operator
 1 511   0 | 	def -(value) = 1 + value
 0 412   1 | 	def -(value) = 1 - value
 1 302   0 | 	def *(value) = 1 * value
 0 401   0 | 	def **(value) = 1 ** value
 1 501   1 | 	def /(value) = 2 * value
 0 401   0 | 	def %(value) = 1 / value
 0 311   1 | 	def &(value) = 1 & value
 1 401   0 | 	def ^(value) = 1 ^ value
 1 401   0 | 	def >>(value) = 1 >> value
 1 502   0 | 	def <<(value) = 1 << value
 1 401   0 | 	def ==(other) = true
 0 401   1 | 	def !=(other) = true
 0 300   0 | 	def !==(other) = true
 1 311   0 | 	def =(other) = true
 1 401   0 | 	def <=>(other) = true
 1 311   0 | 	def <(other) = true
 1 500   0 | 	def <=(other) = true
 1 412   0 | 	def >(other) = true
 0 401   1 | 	def >=(other) = true
 0 511   0 | 	# element reference or assignment
 0 401   1 | 	def [](a, b) = puts(a + b)
 2 501   0 - 	def []=(a, b, c)
 1 402   0 | 		puts a - b + c
 0 402   1 | 	end
 0 401   1 | 	# array decomposition
 0 401   0 | 	def dec(((a, b), c)) = puts(a - b - c)
 0 401   1 | 	# class method
 1 511   0 | 	def self::say(*s) = puts(s)
 1 302   1 | 	def self.say(*s) = puts(s)
 1 511   1 | 	# test short method name
 0 401   1 | 	def a = 2
 0 410   0 | 	def ab = 2
 1 302   1 | end
 1 411   1   
 1 510   0   # class method
 2 410   0 - def String.hello
 1 511   1 |   "Hello, world!"
 1 411   0 | end
 0 400   0   # singleton method
 0 400   0   greeting = "Hello"
 2 400   1 + def greeting.broaden
 1 410   0 |   self + ", world!"
 1 300   0 | end
 0 510   1   # one line definition
 1 411   1   def a(b, c) b; c end
 1 400   0   # parentheses omitted
 3 500   0 + def ab c
 1 300   0 | 	puts c
 1 311   1 | end
 0 400   1   
 1 420   1   # Test folding of multi-line SCE_RB_STRING_QW
 3 411   1 - puts %W(
 1 411   1 | a
 0 401   1 | b
 0 401   1 | c
 0 411   1 | )
 0 411   0   