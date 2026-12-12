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
;; package org.allbinary.game.ag.layer.hud.basic

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/canvas/Processor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/canvas/Processor.rkt"))

(define NextUnremoveableProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.NextUnremoveableProcessor")
    (field [f_updateMeasurementProcessor JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_updateMeasurementProcessor this) jm_setNextUnremoveableProcess_0))))))
(define (NextUnremoveableProcessor.jclassValue) NextUnremoveableProcessor%)
(JR.registerType "NextUnremoveableProcessor" NextUnremoveableProcessor%)

(JR.registerClass! NextUnremoveableProcessor% Processor% #f)

(define (NextUnremoveableProcessor.jinit_1 this _updateMeasurementProcessor)
  (Processor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_updateMeasurementProcessor this _updateMeasurementProcessor))))
(define (NextUnremoveableProcessor.jnew_1 _updateMeasurementProcessor)
  (JR.clinitChain Processor%)
  (define this (new NextUnremoveableProcessor% [jclass "NextUnremoveableProcessor"]))
  (NextUnremoveableProcessor.jinit_1 this _updateMeasurementProcessor)
  this)



