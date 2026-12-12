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
;; package org.allbinary.game.ag.ai.tactical

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/ai/BasicAI.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_UP Canvas.jstatic_DOWN Canvas.jstatic_LEFT Canvas.jstatic_RIGHT Canvas.jstatic_KEY_NUM1 Canvas.jstatic_KEY_NUM7 Canvas.jstatic_KEY_NUM9)])
(lazy-require ["../../../../../../org/allbinary/game/rand/MyRandomFactory.rkt" (MyRandomFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory.rkt" (GameTickTimeDelayHelperFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define BasicRandomAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.tactical.BasicRandomAI")
    (field [f_i_random 0])
    (field [f_inputProbability JR.null])
    (field [f_visitor JR.null])
    (field [f_keyArray JR.null])
    (field [f_myRandomFactory JR.null])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_repeat JR.null][_repeatLikelyhoodIntegerArray JR.null][_likelyhoodIntegerArray JR.null][_size JR.null][_likelyhoodIntegerKeyArray JR.null][_key JR.null][_index JR.null])
      (let/ec jreturn
        (when (JR.send (JR.send (JR.get-field f_inputProbability this) jm_getTimeDelayHelper_0) jm_isTime_1 (JR.get-field f_startTime (GameTickTimeDelayHelperFactory.jm_getInstance_0)))
            (begin
            (JR.set-field! f_i_random this (JR.send (JR.get-field f_myRandomFactory this) jm_getAbsoluteNextInt_1 (JR.send (JR.get-field f_inputProbability this) jm_getMax_0)))
            (set! _repeat #f)
            (set! _repeatLikelyhoodIntegerArray (JR.send (JR.get-field f_inputProbability this) jm_getRepeatLikelyhoodIntegerArray_0))
            (when (and (not (= (JR.send this jm_getLastKey_0) (JR.i32 (- 1)))) (>= (JR.valueCall (vector-ref _repeatLikelyhoodIntegerArray (JR.send this jm_getLastKey_0)) 'jm_intValue_0) (JR.get-field f_i_random this)))
                (begin
                (set! _repeat #t)))
            (when (not _repeat)
                (begin
                (set! _likelyhoodIntegerArray (JR.send (JR.get-field f_inputProbability this) jm_getLikelyhoodIntegerArray_0))
                (JR.set-field! f_i_random this (JR.send (JR.get-field f_myRandomFactory this) jm_getAbsoluteNextInt_1 (JR.send (JR.get-field f_inputProbability this) jm_getMax_0)))
                (set! _size (JR.length (JR.get-field f_keyArray this)))
                (set! _likelyhoodIntegerKeyArray JR.null)
                (begin
                    (set! _index 0)
                    (let/ec jbreak (let jloop () (when (< _index _size)
                        (let/ec jcontinue
                    (set! _key (vector-ref (JR.get-field f_keyArray this) _index))
                    (set! _likelyhoodIntegerKeyArray (vector-ref _likelyhoodIntegerArray _key))
                    (when (and (>= (JR.length _likelyhoodIntegerArray) _key) (not (JR.null? (vector-ref _likelyhoodIntegerKeyArray 0))))
                        (begin
                        (when (and (>= (JR.get-field f_i_random this) (JR.valueCall (vector-ref _likelyhoodIntegerKeyArray 0) 'jm_intValue_0)) (< (JR.get-field f_i_random this) (JR.valueCall (vector-ref _likelyhoodIntegerKeyArray 1) 'jm_intValue_0)))
                            (begin
                            (JR.send this jm_setLastKey_1 _key)
                            (jbreak (void)))))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
            (JR.send (JR.get-field f_visitor this) jm_visit_1 this))))))))
(define (BasicRandomAI.jclassValue) BasicRandomAI%)
(JR.registerType "BasicRandomAI" BasicRandomAI%)

(JR.registerClass! BasicRandomAI% BasicAI% #f)

(define (BasicRandomAI.jinit_4 this _ownerLayerInterface _gameInput _inputProbability _visitor)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    (JR.set-field! f_i_random this 0)
    
    
    (JR.set-field! f_keyArray this (JR.typedArray #\I (vector (Canvas.jstatic_UP) (Canvas.jstatic_DOWN) (Canvas.jstatic_LEFT) (Canvas.jstatic_RIGHT) (Canvas.jstatic_KEY_NUM1) (Canvas.jstatic_KEY_NUM7) (Canvas.jstatic_KEY_NUM9))))
    (JR.set-field! f_myRandomFactory this (MyRandomFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_inputProbability this _inputProbability)
        (JR.set-field! f_visitor this _visitor))))
(define (BasicRandomAI.jnew_4 _ownerLayerInterface _gameInput _inputProbability _visitor)
  (JR.clinitChain BasicAI%)
  (define this (new BasicRandomAI% [jclass "BasicRandomAI"]))
  (BasicRandomAI.jinit_4 this _ownerLayerInterface _gameInput _inputProbability _visitor)
  this)



