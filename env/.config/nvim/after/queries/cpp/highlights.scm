; Fixed-width integer typedef names should be highlighted like built-in types
; (int/float), not as custom types.
((type_identifier) @type.builtin
  (#any-of? @type.builtin
    "int8"          "int16"          "int32"          "int64"    "int128"
    "uint8"         "uint16"         "uint32"         "uint64"   "uint128"
    "int8_t"        "int16_t"        "int32_t"        "int64_t"  "int128_t"
    "uint8_t"       "uint16_t"       "uint32_t"       "uint64_t" "uint128_t"
    "int_fast8_t"   "int_fast16_t"   "int_fast32_t"   "int_fast64_t"
    "uint_fast8_t"  "uint_fast16_t"  "uint_fast32_t"  "uint_fast64_t"
    "int_least8_t"  "int_least16_t"  "int_least32_t"  "int_least64_t"
    "uint_least8_t" "uint_least16_t" "uint_least32_t" "uint_least64_t"))
