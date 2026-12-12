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
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define InputProbability%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.InputProbability")
    (field [f_likelyhoodIntegerArray JR.null])
    (field [f_repeatLikelyhoodIntegerArray JR.null])
    (field [f_max 0])
    (field [f_timeDelayHelper JR.null])
    (define/public (jm_getLikelyhoodIntegerArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_likelyhoodIntegerArray this)))))
    (define/public (jm_getRepeatLikelyhoodIntegerArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_repeatLikelyhoodIntegerArray this)))))
    (define/public (jm_getMax_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_max this)))))
    (define/public (jm_getTimeDelayHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeDelayHelper this)))))
    (define/public (jm_toHashtable_0)
    (let ([_hashtable JR.null])
      (let/ec jreturn
        (set! _hashtable (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
        (JR.send _hashtable jm_put_2 (InputProbability.jstatic_INPUT_PROBABILITY) this)
        (jreturn _hashtable))))))
(define (InputProbability.jclassValue) InputProbability%)
(JR.registerType "InputProbability" InputProbability%)

(define InputProbability.jcell_INPUT_PROBABILITY 'jnone)
(define (InputProbability.jstatic_INPUT_PROBABILITY)
  (when (eq? InputProbability.jcell_INPUT_PROBABILITY 'jnone) (set! InputProbability.jcell_INPUT_PROBABILITY (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 0)))
  InputProbability.jcell_INPUT_PROBABILITY)
(define (InputProbability.jsetstatic_INPUT_PROBABILITY value) (set! InputProbability.jcell_INPUT_PROBABILITY value))

(define (InputProbability.jinit_4 this _likelyhoodIntegerArray _repeatLikelyhoodIntegerArray _max _timeDelayHelper)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_likelyhoodIntegerArray this _likelyhoodIntegerArray)
        (JR.set-field! f_repeatLikelyhoodIntegerArray this _repeatLikelyhoodIntegerArray)
        (JR.set-field! f_max this _max)
        (JR.set-field! f_timeDelayHelper this _timeDelayHelper))))
(define (InputProbability.jnew_4 _likelyhoodIntegerArray _repeatLikelyhoodIntegerArray _max _timeDelayHelper)
  (define this (new InputProbability% [jclass "InputProbability"]))
  (InputProbability.jinit_4 this _likelyhoodIntegerArray _repeatLikelyhoodIntegerArray _max _timeDelayHelper)
  this)



