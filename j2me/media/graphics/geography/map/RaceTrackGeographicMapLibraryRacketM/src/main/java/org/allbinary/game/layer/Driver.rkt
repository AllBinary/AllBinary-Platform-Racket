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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["./Aggression.rkt" (Aggression.jnew_3)])
(provide (all-defined-out))

(define Driver%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.Driver")
    (field [f_turnSpeed JR.null])
    (field [f_trackPathSelectionSkill JR.null])
    (field [f_aggression JR.null])
    (define/public (jm_getTurnSpeed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_turnSpeed this)))))
    (define/public (jm_setTurnSpeed_1 _turnSpeed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_turnSpeed this _turnSpeed))))
    (define/public (jm_getTrackPathSelectionSkill_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_trackPathSelectionSkill this)))))
    (define/public (jm_setTrackPathSelectionSkill_1 _trackPathSelectionSkill)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_trackPathSelectionSkill this _trackPathSelectionSkill))))
    (define/public (jm_getAggression_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_aggression this)))))
    (define/public (jm_setAggression_1 _aggression)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_aggression this _aggression))))))
(define (Driver.jclassValue) Driver%)
(JR.registerType "Driver" Driver%)

(define Driver.jcell_NULL_DRIVER 'jnone)
(define (Driver.jstatic_NULL_DRIVER)
  (when (eq? Driver.jcell_NULL_DRIVER 'jnone) (set! Driver.jcell_NULL_DRIVER (Driver.jnew_3 (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0) (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0) (Aggression.jnew_3 (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0) (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0) (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0)))))
  Driver.jcell_NULL_DRIVER)
(define (Driver.jsetstatic_NULL_DRIVER value) (set! Driver.jcell_NULL_DRIVER value))

(define (Driver.jinit_3 this _turnSpeed _trackPathSelectionSkill _aggression)
    (set-field! f_turnSpeed this (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0))
    (set-field! f_trackPathSelectionSkill this (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setTurnSpeed_1 _turnSpeed)
        (JR.send this jm_setTrackPathSelectionSkill_1 _trackPathSelectionSkill)
        (JR.set-field! f_aggression this _aggression))))
(define (Driver.jnew_3 _turnSpeed _trackPathSelectionSkill _aggression)
  (define this (new Driver% [jclass "Driver"]))
  (Driver.jinit_3 this _turnSpeed _trackPathSelectionSkill _aggression)
  this)



