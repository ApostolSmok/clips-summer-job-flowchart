(deftemplate trait
  (slot name (type SYMBOL))
  (slot value (type SYMBOL))
)

(deftemplate question-prompt
  (slot id (type SYMBOL))
  (slot selection-mode (type SYMBOL) (allowed-symbols single multiple) (default single))
  (multislot options (type SYMBOL))
)

(deftemplate recommendation
  (slot job (type SYMBOL))
)