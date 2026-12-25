================================================================================
D 2.111: ref and auto ref local variables
================================================================================

void adjust()
{
    Gauge gauge;
    ref int level = gauge.level;
    auto ref first = 1;
    auto ref second = first;
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (variable_declaration
          (type
            (identifier))
          (declarator
            (identifier)))
        (variable_declaration
          (storage_class
            (ref))
          (type
            (int))
          (declarator
            (identifier)
            (property_expression
              (identifier)
              (identifier))))
        (auto_declaration
          (storage_class
            (auto))
          (storage_class
            (ref))
          (identifier)
          (int_literal))
        (auto_declaration
          (storage_class
            (auto))
          (storage_class
            (ref))
          (identifier)
          (identifier))))))

================================================================================
D 2.111: align(default)
================================================================================

struct Header
{
    align(8)
    {
        byte tag;
        align(default) long size;
        long crc;
    }
}

--------------------------------------------------------------------------------

(source_file
  (struct_declaration
    (struct)
    (identifier)
    (aggregate_body
      (align_attribute
        (align)
        (expression
          (int_literal)))
      (variable_declaration
        (type
          (byte))
        (declarator
          (identifier)))
      (variable_declaration
        (storage_class
          (align_attribute
            (align)
            (default)))
        (type
          (long))
        (declarator
          (identifier)))
      (variable_declaration
        (type
          (long))
        (declarator
          (identifier))))))

================================================================================
D 2.111: delete is no longer a keyword
================================================================================

enum Operation
{
    insert, delete
}

void delete(K)(K key)
{
}

void purge()
{
    delete(42);
}

--------------------------------------------------------------------------------

(source_file
  (enum_declaration
    (enum)
    (identifier)
    (enum_member
      (identifier))
    (enum_member
      (identifier)))
  (function_declaration
    (type
      (void))
    (identifier)
    (template_parameters
      (template_parameter
        (identifier)))
    (parameters
      (parameter
        (type
          (identifier))
        (identifier)))
    (function_body
      (block_statement)))
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (expression_statement
          (expression_list
            (call_expression
              (identifier)
              (named_arguments
                (named_argument
                  (expression
                    (int_literal)))))))))))

================================================================================
D 2.111: mixin template assignment syntax
================================================================================

mixin myName = MyMixinTemplate!(Args);
mixin MyMixinTemplate!(Args) otherName;
mixin foo.bar!(int) baz;

--------------------------------------------------------------------------------

(source_file
  (template_mixin
    (mixin)
    (identifier)
    (template_instance
      (identifier)
      (template_arguments
        (template_argument
          (identifier)))))
  (template_mixin
    (mixin)
    (template_instance
      (identifier)
      (template_arguments
        (template_argument
          (identifier))))
    (identifier))
  (template_mixin
    (mixin)
    (identifier)
    (template_instance
      (identifier)
      (template_arguments
        (template_argument
          (type
            (int)))))
    (identifier)))

================================================================================
D 2.111: placement new
================================================================================

void boot() @system @nogc
{
    Packet packet;
    auto head = new (packet) Packet(2.5, 17, 'q');
    auto tail = new (packet) int[8];
    auto node = new (arena) class {};
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (member_function_attribute
      (at_attribute
        (identifier)))
    (member_function_attribute
      (at_attribute
        (identifier)))
    (function_body
      (block_statement
        (variable_declaration
          (type
            (identifier))
          (declarator
            (identifier)))
        (auto_declaration
          (storage_class
            (auto))
          (identifier)
          (new_expression
            (new)
            (expression
              (identifier))
            (type
              (identifier))
            (arguments
              (expression
                (float_literal))
              (expression
                (int_literal))
              (expression
                (char_literal)))))
        (auto_declaration
          (storage_class
            (auto))
          (identifier)
          (new_expression
            (new)
            (expression
              (identifier))
            (type
              (int)
              (expression
                (int_literal)))))
        (auto_declaration
          (storage_class
            (auto))
          (identifier)
          (new_expression
            (new)
            (expression
              (identifier))
            (class)
            (aggregate_body)))))))

