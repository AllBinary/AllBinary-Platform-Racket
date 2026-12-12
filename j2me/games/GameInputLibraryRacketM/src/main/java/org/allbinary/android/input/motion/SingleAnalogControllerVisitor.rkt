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
;; package org.allbinary.android.input.motion

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./AnalogControllerVisitor.rkt")
(lazy-require ["../../../../../org/allbinary/game/input/analog/AnalogLocationInputFactory.rkt" (AnalogLocationInputFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AnalogControllerVisitor.rkt"))

(define SingleAnalogControllerVisitor%
  (class AnalogControllerVisitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.input.motion.SingleAnalogControllerVisitor")
    (field [f_playerInputId 0])
    (define/override (jm_process_2 _allbinaryLayerManager _analogLocationInputProcessor)
    (let ([_analogLocationInput JR.null])
      (let/ec jreturn
        (set! _analogLocationInput (JR.send (AnalogLocationInputFactory.jm_getInstance_0) jm_getInstanceForPlayer_1 (JR.get-field f_playerInputId this)))
        (JR.send _analogLocationInputProcessor jm_process_2 _allbinaryLayerManager _analogLocationInput))))))
(define (SingleAnalogControllerVisitor.jclassValue) SingleAnalogControllerVisitor%)
(JR.registerType "SingleAnalogControllerVisitor" SingleAnalogControllerVisitor%)

(JR.registerClass! SingleAnalogControllerVisitor% AnalogControllerVisitor% #f)

(define (SingleAnalogControllerVisitor.jinit_1 this _playerInputId)
  (AnalogControllerVisitor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_playerInputId this _playerInputId))))
(define (SingleAnalogControllerVisitor.jnew_1 _playerInputId)
  (JR.clinitChain AnalogControllerVisitor%)
  (define this (new SingleAnalogControllerVisitor% [jclass "SingleAnalogControllerVisitor"]))
  (SingleAnalogControllerVisitor.jinit_1 this _playerInputId)
  this)



