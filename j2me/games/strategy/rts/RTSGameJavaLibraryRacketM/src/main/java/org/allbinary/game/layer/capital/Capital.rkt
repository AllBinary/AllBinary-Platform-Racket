#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
;; package org.allbinary.game.layer.capital

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define Capital%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.capital.Capital")
    (field [f_value 0])
    (define/public (jm_getTotalMoney_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_removeMoney_1 _points)
    (let ()
      (let/ec jreturn
        (JR.update! (JR.get-field f_value this) jold (JR.i32 (- jold _points))))))
    (define/public (jm_addMoney_1 _points)
    (let ()
      (let/ec jreturn
        (JR.update! (JR.get-field f_value this) jold (JR.i32 (+ jold _points))))))))
(define (Capital.jclassValue) Capital%)
(JR.registerType "Capital" Capital%)

(define (Capital.jinit_0 this)
    
    (let ()
      (let/ec jreturn (void))))
(define (Capital.jnew_0)
  (define this (new Capital% [jclass "Capital"]))
  (Capital.jinit_0 this)
  this)