================================================================================
D 2.111: __rvalue expression and attribute
================================================================================

void f()
{
    foo(__rvalue(s));
}

ref E take(E)(return ref E slot) __rvalue
{
    return source;
}

int add(int a) __rvalue => a + 2;

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (expression_statement
          (expression_list
            (call_expression
              (identifier)
              (named_arguments
                (named_argument
                  (expression
                    (rvalue_expression
                      (rvalue)
                      (identifier)))))))))))
  (function_declaration
    (ref)
    (type
      (identifier))
    (identifier)
    (template_parameters
      (template_parameter
        (identifier)))
    (parameters
      (parameter
        (parameter_attribute
          (return))
        (parameter_attribute
          (ref))
        (type
          (identifier))
        (identifier)))
    (member_function_attribute
      (rvalue))
    (function_body
      (block_statement
        (return_statement
          (return)
          (expression
            (identifier))))))
  (function_declaration
    (type
      (int))
    (identifier)
    (parameters
      (parameter
        (type
          (int))
        (identifier)))
    (member_function_attribute
      (rvalue))
    (function_body
      (binary_expression
        (add_expression
          (identifier)
          (int_literal))))))

================================================================================
D 2.111: shortened method syntax in constructors
================================================================================

struct Counter
{
    int total;
    void reset(int);
    this(int start) => reset(start);
    this(float scale) => this(cast(int) scale);
}

--------------------------------------------------------------------------------

(source_file
  (struct_declaration
    (struct)
    (identifier)
    (aggregate_body
      (variable_declaration
        (type
          (int))
        (declarator
          (identifier)))
      (function_declaration
        (type
          (void))
        (identifier)
        (parameters
          (parameter
            (type
              (int))))
        (function_body))
      (constructor
        (this)
        (parameters
          (parameter
            (type
              (int))
            (identifier)))
        (function_body
          (call_expression
            (identifier)
            (named_arguments
              (named_argument
                (expression
                  (identifier)))))))
      (constructor
        (this)
        (parameters
          (parameter
            (type
              (float))
            (identifier)))
        (function_body
          (call_expression
            (this)
            (named_arguments
              (named_argument
                (expression
                  (cast_expression
                    (cast)
                    (type
                      (int))
                    (identifier)))))))))))

================================================================================
D 2.113: default values for C-style bitfields
================================================================================

struct S
{
    int a : 4 = 2;
    uint c : 1 = 1;
    bool d : 1 = 1;
    int : 3;
}

--------------------------------------------------------------------------------

(source_file
  (struct_declaration
    (struct)
    (identifier)
    (aggregate_body
      (variable_declaration
        (type
          (int))
        (bitfield_declarator
          (identifier)
          (int_literal)
          (int_literal)))
      (variable_declaration
        (type
          (uint))
        (bitfield_declarator
          (identifier)
          (int_literal)
          (int_literal)))
      (variable_declaration
        (type
          (bool))
        (bitfield_declarator
          (identifier)
          (int_literal)
          (int_literal)))
      (variable_declaration
        (type
          (int))
        (bitfield_declarator
          (int_literal))))))

================================================================================
D 2.113: static array length inference with $
================================================================================

int[$] primes = [2, 3, 5];

--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (int)
      (expression
        (dollar)))
    (declarator
      (identifier)
      (array_literal
        (int_literal)
        (int_literal)
        (int_literal)))))

================================================================================
D 2.113: with statement with declaration condition
================================================================================

