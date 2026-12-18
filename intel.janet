# Pure-Janet JetBrains-style language intelligence for scheme.

(def- scheme-keywords ["define" "define-syntax" "syntax-rules" "lambda" "let" "let*" "letrec" "if" "cond" "case" "begin" "do" "set!" "and" "or" "not" "quote" "quasiquote" "import" "export" "library"])
(def- scheme-stdlib ["car" "cdr" "cons" "list" "map" "filter" "fold" "display" "newline" "equal?" "null?" "pair?"])
(def- scheme-symbol-rules [["(define (" "function"] ["(define " "variable"] ["(define-syntax " "function"] ["(library " "module"]])
(def- scheme-import-prefixes ["(import "])

(lang-intel/define "scheme"
  {:keywords scheme-keywords
    :completions (janet-intel/context-completions "scheme" scheme-stdlib)
    :formatter (fn [text &] (janet-format/sexp text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "scheme" buf path text scheme-symbol-rules scheme-import-prefixes))
    :hover (janet-intel/hover-with-ast "scheme")
    :inspections [(janet-intel/todo-inspection "scheme")
                  (janet-intel/trailing-ws-inspection "scheme")]
    :intentions [(janet-intel/flip-eq-intention "scheme")
                 (janet-intel/doc-comment-intention "scheme" ";;")]})
