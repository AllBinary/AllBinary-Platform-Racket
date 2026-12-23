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
  "./BasePatrolAI.rkt")
(lazy-require ["../../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_KEY_NUM1)])
(lazy-require ["../../../../../../org/allbinary/game/rand/MyRandomFactory.rkt" (MyRandomFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasePatrolAI.rkt"))

(define RandomPatrolAI%
  (class BasePatrolAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.scroller.RandomPatrolAI")
    (inherit/super jm_update_0 jm_processKeyAI_1)
    (field [f_changedDirection #f])
    (define/public (jm_updateRandomDistance_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentDistance this (JR.send (MyRandomFactory.jm_getInstance_0) jm_getAbsoluteNextInt_1 (JR.valueCall (JR.get-field f_maxDistance this) 'jm_intValue_0))))))
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (super jm_update_0)
        (super jm_processKeyAI_1 (JR.get-field f_keyDirection this))
        (when (JR.get-field f_changedDirection this)
            (begin
            (super jm_processKeyAI_1 (Canvas.jstatic_KEY_NUM1))
            (JR.send this jm_updateRandomDistance_0)
            (JR.set-field! f_changedDirection this #f))))))
    (define/override (jm_nextDirection_0)
    (let ()
      (let/ec jreturn
        (super jm_nextDirection_0)
        (JR.set-field! f_changedDirection this #t))))))
(define (RandomPatrolAI.jclassValue) RandomPatrolAI%)
(JR.registerType "RandomPatrolAI" RandomPatrolAI%)

(JR.registerClass! RandomPatrolAI% BasePatrolAI% #f)

(define (RandomPatrolAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  (BasePatrolAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
    (set-field! f_changedDirection this #t)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_updateRandomDistance_0))))
(define (RandomPatrolAI.jnew_3 _hashtable _ownerLayerInterface _gameInput)
  (JR.clinitChain BasePatrolAI%)
  (define this (new RandomPatrolAI% [jclass "RandomPatrolAI"]))
  (RandomPatrolAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  this)



