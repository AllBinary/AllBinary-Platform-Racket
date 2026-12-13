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
;; package org.allbinary.game.ag.ai

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define NumberInSameGroupSequence%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.NumberInSameGroupSequence")
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE JR.null])
    (field [f_NUMBER_ON_SAME_TEAM_SEQUENCE JR.null])))
(define (NumberInSameGroupSequence.jclassValue) NumberInSameGroupSequence%)
(JR.registerType "NumberInSameGroupSequence" NumberInSameGroupSequence%)

(define (NumberInSameGroupSequence.jinit_0 this)
    
    
    
    
    
    
    
    
    
    
    
    (let ([_smallIntegerSingletonFactory JR.null])
      (let/ec jreturn
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO this (JR.send _smallIntegerSingletonFactory jm_getAt_1 100))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE this (JR.send _smallIntegerSingletonFactory jm_getAt_1 101))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_TWO this (JR.send _smallIntegerSingletonFactory jm_getAt_1 102))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE this (JR.send _smallIntegerSingletonFactory jm_getAt_1 103))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR this (JR.send _smallIntegerSingletonFactory jm_getAt_1 104))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE this (JR.send _smallIntegerSingletonFactory jm_getAt_1 105))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX this (JR.send _smallIntegerSingletonFactory jm_getAt_1 106))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN this (JR.send _smallIntegerSingletonFactory jm_getAt_1 107))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT this (JR.send _smallIntegerSingletonFactory jm_getAt_1 108))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE this (JR.send _smallIntegerSingletonFactory jm_getAt_1 109))
        (JR.set-field! f_NUMBER_ON_SAME_TEAM_SEQUENCE this (vector (JR.get-field f_NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO this) (JR.get-field f_NUMBER_ON_SAME_TEAM_SEQUENCE_ONE this) (JR.get-field f_NUMBER_ON_SAME_TEAM_SEQUENCE_THREE this) (JR.get-field f_NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR this) (JR.get-field f_NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE this) (JR.get-field f_NUMBER_ON_SAME_TEAM_SEQUENCE_SIX this) (JR.get-field f_NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN this) (JR.get-field f_NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT this) (JR.get-field f_NUMBER_ON_SAME_TEAM_SEQUENCE_NINE this))))))
(define (NumberInSameGroupSequence.jnew_0)
  (define this (new NumberInSameGroupSequence% [jclass "NumberInSameGroupSequence"]))
  (NumberInSameGroupSequence.jinit_0 this)
  this)

(define (NumberInSameGroupSequence.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (NumberInSameGroupSequence.jnew_0)))))



