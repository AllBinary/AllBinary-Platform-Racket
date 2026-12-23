#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
;; package org.allbinary.util

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/Enumeration.rkt"
  "../../../java/util/Hashtable.rkt")
(provide (all-defined-out))

(define ABHashtable%
  (class Hashtable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.ABHashtable")
    (define/override (jm_size_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_size_0)))))
    (define/override (jm_isEmpty_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_isEmpty_0)))))
    (define/override (jm_elements_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_elements_0)))))
    (define/override (jm_contains_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_contains_1 _value)))))
    (define/override (jm_containsValue_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_containsValue_1 _value)))))
    (define/override (jm_containsKey_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_containsKey_1 _key)))))
    (define/override (jm_get_1 _key)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_get_1 _key)))))
    (define/override (jm_clear_0)
    (let ()
      (let/ec jreturn
        (super jm_clear_0))))
    (define/public (jm_clone_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.clone this)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_toString_0)))))
    (define/override (jm_equals_1 _obj)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_equals_1 _obj)))))
    (define/override (jm_hashCode_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_hashCode_0)))))))
(define (ABHashtable.jclassValue) ABHashtable%)
(JR.registerType "ABHashtable" ABHashtable%)

(define (ABHashtable.jinit_0 this)
  (JR.superInit this 'jsuper_0)
    (let ()
      (let/ec jreturn
        (void))))
(define (ABHashtable.jnew_0)
  (define this (new ABHashtable% [jclass "ABHashtable"]))
  (ABHashtable.jinit_0 this)
  this)



