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
;; package org.allbinary.input.event

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define VirtualKeyboardEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.event.VirtualKeyboardEvent")))
(define (VirtualKeyboardEvent.jclassValue) VirtualKeyboardEvent%)
(JR.registerType "VirtualKeyboardEvent" VirtualKeyboardEvent%)

(JR.registerClass! VirtualKeyboardEvent% AllBinaryEventObject% #f)

(define (VirtualKeyboardEvent.jinit_1 this _anyType)
  (AllBinaryEventObject.jinit_1 this _anyType)
    (let ()
      (let/ec jreturn
        (void))))
(define (VirtualKeyboardEvent.jnew_1 _anyType)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new VirtualKeyboardEvent% [jclass "VirtualKeyboardEvent"]))
  (VirtualKeyboardEvent.jinit_1 this _anyType)
  this)



