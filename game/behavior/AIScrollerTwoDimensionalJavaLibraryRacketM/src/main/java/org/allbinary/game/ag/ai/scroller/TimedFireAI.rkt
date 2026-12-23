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
;; package org.allbinary.game.ag.ai.scroller

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/ai/BasicAI.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_NUM1)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define TimedFireAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.scroller.TimedFireAI")
    (inherit/super jm_processKeyAI_1)
    (field [f_maxFireDelayTimeHelper JR.null])
    (field [f_delay 0])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_timeFiredInterface JR.null])
      (let/ec jreturn
        (set! _timeFiredInterface (JR.send this jm_getOwnerLayerInterface_0))
        (when (and (JR.send (JR.get-field f_maxFireDelayTimeHelper this) jm_isTime_1 (JR.get-field f_startTime (GameTickTimeDelayHelperFactory.jm_getInstance_0))) (< (JR.i64 (+ (JR.send _timeFiredInterface jm_getLastFireTime_0) (JR.get-field f_delay (JR.get-field f_maxFireDelayTimeHelper this)))) (JR.send (JR.get-field f_maxFireDelayTimeHelper this) jm_getStartTime_0)))
            (begin
            (super jm_processKeyAI_1 (Canvas.jstatic_KEY_NUM1))
            (JR.set-field! f_delay (JR.get-field f_maxFireDelayTimeHelper this) (JR.get-field f_delay this)))))))))
(define (TimedFireAI.jclassValue) TimedFireAI%)
(JR.registerType "TimedFireAI" TimedFireAI%)

(JR.registerClass! TimedFireAI% BasicAI% #f)

(define TimedFireAI.jcell_TIME 'jnone)
(define (TimedFireAI.jstatic_TIME)
  (JR.clinitChain BasicAI%)
  (when (eq? TimedFireAI.jcell_TIME 'jnone) (set! TimedFireAI.jcell_TIME (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 1)))
  TimedFireAI.jcell_TIME)
(define (TimedFireAI.jsetstatic_TIME value)
  (JR.clinitChain BasicAI%) (set! TimedFireAI.jcell_TIME value))

(define (TimedFireAI.jinit_3 this _delay _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    (set-field! f_maxFireDelayTimeHelper this (TimeDelayHelper.jnew_1 0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_delay this _delay))))
(define (TimedFireAI.jnew_3 _delay _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new TimedFireAI% [jclass "TimedFireAI"]))
  (TimedFireAI.jinit_3 this _delay _ownerLayerInterface _gameInput)
  this)



