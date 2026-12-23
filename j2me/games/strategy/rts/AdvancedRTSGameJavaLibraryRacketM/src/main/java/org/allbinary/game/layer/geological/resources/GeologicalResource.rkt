#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer.geological.resources

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

(define GeologicalResource%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geological.resources.GeologicalResource")
    (field [f_total 0])
    (field [f_initTotal 0])
    (define/public (jm_init_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTotal_1 (JR.get-field f_initTotal this)))))
    (define/public (jm_add_1 _value)
    (let ([_max JR.null])
      (let/ec jreturn
        (set! _max (Integer.jstatic_MAX_VALUE))
        (if (> (JR.i32 (+ (JR.send this jm_getTotal_0) _value)) _max)
            (begin
            (JR.send this jm_setTotal_1 _max))
            (begin
            (JR.send this jm_setTotal_1 (JR.i32 (+ (JR.send this jm_getTotal_0) _value))))))))
    (define/public (jm_remove_1 _value)
    (let ()
      (let/ec jreturn
        (if (< (JR.i32 (- (JR.send this jm_getTotal_0) _value)) 0)
            (begin
            (JR.send this jm_setTotal_1 0))
            (begin
            (JR.send this jm_setTotal_1 (JR.i32 (- (JR.send this jm_getTotal_0) _value))))))))
    (define/public (jm_getTotal_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_total this)))))
    (define/public (jm_setTotal_1 _total)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_total this _total))))))
(define (GeologicalResource.jclassValue) GeologicalResource%)
(JR.registerType "GeologicalResource" GeologicalResource%)

(define (GeologicalResource.jinit_1 this _initTotal)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_initTotal this _initTotal)
        (JR.send this jm_init_0))))
(define (GeologicalResource.jnew_1 _initTotal)
  (define this (new GeologicalResource% [jclass "GeologicalResource"]))
  (GeologicalResource.jinit_1 this _initTotal)
  this)



