===========================
Shell function, parentheses
===========================
v = $(shell echo 'a(b)c')

---

(makefile
  (variable_assignment
    name: (word)
    value: (text
      (shell_function
        (shell_command)))))

=================================
Shell function, empty parentheses
=================================
v = $(shell echo 'f()')

---

(makefile
  (variable_assignment
    name: (word)
    value: (text
      (shell_function
        (shell_command)))))

==================================
Shell function, nested parentheses
==================================
v = $(shell echo '((a))')

---

(makefile
  (variable_assignment
    name: (word)
    value: (text
      (shell_function
        (shell_command)))))

=======================================================
Shell function, parentheses around a variable reference
=======================================================
v = $(shell if ($(CC) -v) then echo 1; fi)

---

(makefile
  (variable_assignment
    name: (word)
    value: (text
      (shell_function
        (shell_command
          (variable_reference
            (word)))))))

=================================
Shell function, parentheses and #
=================================
CAT = cat
v := $(shell printf '#a(b)\n' | $(CAT))

---

(makefile
  (variable_assignment
    name: (word)
    value: (text))
  (variable_assignment
    name: (word)
    value: (text
      (shell_function
        (shell_command
          (variable_reference
            (word)))))))

=======================================
Shell function, parentheses, line split
=======================================
v = $(shell echo '(a' \
	'b)')

---

(makefile
  (variable_assignment
    name: (word)
    value: (text
      (shell_function
        (shell_command)))))

=================
Shell function, #
=================
v := $(shell echo '#')

---

(makefile
  (variable_assignment
    name: (word)
    value: (text
      (shell_function
        (shell_command)))))

=======================================
Function call, parentheses in arguments
=======================================
$(info a (b) c)
v = $(strip (a) (b))
v = $(sort $(x)(y))

---

(makefile
  (function_call
    (arguments
      argument: (text)))
  (variable_assignment
    name: (word)
    value: (text
      (function_call
        (arguments
          argument: (text)))))
  (variable_assignment
    name: (word)
    value: (text
      (function_call
        (arguments
          argument: (text
            (variable_reference
              (word))))))))

================
Function call, #
================
v := $(info #x)

---

(makefile
  (variable_assignment
    name: (word)
    value: (text
      (function_call
        (arguments
          argument: (text))))))

====================================================
Rule, prerequisites, shell function with parentheses
====================================================
all: $(shell echo 'a(b)')

---

(makefile
  (rule
    (targets
      (word))
    normal: (prerequisites
      (shell_function
        (shell_command)))))

==========================================
Rule, prerequisites, shell function with #
==========================================
all: $(shell echo '#x')

---

(makefile
  (rule
    (targets
      (word))
    normal: (prerequisites
      (shell_function
        (shell_command)))))

=============================================
Rule, recipe, function calls with parentheses
=============================================
all:
	@echo "$(shell echo 'a(b)')"
	@echo $(info a(b))x

---

(makefile
  (rule
    (targets
      (word))
    (recipe
      (recipe_line
        (shell_text
          (shell_function
            (shell_command))))
      (recipe_line
        (shell_text
          (function_call
            (arguments
              argument: (text))))))))

=============================================
Conditionals, shell function with parentheses
=============================================
ifeq ($(shell echo 'a(b)'),x)
v = 1
endif

---

(makefile
  (conditional
    condition: (ifeq_directive
      arg0: (shell_function
        (shell_command))
      arg1: (word))
    consequence: (variable_assignment
      name: (word)
      value: (text))))
