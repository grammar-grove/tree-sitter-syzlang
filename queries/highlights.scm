(identifier) @variable

(comment) @comment

(number_literal) @number
(char_literal) @character
(string_literal) @string
(escape_sequence) @string.escape
(define_arg) @string.special

(builtin_type) @type.builtin

(type (identifier) @type)

(syscall_definition
  .
  (identifier) @function)

(syscall_parameter
  .
  (identifier) @variable.parameter)

(struct_field
  .
  (identifier) @property)

(union_field
  .
  (identifier) @property)

(variant) @constant

[
  "include"
  "incdir"
] @keyword.import

"define" @keyword.directive

[
  "resource"
  "type"
  "meta"
] @keyword

[
  "if"
  "value"
] @keyword.conditional

[
  "="
  "=="
  "!="
  "&"
  "&&"
  "|"
  "||"
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "<"
  ">"
] @punctuation.bracket

[
  ","
  ":"
] @punctuation.delimiter
