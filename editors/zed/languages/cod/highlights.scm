(comment) @comment
[(string) (multiline_string)] @string
(type_level_fragment) @string.special
(number) @number
((number) @number.legacy
  (#match? @number.legacy "(u8|u32|u64|f32|f64)$"))
(boolean) @boolean
(null_literal) @constant.builtin
(builtin_type) @type.builtin
(builtin_function) @function
(quantifier) @keyword.declaration.cod
(singleton) @keyword.allocation.cod
(symbol) @variable.special.cod-symbol

; Only color names as types in recognizable syntax positions. Bare calls,
; argument arrows, and module selections do not identify a type.
(identifier) @variable.cod

((identifier "source_location") @function
  . (comment)* . (parenthesized "(" . (comment)* . ")"))

; Only the initial default group can carry a module doclet.
(source_file
  . (comment)* . (multiline_string) @comment.doc
  . (comment)* . (identifier "default")
  . (comment)* . (block))

; Require a declaration on the right and a list boundary on the left;
; a returned literal or initializer remains text.
(source_file
  . (comment)* . (multiline_string) @comment.doc
  . (comment)* . (identifier "default")?
  . (comment)* . (keyword "export")?
  . (comment)* . (keyword "const")?
  . (comment)* . [(keyword ["func" "function" "proc" "procedure" "here" "data" "type" "array" "unit" "region" "symbol" "knowhow"])
                  (identifier ["enum" "handle" "view" "cap" "functor"])
                  ((identifier) . (comment)* . (operator "::") . (comment)* . (identifier "functor"))
                  ((quantifier "∃")? . (comment)* . (bracketed) . (comment)* . (keyword ["func" "proc"]))])

; Match adjacent siblings directly so each closing block can start a new match.
([(block) (delimiter ";")]
  . (comment)* . (multiline_string) @comment.doc
  . (comment)* . (identifier "default")?
  . (comment)* . (keyword "export")?
  . (comment)* . (keyword "const")?
  . (comment)* . [(keyword ["func" "function" "proc" "procedure" "here" "data" "type" "array" "unit" "region" "symbol" "knowhow"])
                  (identifier ["enum" "handle" "view" "cap" "functor"])
                  ((identifier) . (comment)* . (operator "::") . (comment)* . (identifier "functor"))
                  ((quantifier "∃")? . (comment)* . (bracketed) . (comment)* . (keyword ["func" "proc"]))])

; Sum constructors follow the head's `=` or a preceding alternative.
([((keyword "data") . (comment)* . (identifier) . ((comment)* . (bracketed))?
   . (comment)* . (operator "="))
  ((block) . (comment)* . (operator "|"))]
  . (comment)* . (multiline_string) @comment.doc
  . (comment)* . (identifier) . (comment)* . (block))

; Field and enum member documentation starts at a list boundary.
(block
  ["{" (delimiter ",")] . (comment)* . (multiline_string) @comment.doc
  . (comment)* . ((keyword ["const" "val" "ref" "ptr"]) . (comment)*)*
  . [(identifier) (keyword ["val" "ref" "ptr" "const"])] . (comment)* . (delimiter ":"))

(source_file
  (identifier "enum") . (comment)* . (identifier)
  . (comment)* . (delimiter ":") . (comment)* . [(builtin_type) (identifier)]
  . (comment)* . (block
    ["{" (delimiter ",")] . (comment)* . (multiline_string) @comment.doc
    . (comment)* . (identifier)))

; Let a declaration head below override the group reading in `data default {}`.
(source_file
  (identifier "default") @keyword.module.cod
  . (comment)*
  . [(block) (keyword "export")])

; Match exact tokens in the tree before trying sibling branches. Broad text
; predicates here can exhaust Zed's query match limit on a full module.
(source_file
  (keyword ["array" "data" "type" "unit" "knowhow"])
  . (comment)*
  . (identifier) @type.cod)

(source_file
  (keyword "region") . (comment)* . (identifier) @type.cod . (comment)* . (block))

; A qualified functor still declares a type. T::functor() is just a call.
(source_file
  (identifier "functor") @keyword.declaration.cod
  . (comment)* . (identifier) @type.cod . (comment)* . (parenthesized))

((keyword "make") . (comment)* . (singleton) . (comment)* . (identifier) @type.cod)

(source_file
  (identifier "cap") @keyword.declaration.cod
  . (comment)* . (identifier) @type.cod
  . ((comment)* . (identifier "extends") @keyword.declaration.cod
     . (comment)* . (identifier) @type.cod
     . ((comment)* . (delimiter ",") . (comment)* . (identifier) @type.cod)*)?
  . (comment)* . [(block) (delimiter ";")])

((identifier "view") @keyword.declaration.cod . (comment)* . [(keyword "symbol") (symbol)])

; A view head names a type. Reception and formal parameters name a binding.
(source_file
  (identifier "view") @keyword.declaration.cod
  . (comment)* . (identifier) @type.cod
  . ((comment)* . (bracketed (identifier)* @type.cod))?
  . (comment)* . (block))

((identifier "view") @keyword.declaration.cod
  . (comment)* . (identifier)
  . (comment)* . [(operator ":=") (delimiter ":")])

; Neither the directive nor its associativity words are reserved names.
(source_file
  (identifier "infix") @keyword.declaration.cod
  . (comment)* . (identifier ["left" "right" "nonassoc"]) @keyword.declaration.cod
  . (comment)* . (number)
  . (comment)* . (parenthesized "(" . (comment)*
    . [(operator) (operator_run) (pipeline_operator)] . (comment)* . ")"))

; A relation may have only mappings or symbolic operations in its body.
(source_file
  (keyword "knowhow") . (comment)* . (identifier)
  . (comment)* . (bracketed)
  . (comment)* . [((identifier "reduces") @keyword.declaration.cod
                   . (comment)* . (identifier "to") @keyword.declaration.cod)
                  ((identifier "defaults") @keyword.declaration.cod
                   . (comment)* . (identifier "via") @keyword.declaration.cod)]
  . (comment)* . (identifier) @type.cod
  . (comment)* . (bracketed (identifier)* @type.cod))

; Knowhow operations can publish their own names independently of the head.
(source_file
  (keyword "knowhow") . (comment)* . (identifier) . (comment)* . (bracketed)
  . ((comment)* . (identifier "defaults") . (comment)* . (identifier "via")
     . (comment)* . (identifier) . (comment)* . (bracketed))?
  . ((comment)* . [(quantifier "∀") (identifier "forall")] . (comment)* . (bracketed))?
  . (comment)* . (block
    ((multiline_string) @comment.doc . (comment)*)?
    . ((identifier "default") @keyword.module.cod . (comment)*)?
    . (keyword "export")? . (comment)* . (keyword ["func" "proc"])
    . (comment)* . (identifier) @function))

; `enum` is contextual: a declaration head names an enum and its backing type.
(source_file
  (identifier "enum") @keyword.declaration.cod
  . (comment)*
  . (identifier) @type.cod
  . (comment)*
  . (delimiter ":"))

; Numeric defaults and predecessor delegation have distinct heads.
(source_file
  (identifier "default") @keyword.declaration.cod
  . (comment)* . (builtin_type ["Int32" "Int64" "UInt8" "UInt32" "UInt64" "Float32" "Float64"]))

((identifier "default") @keyword.control.cod
  . (comment)* . (identifier)
  . (comment)* . (parenthesized))

((identifier "default") @keyword.control.cod
  . (comment)* . (parenthesized
    "(" . (comment)*
    . [(operator) (operator_run) (pipeline_operator) (keyword "not") (identifier ["and" "or"])
       ((bracketed "[" . "]") . (operator ["<-" "="])?)]
    . (comment)* . ")")
  . (comment)* . (parenthesized))

(source_file
  (identifier "postpon") @keyword.control.cod
  . (comment)* . [(block) (keyword "catch")])

; Both field policies are contextual, including across comments.
(source_file
  (identifier ["reuse" "transfer"]) @keyword.declaration.cod
  . (comment)* . (identifier) @type.cod
  . (comment)* . (block))

; Only the parent list following a declaration head names conformance types.
(source_file
  (keyword ["data" "type"])
  . (comment)* . [(identifier) (builtin_type)]
  . ((comment)* . (bracketed))?
  . (comment)* . (operator "<:")
  . (comment)* . (identifier) @type.cod
  . ((comment)* . (bracketed (identifier)* @type.cod))?
  . ((comment)* . (delimiter ",") . (comment)* . (identifier) @type.cod
     . ((comment)* . (bracketed (identifier)* @type.cod))?)*)

; A product has one storage parent, unlike a cap's list of super-caps.
(source_file
  (keyword "data")
  . (comment)*
  . (identifier) @type.cod
  . (comment)*
  . (identifier "extends") @keyword.declaration.cod
  . (comment)*
  . (identifier) @type.cod
  . (comment)*
  . (block))

; A selector distinguishes named ancestor lookup from a parent constructor.
((keyword "super")
  . (comment)* . (parenthesized
    "(" . (comment)* . (identifier) @type.cod
    . ((comment)* . (bracketed (identifier)* @type.cod))? . (comment)* . ")")
  . (comment)* . [(delimiter ".") (operator "::")])

; Types, knowhow heads and caps qualify with `::`, unlike value receivers.
((identifier) @type.cod
  . ((comment)* . (bracketed (identifier)* @type.cod))?
  . (comment)* . (operator "::"))

([(delimiter ".") (operator "::")]
  . (comment)* . (identifier) @function
  . (comment)* . (parenthesized))

((keyword ["func" "function" "proc" "procedure"])
  . (comment)*
  . [
    ([(identifier) @type.cod (builtin_type)]
      . ((comment)* . (bracketed (identifier)* @type.cod))?)
    (parenthesized
      "(" . (comment)* . (keyword "const")?
      . (comment)* . [(identifier) @type.cod (builtin_type)]
      . ((comment)* . (bracketed (identifier)* @type.cod))?
      . (comment)* . (keyword "in")
      . (comment)* . (identifier) . (comment)* . ")")
  ]
  . (comment)* . (delimiter ".")
  . (comment)* . [(identifier) (symbol) @function (parenthesized)]
  . (comment)* . (parenthesized))

; A `:` target consumes one type argument list, even across comments.
; `q[i]` and `(x:T)[i]` remain ordinary indexed expressions.
((delimiter ":")
  . (comment)*
  . ([(keyword ["const" "ref" "ptr"]) (identifier "raw")] . (comment)*)*
  . (identifier) @type.cod
  . ((comment)* . (bracketed [(identifier) @type.cod (bracketed (identifier) @type.cod)]))?)

(source_file
  (keyword ["data" "array" "type" "knowhow"])
  . (comment)*
  . (identifier)
  . (comment)*
  . (bracketed [(identifier) @type.cod (bracketed (identifier) @type.cod)]))


; Named call arguments can include a placement override, as in here -> there.
((parenthesized) . (comment)* . (keyword "where")
  . (comment)* . (bracketed [(identifier) @type.cod (bracketed (identifier) @type.cod)]))

((builtin_type "Type") . (comment)* . (bracketed
  [(identifier) @type.cod (bracketed (identifier) @type.cod)]))


((bracketed
   "[" . (comment)* . (identifier "arg") @keyword.declaration.cod
   . (comment)* . (identifier) @type.cod . (comment)* . (delimiter ",")
   . (comment)* . (identifier) @type.cod . (comment)* . (operator "->")
   . (comment)* . (identifier) @type.cod)
  . (comment)* . (identifier "action"))

((bracketed
   (keyword "owner") . (comment)* . (identifier "set") @keyword.declaration.cod
   . (comment)* . (identifier) @type.cod)
  . (comment)* . (keyword ["func" "proc"]))


; With two bracket groups, the second names the index domain.
(source_file
  (keyword "array")
  . (comment)* . (identifier)
  . (comment)* . (bracketed)
  . (comment)* . (bracketed [(identifier) @type.cod (bracketed (identifier) @type.cod)]))

(source_file
  (keyword "type")
  . (comment)*
  . (identifier)
  . (comment)*
  . (operator "=")
  . (comment)*
  . (identifier) @type.cod
  . (bracketed [(identifier) @type.cod (bracketed (identifier) @type.cod)])?)

; Both brand declarations name a backing type; `data Name =` remains a sum head.
(source_file
  (keyword ["type" "data"])
  . (comment)* . (identifier)
  . (comment)* . (operator "=:")
  . (comment)* . (identifier) @type.cod)


((keyword ["make" "isa"])
  . (comment)*
  . (identifier) @type.cod
  . (bracketed [(identifier) @type.cod (bracketed (identifier) @type.cod)])?
  (#not-eq? @type.cod "exception")
  (#not-eq? @type.cod "handle")
  (#not-eq? @type.cod "own"))

([(keyword ["func" "function" "proc" "procedure" "here"]) (identifier "functor")]
  . (comment)*
  . ((keyword "symbol") . (comment)*)?
  . ([(identifier) (builtin_type) (parenthesized)] . (comment)*
     . ((bracketed) . (comment)*)? . [(delimiter ".") (operator "::")] . (comment)*)?
  . [(identifier) (keyword ["val" "ref" "ptr" "const"]) (parenthesized) (symbol)]?
  . (comment)*
  . (parenthesized)
  . (comment)*
  . (operator "->")
  . (comment)*
  . ((bracketed (keyword "owner")) . (comment)*)?
  . ((keyword ["ref" "ptr" "val" "const"]) . (comment)*)*
  . (identifier) @type.cod
  . (bracketed [(identifier) @type.cod (bracketed (identifier) @type.cod)])?
  (#not-match? @type.cod "^(own|handle|exception|throws)$"))

([(parenthesized) (identifier) (builtin_type) (bracketed)]
  . (comment)*
  . (identifier "throws") @keyword.declaration.cod
  . (comment)*
  . (identifier) @type.cod)

; Parentheses after a numeric representation name a unit in a type position.
((delimiter ":")
  . (keyword "const")?
  . (builtin_type ["Int64" "UInt8" "UInt32" "UInt64" "Float32" "Float64"])
  . (parenthesized (identifier) @type.cod))

((keyword ["func" "function" "proc" "procedure" "here"])
  . [(identifier) (parenthesized)]?
  . (parenthesized)
  . (operator "->")
  . (keyword ["const" "val" "ref" "ptr"])*
  . (builtin_type ["Int64" "UInt8" "UInt32" "UInt64" "Float32" "Float64"])
  . (parenthesized (identifier) @type.cod))

(source_file
  (keyword "using")
  . (keyword "units")
  . (string)
  . (block (identifier) @type.cod))

; A builtin array type application is not an indexed read.
([(delimiter ":") (operator "->")]
  . (comment)* . ((keyword ["const" "ref" "ptr" "val"]) . (comment)*)*
  . (keyword "array") @type.builtin
  . (comment)* . (bracketed (identifier) @type.cod))

; Special owner names and policy selections are contextual.
((keyword "in") . (comment)* . (identifier ["static" "crt" "handle" "there"]) @constant.builtin)

((keyword "where") . (comment)* . (bracketed
  (operator "->") . (comment)* . (identifier "there") @constant.builtin))

((keyword "make")
  . (comment)* . [(identifier) (keyword "array") (builtin_type)]
  . ((comment)* . (bracketed))?
  . ((comment)* . (parenthesized))?
  . ((comment)* . (keyword "in") . (comment)*
     . [(identifier) (keyword "here") (parenthesized)])?
  . (comment)* . (identifier "by") @keyword
  . (comment)* . [(identifier "noreuse") @constant.builtin (identifier) (keyword "self") (parenthesized)])

((keyword "in") . (comment)* . (parenthesized
  "(" . (comment)* . [(identifier) (keyword "here")]
  . (comment)* . (delimiter ":") . (comment)* . (identifier)
  . (comment)* . (block
    (identifier "noreuse") @constant.builtin . (comment)* . (keyword "as"))))

; `raw` qualifies a typed place. A bare name or a call named `raw` stays ordinary.
((identifier "raw") @keyword.declaration.cod
  . (comment)* . (keyword ["ref" "ptr" "val"]))

; Recognize written ownership and native-resource heads, not bare names.
((identifier "own") @keyword.declaration.cod
  . (comment)* . [(keyword "region") (identifier ["handle" "exception"])])

(source_file
  (identifier "handle") @keyword.declaration.cod
  . (comment)* . (keyword "type")
  . (comment)* . (identifier) @type.cod
  . ((comment)* . (keyword "in") . (comment)* . (identifier) @type.cod)?)

((identifier ["handle" "exception"]) @keyword.declaration.cod
  . (comment)* . (identifier)
  . (comment)* . (delimiter ":"))

((keyword "make")
  . (comment)* . (identifier "own")?
  . (comment)* . [(identifier ["handle" "exception"]) @keyword.declaration.cod (keyword "region") @keyword.declaration.cod]
  . (comment)* . (identifier) @type.cod)

((operator "->")
  . (comment)* . (identifier "own")?
  . (comment)* . (identifier ["handle" "exception"]) @keyword.declaration.cod
  . (comment)* . (delimiter ":"))

((keyword ["export" "symbol" "import" "using" "mixin"])
  . (comment)* . (identifier "from") @keyword.module.cod
  . (comment)* . (string))

((keyword ["make" "throw"])
  . (comment)* . (identifier "exception")?
  . (comment)* . (identifier) @type.cod
  . (comment)* . (parenthesized)?
  . (comment)* . (identifier "from") @keyword.declaration.cod)

((identifier "rethrow")
  . (comment)* . (identifier "from") @keyword.declaration.cod)

((identifier "init") @keyword.declaration.cod
  . (comment)* . [(identifier) (keyword ["val" "ref" "ptr"])]
  . (comment)* . [(parenthesized) (identifier)])

(block
  (identifier "rethrow") @keyword.control.cod
  . (comment)* . [(delimiter ";") "}"])

((keyword "of")
  . (comment)* . (block
    (operator "->")
    . (comment)* . (block
      (identifier "fallthrough") @keyword.control.cod
      . (comment)* . [(delimiter ";") "}"])))

((identifier "rethrow") @keyword.control.cod
  . (comment)* . [(identifier) (keyword)])

([(identifier) (number) (boolean) (null_literal) (parenthesized) (bracketed)]
  . (comment)* . (identifier ["and" "or"]) @operator.cod
  . (comment)* . [(identifier) (number) (boolean) (null_literal) (parenthesized) (keyword "not")])

; Match common compound stops without crossing a comma or an unrelated token.
; `by` is an identifier everywhere else.
((operator [".." "..="])
  . (comment)*
  . (operator ["+" "-"])?
  . [(identifier) (number) (parenthesized)]
  . ((comment)* . [
    ((operator ["+" "-" "*" "/" "%"]) . (comment)* . [(identifier) (number) (parenthesized)])
    ((delimiter ":") . (comment)* . [(identifier) (builtin_type)])
  ])*
  . (comment)*
  . (identifier "by") @keyword
  . (comment)*
  . [(identifier) (number) (parenthesized) (operator ["+" "-"])])

(bracketed
  (operator [".." "..="])
  . (comment)*
  . (identifier "by") @keyword
  . (comment)*
  . [(identifier) (number) (parenthesized) (operator ["+" "-"])])

(parenthesized
  (operator [".." "..="])
  . (comment)* . (identifier "by") @keyword
  . (comment)* . [(identifier) (keyword "val")])

(parenthesized
  (operator [".." "..="])
  . (comment)* . (keyword "val")
  . (comment)* . (identifier)
  . ((comment)* . (delimiter ":") . (comment)* . [(identifier) (builtin_type)] . (parenthesized)?)?
  . (comment)* . (identifier "by") @keyword
  . (comment)* . [(identifier) (keyword "val")])

; Action types also fit the generic type patterns above; prefer the declaration scope.
((identifier "action") @keyword.declaration.cod
  . (comment)* . ((identifier) . (comment)* . (delimiter ":") . (comment)*)?
  . (bracketed
    [(identifier) @type.cod (bracketed (identifier) @type.cod)]*
    (operator "->")
    [(identifier) @type.cod (bracketed (identifier) @type.cod)]*)
  . ((comment)* . (keyword "with") . (comment)* . (identifier) @type.cod
     . ((comment)* . (bracketed (identifier) @type.cod))?)?
  . ((comment)* . (identifier "throwing") @keyword.control.cod
     . (comment)* . (identifier) @type.cod
     . ((comment)* . (delimiter ",") . (comment)* . (identifier) @type.cod)*)?
  . ((comment)* . (identifier "from") @keyword.declaration.cod
     . (comment)* . [(parenthesized) (identifier) @type.cod])?)

; A forwarding call method preserves the target's failure and effect parameters.
((parenthesized) . (comment)* . (operator "->")
  . (comment)* . [(identifier) (builtin_type)]
  . (comment)* . (identifier "throwing") @keyword.control.cod
  . (comment)* . (identifier) @type.cod
  . (comment)* . (identifier "from") @keyword.declaration.cod
  . (comment)* . (identifier) @type.cod)

((identifier "action") @keyword.declaration.cod
  . (comment)* . (identifier)
  . ((comment)* . (keyword "in") . (comment)* . (identifier))?
  . (comment)* . (operator "="))

; Invocation binders inside action signatures override the general type captures.
; Require a preceding signature component for ASCII forall: `-> forall[T]`,
; `return forall[i]` and `func forall(...)` are not clauses.
([(quantifier "∀")
  ([(parenthesized) (bracketed) (identifier) (builtin_type) (symbol)]
    . (comment)* . (identifier "forall") @keyword.declaration.cod)]
  . (comment)* . (bracketed [(identifier) @type.cod (bracketed (identifier) @type.cod)]))

; Kind markers require a following binder, not just the spelling in an index.
(bracketed
  ["[" (delimiter ",")] . (comment)* . (identifier ["bits" "cap" "view"]) @keyword.declaration.cod
  . (comment)* . (identifier) @type.cod)

((keyword "owner") . (comment)* . (identifier "there") @constant.builtin)

((operator "->") . (comment)* . (bracketed
  (keyword "const") . (comment)* . (keyword "owner")
  . (comment)* . (identifier) @type.cod
  . (comment)* . (identifier "within") @keyword.declaration.cod
  . (comment)* . [(identifier) @type.cod (parenthesized (identifier) @type.cod)]))

; More specific keyword patterns follow the generic fallback.
(keyword) @keyword

(keyword [
  "assert" "break" "case" "catch" "continue" "defer" "else" "fallback"
  "finally" "for" "if" "of" "return" "returning" "throw" "try" "while" "yield"
]) @keyword.control.cod

(keyword [
  "array" "data" "func" "function" "global" "here" "in" "knowhow" "owner"
  "proc" "procedure" "ptr" "ref" "region" "symbol" "type" "unit"
  "units" "val" "var" "where" "yields"
]) @keyword.declaration.cod

((keyword "effect") @keyword.control.cod . (comment)* . (keyword "return"))
(keyword "make") @keyword.allocation.cod
(keyword "const") @keyword.modifier.const.cod
(keyword ["export" "import" "mixin" "using"]) @keyword.module.cod

; A field or parameter name precedes its colon, unlike a mode or access modifier.
((keyword ["val" "ref" "ptr" "const"]) @variable.cod
  . (comment)* . (delimiter ":"))

([(delimiter ".") (keyword ["return" "func" "function" "proc" "procedure"])]
  . (comment)* . (keyword ["val" "ref" "ptr" "const"]) @variable.cod)

; The semicolon publishes the existing binding instead of starting a data head.
(source_file
  (keyword "export") . (comment)* . (keyword "data") @variable.cod
  . (comment)* . (delimiter ";"))

(keyword ["is" "isa" "not"]) @operator.cod
((keyword "not") . (comment)* . (keyword "in") @operator.cod)

[
  (operator)
  (pipeline_operator)
  (reserved_operator)
  (operator_run)
] @operator.cod

(delimiter) @punctuation.delimiter
["(" ")" "[" "]" "{" "}"] @punctuation.bracket

; A numeral or explicit group makes this colon an expression operator.
([(number) (parenthesized) (string) (multiline_string) (boolean) (null_literal)]
  . (comment)* . (delimiter ":") @operator.cod
  . (comment)* . [(identifier) (builtin_type)])

; The immediate list owns the arm arrow, rather than a nested callback.
((keyword "of")
  . (comment)* . (block
    (parenthesized)
    . (comment)* . (operator "=>") @operator.cod.method))

(parenthesized
  (parenthesized)
  . (comment)* . (operator "=>") @operator.cod.callback
  . (comment)* . (block))

((parenthesized)
  . (comment)* . (parenthesized)
  . (comment)* . (operator "=>") @operator.cod.callback
  . (comment)* . (block))

((keyword "of")
  . (comment)* . (block
    (parenthesized (identifier "_") @constant.builtin)
    . (comment)* . (operator "=>")))

((keyword "of")
  . (comment)* . (block
    (parenthesized (operator "=") . (comment)* . (identifier) @constant)
    . (comment)* . (operator "=>")))

((keyword "of")
  . (comment)* . (block
    [(identifier "_") @constant.builtin (parenthesized (identifier "_") @constant.builtin)]
    . (comment)* . (operator ["->" "|"])))

(parenthesized
  (operator [".." "..="])
  . (comment)* . (identifier "_") @constant.builtin)

(parenthesized
  (operator [".." "..="])
  (identifier "by") . (comment)* . (identifier "_") @constant.builtin)

((keyword ["func" "function" "proc" "procedure"])
  . (comment)* . [(identifier) (builtin_type) (parenthesized)]
  . ((comment)* . (bracketed))?
  . (comment)* . (delimiter ".")
  . (comment)* . (parenthesized
    "(" @function
    . [(parenthesized "(" @function . ")" @function) (bracketed "[" @function . "]" @function)]
    . (operator ["<-" "="])? @function
    . ")" @function)
  . (comment)* . (parenthesized))
