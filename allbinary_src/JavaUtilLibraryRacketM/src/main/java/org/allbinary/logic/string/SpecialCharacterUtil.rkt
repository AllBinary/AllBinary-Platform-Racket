#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.logic.string

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/MathData.rkt" (MathData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define SpecialCharacterUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.string.SpecialCharacterUtil")))
(define (SpecialCharacterUtil.jclassValue) SpecialCharacterUtil%)
(JR.registerType "SpecialCharacterUtil" SpecialCharacterUtil%)

(define (SpecialCharacterUtil.jinit_0 this)
  (void))
(define (SpecialCharacterUtil.jnew_0)
  (define this (new SpecialCharacterUtil% [jclass "SpecialCharacterUtil"]))
  (SpecialCharacterUtil.jinit_0 this)
  this)

(define (SpecialCharacterUtil.jm_getHashMap_0)
    (let ([_commonSeps JR.null][_commonPhoneStrings JR.null][_stringUtil JR.null][_hashMap JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 "!" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "@" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_POUND _commonPhoneStrings) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "$" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "%" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "^" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_AMPERSAND _commonSeps) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_STAR _commonPhoneStrings) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_PARENTHESIS_OPEN _commonSeps) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_PARENTHESIS_CLOSE _commonSeps) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_DASH _commonSeps) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_UNDERSCORE _commonSeps) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_PLUS (MathData.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_EQUALS _commonSeps) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "\\" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "|" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "," (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "<" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 ">" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "?" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "~" (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.send _hashMap jm_put_2 "`" (JR.get-field f_EMPTY_STRING _stringUtil))
        (jreturn _hashMap))))



