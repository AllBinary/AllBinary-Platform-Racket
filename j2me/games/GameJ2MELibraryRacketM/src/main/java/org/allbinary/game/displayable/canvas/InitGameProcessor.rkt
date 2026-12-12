#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/canvas/Processor.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/canvas/Processor.rkt"))

(define InitGameProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.InitGameProcessor")
    (field [f_gameCanvas JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (ProgressCanvasFactory.jm_getInstance_0) jm_isInGame_0)
            (begin
            (JR.send (JR.get-field f_gameCanvas this) jm_setProcessGameProcessorInit_0))))))))
(define (InitGameProcessor.jclassValue) InitGameProcessor%)
(JR.registerType "InitGameProcessor" InitGameProcessor%)

(JR.registerClass! InitGameProcessor% Processor% #f)

(define (InitGameProcessor.jinit_1 this _gameCanvas)
  (Processor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gameCanvas this _gameCanvas))))
(define (InitGameProcessor.jnew_1 _gameCanvas)
  (JR.clinitChain Processor%)
  (define this (new InitGameProcessor% [jclass "InitGameProcessor"]))
  (InitGameProcessor.jinit_1 this _gameCanvas)
  this)



