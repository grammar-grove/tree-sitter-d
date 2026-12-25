================================================================================
Identifier with astral-plane start (U+1D49C MATHEMATICAL SCRIPT CAPITAL A)
================================================================================

auto 𝒜 = 1;

--------------------------------------------------------------------------------

(source_file
  (auto_declaration
    (storage_class
      (auto))
    variable: (identifier)
    value: (int_literal)))

================================================================================
Identifier with astral-plane start (U+20000 CJK Unified Ideograph Ext B)
================================================================================

int 𠀀 = 2;

--------------------------------------------------------------------------------

(source_file
  (variable_declaration
    (type
      (int))
    (declarator
      (identifier)
      (int_literal))))

================================================================================
Identifier with astral-plane continue character
================================================================================

auto a𝒜b = 3;

--------------------------------------------------------------------------------

(source_file
  (auto_declaration
    (storage_class
      (auto))
    variable: (identifier)
    value: (int_literal)))

================================================================================
Object.d alias names are identifiers
================================================================================
alias size_t = typeof(int.sizeof);
void f()
{
    auto string = noreturn;
}
--------------------------------------------------------------------------------

(source_file
  (alias_declaration
    (alias)
    (alias_initializer
      (identifier)
      (type
        (typeof_expression
          (typeof)
          (expression
            (primary_expression
              (int)
              (identifier)))))))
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
          (identifier)
          (identifier))))))

================================================================================
Version and debug specifications with attributes
================================================================================
private version = Fast;
private debug = Trace;
--------------------------------------------------------------------------------

(source_file
  (version_specification
    (private)
    (version)
    (identifier))
  (debug_specification
    (private)
    (debug)
    (identifier)))