void w()
{
    with (auto x = expression()) {}
    with (scope auto item = S()) {}
    with (immutable y = 2) {}
    with (obj) {}
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (with_statement
          (with)
          (auto)
          (identifier)
          (expression
            (call_expression
              (identifier)
              (named_arguments)))
          (scope_statement
            (block_statement)))
        (with_statement
          (with)
          (scope)
          (auto)
          (identifier)
          (expression
            (call_expression
              (identifier)
              (named_arguments)))
          (scope_statement
            (block_statement)))
        (with_statement
          (with)
          (type_ctor
            (immutable))
          (identifier)
          (expression
            (int_literal))
          (scope_statement
            (block_statement)))
        (with_statement
          (with)
          (expression
            (identifier))
          (scope_statement
            (block_statement)))))))

================================================================================
D 2.113: linkage attribute before pragma
================================================================================

extern(C) pragma(printf)
void report(const char* template_, ...) @trusted;

--------------------------------------------------------------------------------

(source_file
  (pragma_declaration
    (linkage_attribute
      (extern))
    (pragma_expression
      (pragma)
      (identifier))
    (function_declaration
      (type
        (void))
      (identifier)
      (parameters
        (parameter
          (type
            (type_ctor
              (const))
            (char))
          (identifier))
        (ellipses))
      (member_function_attribute
        (at_attribute
          (identifier)))
      (function_body))))

================================================================================
D 2.114: @__ctfe attribute
================================================================================

@__ctfe int cube(int n) => n * n;

int grow(int n) @__ctfe => n + 9;

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (at_attribute
      (identifier))
    (type
      (int))
    (identifier)
    (parameters
      (parameter
        (type
          (int))
        (identifier)))
    (function_body
      (binary_expression
        (mul_expression
          (identifier)
          (identifier)))))
  (function_declaration
    (type
      (int))
    (identifier)
    (parameters
      (parameter
        (type
          (int))
        (identifier)))
    (member_function_attribute
      (at_attribute
        (identifier)))
    (function_body
      (binary_expression
        (add_expression
          (identifier)
          (int_literal))))))

================================================================================
D 2.114: tuple unpacking in auto declarations (DIP1053)
================================================================================

void main()
{
    auto (id, ratio, name) = tuple(7, 0.5, "seven");
    auto (a, (b, c)) = nested;
    auto (int i, string s) = pair;
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (auto_declaration
          (storage_class
            (auto))
          (tuple_pattern
            (tuple_pattern_component
              (identifier))
            (tuple_pattern_component
              (identifier))
            (tuple_pattern_component
              (identifier)))
          (call_expression
            (identifier)
            (named_arguments
              (named_argument
                (expression
                  (int_literal)))
              (named_argument
                (expression
                  (float_literal)))
              (named_argument
                (expression
                  (string_literal
                    (quoted_string)))))))
        (auto_declaration
          (storage_class
            (auto))
          (tuple_pattern
            (tuple_pattern_component
              (identifier))
            (tuple_pattern_component
              (tuple_pattern
                (tuple_pattern_component
                  (identifier))
                (tuple_pattern_component
                  (identifier)))))
          (identifier))
        (auto_declaration
          (storage_class
            (auto))
          (tuple_pattern
            (tuple_pattern_component
              (type
                (int))
              (identifier))
            (tuple_pattern_component
              (type
                (identifier))
              (identifier)))
          (identifier))))))

================================================================================
D 2.114: tuple unpacking in variable declarations (DIP1053)
================================================================================

void main()
{
    (int count, string label) = tuple(8, "eight");
    (auto x, auto y) = pair;
    auto (z,) = single;
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (variable_declaration
          (tuple_pattern
            (tuple_pattern_component
              (type
                (int))
              (identifier))
            (tuple_pattern_component
              (type
                (identifier))
              (identifier)))
          (call_expression
            (identifier)
            (named_arguments
              (named_argument
                (expression
                  (int_literal)))
              (named_argument
                (expression
                  (string_literal
                    (quoted_string)))))))
        (variable_declaration
          (tuple_pattern
            (tuple_pattern_component
              (storage_class
                (auto))
              (identifier))
            (tuple_pattern_component
              (storage_class
                (auto))
              (identifier)))
          (identifier))
        (auto_declaration
          (storage_class
            (auto))
          (tuple_pattern
            (tuple_pattern_component
              (identifier)))
          (identifier))))))

