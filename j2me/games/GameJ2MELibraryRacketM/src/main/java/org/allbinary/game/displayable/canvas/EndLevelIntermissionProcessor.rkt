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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/canvas/Processor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/canvas/Processor.rkt"))

(define EndLevelIntermissionProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.EndLevelIntermissionProcessor")
    (field [f_gameCanvas JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gameCanvas this) jm_processEndLevelIntermissionGameState_0))))))
(define (EndLevelIntermissionProcessor.jclassValue) EndLevelIntermissionProcessor%)
(JR.registerType "EndLevelIntermissionProcessor" EndLevelIntermissionProcessor%)

(JR.registerClass! EndLevelIntermissionProcessor% Processor% #f)

(define (EndLevelIntermissionProcessor.jinit_1 this _gameCanvas)
  (Processor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gameCanvas this _gameCanvas))))
(define (EndLevelIntermissionProcessor.jnew_1 _gameCanvas)
  (JR.clinitChain Processor%)
  (define this (new EndLevelIntermissionProcessor% [jclass "EndLevelIntermissionProcessor"]))
  (EndLevelIntermissionProcessor.jinit_1 this _gameCanvas)
  this)



