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
;; package org.allbinary.logic.java.character

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

;import java.nio.charset.Charset;
(define CharacterSet%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.character.CharacterSet")
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn "Default Character Set: Empty Implementation"))))))
(define (CharacterSet.jclassValue) CharacterSet%)
(JR.registerType "CharacterSet" CharacterSet%)

(define (CharacterSet.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CharacterSet.jnew_0)
  (define this (new CharacterSet% [jclass "CharacterSet"]))
  (CharacterSet.jinit_0 this)
  this)



