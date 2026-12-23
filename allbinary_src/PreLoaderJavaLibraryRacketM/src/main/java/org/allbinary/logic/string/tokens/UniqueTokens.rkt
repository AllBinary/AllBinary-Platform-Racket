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
;; package org.allbinary.logic.string.tokens

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashSet.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_2)])
(lazy-require ["../../../../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./Tokenizer.rkt" (Tokenizer.jnew_1)])
(provide (all-defined-out))

(define UniqueTokens%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.string.tokens.UniqueTokens")
    (field [f_specialCharacters JR.null])
    (define/public (jm_getWhithoutDashesAndSkipNumberOnlyTokens_1 _stringVector)
    (let ([_hashSet JR.null][_index JR.null][_commonSeps JR.null][_keywords JR.null][_tokenizer JR.null][_keywordVector JR.null][_cleanString JR.null][_spaceTokenizer JR.null][_subKeywordVector JR.null][_subCleanString JR.null][_spaceIndex JR.null][_forIndex JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _hashSet (HashSet.jnew_0))
            (set! _index 0)
            (set! _commonSeps (CommonSeps.jm_getInstance_0))
            (let/ec jbreak (let jloop () (when (< _index (JR.send _stringVector jm_size_0))
                    (let/ec jcontinue
                (set! _keywords (JR.send _stringVector jm_get_1 _index))
                (set! _tokenizer (Tokenizer.jnew_1 (JR.get-field f_COMMA _commonSeps)))
                (set! _keywordVector (JR.send _tokenizer jm_getTokensFromString_2 _keywords (BasicArrayListD.jnew_0)))
                (begin
                    (set! _forIndex 0)
                    (let/ec jbreak (let jloop () (when (< _forIndex (JR.send _keywordVector jm_size_0))
                        (let/ec jcontinue
                    (set! _cleanString (JR.send _keywordVector jm_get_1 _forIndex))
                    (set! _cleanString (JR.trim _cleanString))
                    (when (not (= (JR.indexOf _cleanString (char->integer #\-)) (JR.i32 (- 1))))
                        (begin
                        (set! _cleanString (JR.send (Replace.jnew_2 "-" (JR.get-field f_SPACE _commonSeps)) jm_all_1 _cleanString))))
                    (JR.send _hashSet jm_add_1 _cleanString)
                    (when (not (= (JR.indexOf _cleanString 32) (JR.i32 (- 1))))
                        (begin
                        (set! _spaceTokenizer (Tokenizer.jnew_1 (JR.get-field f_SPACE _commonSeps)))
                        (set! _subKeywordVector (JR.send _spaceTokenizer jm_getTokensFromString_2 _cleanString (BasicArrayListD.jnew_0)))
                        (begin
                            (set! _spaceIndex 0)
                            (let/ec jbreak (let jloop () (when (< _spaceIndex (JR.send _subKeywordVector jm_size_0))
                                (let/ec jcontinue
                            (set! _subCleanString (JR.send _subKeywordVector jm_get_1 _spaceIndex))
                            (when (and (not (JR.send this jm_isSpecialCharacter_1 _subCleanString)) (not (JR.send this jm_numberOnly_1 _subCleanString)))
                                (begin
                                (JR.send _hashSet jm_add_1 _subCleanString))))
                                (set! _spaceIndex (JR.i32 (+ _spaceIndex 1))) (jloop))))))))
                        (set! _forIndex (JR.i32 (+ _forIndex 1))) (jloop)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop))))
            (jreturn _hashSet)))))
    (define/public (jm_numberOnly_1 _subCleaningString)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "NumberFormatException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (Integer.jm_parseInt_1 _subCleaningString)
            (jreturn #t)))))
    (define/public (jm_isSpecialCharacter_1 _subCleaningString)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_specialCharacters this) jm_size_0))
                (let/ec jcontinue
            (when (eq? (JR.compareTo _subCleaningString (JR.send (JR.get-field f_specialCharacters this) jm_get_1 _index)) 0)
                (begin
                (jreturn #t))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #f))))))
(define (UniqueTokens.jclassValue) UniqueTokens%)
(JR.registerType "UniqueTokens" UniqueTokens%)

(define (UniqueTokens.jinit_0 this)
    (set-field! f_specialCharacters this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "!")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "@")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 (JR.get-field f_POUND (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "$")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "%")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "^")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 (JR.get-field f_AMPERSAND (CommonSeps.jm_getInstance_0)))
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 (JR.get-field f_STAR (CommonPhoneStrings.jm_getInstance_0)))
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "(")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 ")")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "-")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "_")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "+")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "=")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "\\")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "|")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 ",")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "<")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 ">")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "?")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "/")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "~")
        (JR.send (JR.get-field f_specialCharacters this) jm_add_1 "`"))))
(define (UniqueTokens.jnew_0)
  (define this (new UniqueTokens% [jclass "UniqueTokens"]))
  (UniqueTokens.jinit_0 this)
  this)



