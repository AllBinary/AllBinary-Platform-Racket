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
;; package org.allbinary.business.advertisement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["./GameAdStateFactory.rkt" (GameAdStateFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define BottomLimiter%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.BottomLimiter")
    (field [f_bottom 0])
    (field [f_deltaY 0])
    (field [f_lower 0])
    (field [f_higher 0])
    (define/public (jm_init_2 _lower _higher)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_lower this _lower)
        (JR.set-field! f_higher this _higher))))
    (define/public (jm_update_0)
    (let ([_displayInfo JR.null][_gameAdState JR.null])
      (let/ec jreturn
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (set! _gameAdState (JR.send (GameAdStateFactory.jm_getInstance_0) jm_getCurrentInstance_0))
        (if (JR.send _gameAdState jm_isShowingAt_0)
            (begin
            (JR.set-field! f_deltaY this (JR.get-field f_higher this)))
            (begin
            (JR.set-field! f_deltaY this (JR.get-field f_lower this))))
        (JR.set-field! f_bottom this (JR.i32 (- (JR.send _displayInfo jm_getLastHeight_0) (JR.get-field f_deltaY this)))))))
    (define/public (jm_getDeltaY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_deltaY this)))))
    (define/public (jm_getBottom_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bottom this)))))))
(define (BottomLimiter.jclassValue) BottomLimiter%)
(JR.registerType "BottomLimiter" BottomLimiter%)

(define BottomLimiter.jcell_instance 'jnone)
(define (BottomLimiter.jstatic_instance)
  (when (eq? BottomLimiter.jcell_instance 'jnone) (set! BottomLimiter.jcell_instance (BottomLimiter.jnew_0)))
  BottomLimiter.jcell_instance)
(define (BottomLimiter.jsetstatic_instance value) (set! BottomLimiter.jcell_instance value))

(define (BottomLimiter.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (BottomLimiter.jnew_0)
  (define this (new BottomLimiter% [jclass "BottomLimiter"]))
  (BottomLimiter.jinit_0 this)
  this)

(define (BottomLimiter.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BottomLimiter.jstatic_instance)))))



