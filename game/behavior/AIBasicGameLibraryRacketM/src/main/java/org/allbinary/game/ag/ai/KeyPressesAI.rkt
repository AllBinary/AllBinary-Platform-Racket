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
  "../../../../../org/allbinary/game/ai/BasicAI.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/util/HashtableUtil.rkt" (HashtableUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define KeyPressesAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.KeyPressesAI")
    (inherit/super jm_processKeyAI_1)
    (field [f_on #f])
    (field [f_keys JR.null])
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ([_index JR.null])
      (let/ec jreturn
        (when (JR.get-field f_on this)
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_keys this)))
                    (let/ec jcontinue
                (super jm_processKeyAI_1 (JR.valueCall (vector-ref (JR.get-field f_keys this) _index) 'jm_intValue_0)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
    (define/public (jm_toggle_0)
    (let ()
      (let/ec jreturn
        (if (JR.send this jm_isOn_0)
            (begin
            (JR.send this jm_setOn_1 #f))
            (begin
            (JR.send this jm_setOn_1 #t))))))
    (define/public (jm_disable_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setOn_1 #f))))
    (define/public (jm_enable_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setOn_1 #t))))
    (define/public (jm_setOn_1 _on)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_on this _on))))
    (define/public (jm_isOn_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_on this)))))))
(define (KeyPressesAI.jclassValue) KeyPressesAI%)
(JR.registerType "KeyPressesAI" KeyPressesAI%)

(JR.registerClass! KeyPressesAI% BasicAI% #f)

(define (KeyPressesAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    (JR.set-field! f_on this #t)
    
    (let ([_objectArray JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_keys this (JR.newArray JR.null (JR.send _hashtable jm_size_0)))
        (set! _objectArray (JR.send (HashtableUtil.jm_getInstance_0) jm_getKeysAsArray_1 _hashtable))
        (set! _size (JR.length _objectArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_keys this) _index (JR.send _hashtable jm_get_1 (vector-ref _objectArray _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (KeyPressesAI.jnew_3 _hashtable _ownerLayerInterface _gameInput)
  (JR.clinitChain BasicAI%)
  (define this (new KeyPressesAI% [jclass "KeyPressesAI"]))
  (KeyPressesAI.jinit_3 this _hashtable _ownerLayerInterface _gameInput)
  this)



