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
;; package org.allbinary.logic.util.queue

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define BasicQueue%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.queue.BasicQueue")
    (field [f_queueVector JR.null])
    (define/public (jm_offer_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_queueVector this) jm_add_1 _anyType)
        (jreturn #t))))
    (define/public (jm_remove_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_queueVector this) jm_remove_1 _anyType))))
    (define/public (jm_removeLast_0)
    (let ([_anyType JR.null])
      (let/ec jreturn
        (set! _anyType (JR.send (JR.get-field f_queueVector this) jm_get_1 (JR.i32 (- (JR.send (JR.get-field f_queueVector this) jm_size_0) 1))))
        (JR.send (JR.get-field f_queueVector this) jm_remove_1 _anyType)
        (jreturn _anyType))))))
(define (BasicQueue.jclassValue) BasicQueue%)
(JR.registerType "BasicQueue" BasicQueue%)

(define (BasicQueue.jinit_0 this)
    (set-field! f_queueVector this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasicQueue.jnew_0)
  (define this (new BasicQueue% [jclass "BasicQueue"]))
  (BasicQueue.jinit_0 this)
  this)



