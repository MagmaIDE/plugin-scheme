# Scheme language plugin — IntelliJ-style bundle.
#
# One plugin owns everything about scheme: highlighting, completion,
# major mode.
(plugin/define
  {:name "scheme"
   :version "0.1.0"
   :description "Scheme language support — syntax highlighting"
   :author "MagmaIDE"
   :homepage "https://github.com/MagmaIDE/plugin-scheme"
   :entry "main.janet"
   :languages ["scheme"]
   :extensions {"scheme" ["scm" "ss"]}
   :capabilities [:editor-access]})
