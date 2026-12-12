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

(define TempHorizontalFormProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.TempHorizontalFormProcessor")
    (field [f_scrollCurrentSelectionForm JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_scrollCurrentSelectionForm this) jm_processTempHorizontalForm_0)
        (JR.set-field! f_processor (JR.get-field f_scrollCurrentSelectionForm this) (Processor.jm_getInstance_0)))))))
(define (TempHorizontalFormProcessor.jclassValue) TempHorizontalFormProcessor%)
(JR.registerType "TempHorizontalFormProcessor" TempHorizontalFormProcessor%)

(JR.registerClass! TempHorizontalFormProcessor% Processor% #f)

(define (TempHorizontalFormProcessor.jinit_1 this _scrollCurrentSelectionForm)
  (Processor.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scrollCurrentSelectionForm this _scrollCurrentSelectionForm))))
(define (TempHorizontalFormProcessor.jnew_1 _scrollCurrentSelectionForm)
  (JR.clinitChain Processor%)
  (define this (new TempHorizontalFormProcessor% [jclass "TempHorizontalFormProcessor"]))
  (TempHorizontalFormProcessor.jinit_1 this _scrollCurrentSelectionForm)
  this)



