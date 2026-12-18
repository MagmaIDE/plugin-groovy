# Pure-Janet JetBrains-style language intelligence for groovy.

(def- groovy-keywords ["abstract" "as" "assert" "boolean" "break" "byte" "case" "catch" "char" "class" "const" "continue" "def" "default" "do" "double" "else" "enum" "extends" "false" "final" "finally" "float" "for" "if" "implements" "import" "in" "instanceof" "int" "interface" "long" "new" "null" "package" "private" "protected" "public" "return" "short" "static" "super" "switch" "this" "throw" "throws" "trait" "true" "try" "void" "while"])
(def- groovy-stdlib ["println" "collect" "findAll" "each" "inject" "with" "sprintf"])
(def- groovy-symbol-rules [["class " "class"] ["interface " "interface"] ["trait " "interface"] ["enum " "enum"] ["def " "function"]])
(def- groovy-import-prefixes ["import "])

(lang-intel/define "groovy"
  {:keywords groovy-keywords
    :completions (janet-intel/context-completions "groovy" groovy-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "groovy" buf path text groovy-symbol-rules groovy-import-prefixes))
    :hover (janet-intel/hover-with-ast "groovy")
    :inspections [(janet-intel/todo-inspection "groovy")
                  (janet-intel/trailing-ws-inspection "groovy")]
    :intentions [(janet-intel/flip-eq-intention "groovy")
                 (janet-intel/doc-comment-intention "groovy" "//")]})
