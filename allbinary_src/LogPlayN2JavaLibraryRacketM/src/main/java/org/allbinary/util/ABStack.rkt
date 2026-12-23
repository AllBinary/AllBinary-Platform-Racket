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
  "../../../java/util/Stack.rkt")
(provide (all-defined-out))

(define ABStack%
  (class Stack%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.ABStack")
    (define/override (jm_push_1 _item)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_push_1 _item)))))
    (define/override (jm_pop_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_pop_0)))))
    (define/override (jm_peek_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_peek_0)))))
    (define/override (jm_empty_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_empty_0)))))
    (define/override (jm_search_1 _obj)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_search_1 _obj)))))
    (define/override (jm_removeElement_1 _obj)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_removeElement_1 _obj)))))))
(define (ABStack.jclassValue) ABStack%)
(JR.registerType "ABStack" ABStack%)

(define (ABStack.jinit_0 this)
  (void))
(define (ABStack.jnew_0)
  (define this (new ABStack% [jclass "ABStack"]))
  (ABStack.jinit_0 this)
  this)



