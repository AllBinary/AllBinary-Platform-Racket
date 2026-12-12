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
;; package org.allbinary.graphics.form

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/canvas/Processor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/canvas/Processor.rkt"))

(define FormPlayerGameInputProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.FormPlayerGameInputProcessor")
    (field [f_playerGameInputCompositeInterface JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_playerGameInputCompositeInterface this) jm_getPlayerGameInput_0) jm_update_0))))))
(define (FormPlayerGameInputProcessor.jclassValue) FormPlayerGameInputProcessor%)
(JR.registerType "FormPlayerGameInputProcessor" FormPlayerGameInputProcessor%)

(JR.registerClass! FormPlayerGameInputProcessor% Processor% #f)

(define (FormPlayerGameInputProcessor.jinit_1 this _playerGameInputCompositeInterface)
  (Processor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_playerGameInputCompositeInterface this _playerGameInputCompositeInterface))))
(define (FormPlayerGameInputProcessor.jnew_1 _playerGameInputCompositeInterface)
  (JR.clinitChain Processor%)
  (define this (new FormPlayerGameInputProcessor% [jclass "FormPlayerGameInputProcessor"]))
  (FormPlayerGameInputProcessor.jinit_1 this _playerGameInputCompositeInterface)
  this)



