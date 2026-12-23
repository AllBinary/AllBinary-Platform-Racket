#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer.capital.event

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./CapitalEventHandler.rkt" (CapitalEventHandler.jnew_0)])
(provide (all-defined-out))

(define CapitalEventHandlerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory")))
(define (CapitalEventHandlerFactory.jclassValue) CapitalEventHandlerFactory%)
(JR.registerType "CapitalEventHandlerFactory" CapitalEventHandlerFactory%)

(define CapitalEventHandlerFactory.jclinit_done #f)
(define (CapitalEventHandlerFactory.jclinit)
  (unless CapitalEventHandlerFactory.jclinit_done
    (set! CapitalEventHandlerFactory.jclinit_done #t)
    (CapitalEventHandlerFactory.jinitializer)))

(JR.registerClass! CapitalEventHandlerFactory% #f CapitalEventHandlerFactory.jclinit)

(define CapitalEventHandlerFactory.jcell_capitalEventHandlerArray 'jnone)
(define (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray)
  (CapitalEventHandlerFactory.jclinit)
  (when (eq? CapitalEventHandlerFactory.jcell_capitalEventHandlerArray 'jnone) (set! CapitalEventHandlerFactory.jcell_capitalEventHandlerArray (JR.newArray JR.null 10)))
  CapitalEventHandlerFactory.jcell_capitalEventHandlerArray)
(define (CapitalEventHandlerFactory.jsetstatic_capitalEventHandlerArray value)
  (CapitalEventHandlerFactory.jclinit) (set! CapitalEventHandlerFactory.jcell_capitalEventHandlerArray value))

(define (CapitalEventHandlerFactory.jinit_0 this)
  (void))
(define (CapitalEventHandlerFactory.jnew_0)
  (CapitalEventHandlerFactory.jclinit)
  (define this (new CapitalEventHandlerFactory% [jclass "CapitalEventHandlerFactory"]))
  (CapitalEventHandlerFactory.jinit_0 this)
  this)

(define (CapitalEventHandlerFactory.jm_getInstance_1 _groupInterface)
  (CapitalEventHandlerFactory.jclinit)
    (let ([_groupId JR.null])
      (let/ec jreturn
        (set! _groupId (JR.castIntegral 'INT (JR.send _groupInterface jm_getGroupId_0)))
        (jreturn (vector-ref (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) _groupId)))))

(define (CapitalEventHandlerFactory.jm_removeAll_0)
  (CapitalEventHandlerFactory.jclinit)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.length (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send (vector-ref (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) _index) jm_removeAllListeners_0))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))

(define (CapitalEventHandlerFactory.jinitializer)
    (let ([_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index (JR.i32 (- (JR.length (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray)) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (vector-set! (CapitalEventHandlerFactory.jstatic_capitalEventHandlerArray) _index (CapitalEventHandler.jnew_0)))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))



