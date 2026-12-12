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
;; package org.allbinary.view.event

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define ViewPositionEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.view.event.ViewPositionEvent")))
(define (ViewPositionEvent.jclassValue) ViewPositionEvent%)
(JR.registerType "ViewPositionEvent" ViewPositionEvent%)

(JR.registerClass! ViewPositionEvent% AllBinaryEventObject% #f)

(define (ViewPositionEvent.jinit_1 this _anyType)
  (AllBinaryEventObject.jinit_1 this _anyType)
    (let ()
      (let/ec jreturn
        (void))))
(define (ViewPositionEvent.jnew_1 _anyType)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new ViewPositionEvent% [jclass "ViewPositionEvent"]))
  (ViewPositionEvent.jinit_1 this _anyType)
  this)