================================================================================
D 2.114: tuple unpacking in foreach (DIP1053)
================================================================================

void report()
{
    foreach ((key, label); [pack(10, "ten"), pack(20, "twenty")]) {}
    foreach ((int key, string label); []) {}
    foreach ((x, (y, z)); rows) {}
    foreach ((index, word); 3 .. 9) {}
    foreach (ref (left, right); pairs) {}
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (foreach_statement
          (foreach)
          (foreach_type
            (foreach_tuple_pattern
              (foreach_tuple_component
                (identifier))
              (foreach_tuple_component
                (identifier))))
          (expression
            (array_literal
              (call_expression
                (identifier)
                (named_arguments
                  (named_argument
                    (expression
                      (int_literal)))
                  (named_argument
                    (expression
                      (string_literal
                        (quoted_string))))))
              (call_expression
                (identifier)
                (named_arguments
                  (named_argument
                    (expression
                      (int_literal)))
                  (named_argument
                    (expression
                      (string_literal
                        (quoted_string))))))))
          (scope_statement
            (block_statement)))
        (foreach_statement
          (foreach)
          (foreach_type
            (foreach_tuple_pattern
              (foreach_tuple_component
                (type
                  (int))
                (identifier))
              (foreach_tuple_component
                (type
                  (identifier))
                (identifier))))
          (expression
            (array_literal))
          (scope_statement
            (block_statement)))
        (foreach_statement
          (foreach)
          (foreach_type
            (foreach_tuple_pattern
              (foreach_tuple_component
                (identifier))
              (foreach_tuple_component
                (foreach_tuple_pattern
                  (foreach_tuple_component
                    (identifier))
                  (foreach_tuple_component
                    (identifier))))))
          (expression
            (identifier))
          (scope_statement
            (block_statement)))
        (foreach_statement
          (foreach)
          (foreach_type
            (foreach_tuple_pattern
              (foreach_tuple_component
                (identifier))
              (foreach_tuple_component
                (identifier))))
          (expression
            (int_literal))
          (expression
            (int_literal))
          (scope_statement
            (block_statement)))
        (foreach_statement
          (foreach)
          (foreach_type
            (ref)
            (foreach_tuple_pattern
              (foreach_tuple_component
                (identifier))
              (foreach_tuple_component
                (identifier))))
          (expression
            (identifier))
          (scope_statement
            (block_statement)))))))

================================================================================
D 2.114: tuple patterns in function parameters (DIP1053)
================================================================================

void f((int a, int b)) {}
void g(ref (int a, int b)) {}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters
      (parameter
        (parameter_tuple_pattern
          (parameter_tuple_component
            (type
              (int))
            (identifier))
          (parameter_tuple_component
            (type
              (int))
            (identifier)))))
    (function_body
      (block_statement)))
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters
      (parameter
        (parameter_attribute
          (ref))
        (parameter_tuple_pattern
          (parameter_tuple_component
            (type
              (int))
            (identifier))
          (parameter_tuple_component
            (type
              (int))
            (identifier)))))
    (function_body
      (block_statement))))

================================================================================
D 2.114: single parenthesized assignment is not a tuple pattern
================================================================================

void f()
{
    int x;
    (x) = 1;
}

--------------------------------------------------------------------------------

(source_file
  (function_declaration
    (type
      (void))
    (identifier)
    (parameters)
    (function_body
      (block_statement
        (variable_declaration
          (type
            (int))
          (declarator
            (identifier)))
        (expression_statement
          (expression_list
            (assignment_expression
              (primary_expression
                (expression_list
                  (identifier)))
              (int_literal))))))))
