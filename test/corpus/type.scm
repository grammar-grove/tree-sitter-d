================================================================================
Simple type
================================================================================
int x;
--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (int))
    (declarator
      (identifier))))

================================================================================
User type
================================================================================
myType x;
--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (identifier))
    (declarator
      (identifier))))

================================================================================
User qualified type
================================================================================
myType.subType x;
--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (identifier)
      (identifier))
    (declarator
      (identifier))))

================================================================================
Simple type in block
================================================================================
unittest {
	int x;
}
--------------------------------------------------------------------------------

(source_file
  (unittest_declaration
    (unittest)
    (block_statement
      (variable_declaration
        (type
          (int))
        (declarator
          (identifier))))))

================================================================================
User type in block
================================================================================
unittest {
	myType x;
}
--------------------------------------------------------------------------------

(source_file
  (unittest_declaration
    (unittest)
    (block_statement
      (variable_declaration
        (type
          (identifier))
        (declarator
          (identifier))))))

================================================================================
User qualified type in block
================================================================================
unittest {
myType.subType x;
}
--------------------------------------------------------------------------------

(source_file
  (unittest_declaration
    (unittest)
    (block_statement
      (variable_declaration
        (type
          (identifier)
          (identifier))
        (declarator
          (identifier))))))

================================================================================
Nested user types
================================================================================

x.y z;
--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (identifier)
      (identifier))
    (declarator
      (identifier))))

================================================================================
Primitive array type
================================================================================
int[3] z;
--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (int)
      (expression
        (int_literal)))
    (declarator
      (identifier))))

================================================================================
Dynamic array of primitives
================================================================================
int[] z;
--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (int))
    (declarator
      (identifier))))

================================================================================
Dynamic array of user types
================================================================================
ZZZ[] z;
--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (identifier))
    (declarator
      (identifier))))

================================================================================
Dynamic array of nested types
================================================================================
Z.Z[] z;
--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (identifier)
      (identifier))
    (declarator
      (identifier))))

================================================================================
Dynamic array of fixed arrays types
================================================================================
Z[4].Z[] z;
--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (identifier)
      (expression
        (int_literal))
      (identifier))
    (declarator
      (identifier))))

================================================================================
Vector type primary expr
================================================================================
void f()
{
        enum Lanes : __vector(float[4]) { zero = __vector(float[4]).init, }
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
        (enum_declaration
          (enum)
          (identifier)
          (type
            (vector_type
              (vector)
              (type
                (float)
                (expression
                  (int_literal)))))
          (enum_member
            (identifier)
            (primary_expression
              (vector_type
                (vector)
                (type
                  (float)
                  (expression
                    (int_literal))))
              (identifier))))))))

================================================================================
Properties of suffixed built-in types
================================================================================
auto width = ubyte[4].sizeof;
auto blank = dchar[].init;

---

(source_file
  (auto_declaration
    (storage_class
      (auto))
    (identifier)
    (primary_expression
      (type
        (ubyte)
        (expression
          (int_literal)))
      (identifier)))
  (auto_declaration
    (storage_class
      (auto))
    (identifier)
    (primary_expression
      (type
        (dchar))
      (identifier))))

================================================================================
Pointer declarations after another declaration
================================================================================
void link()
{
    int count;
    Node* head = first;
    size_t* total = &count;
}

---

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
        (variable_declaration
          (type
            (identifier))
          (declarator
            (identifier)
            (identifier)))
        (variable_declaration
          (type
            (identifier))
          (declarator
            (identifier)
            (unary_expression
              (identifier))))))))
