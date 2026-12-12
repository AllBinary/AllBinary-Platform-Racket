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
;; package org.allbinary.graphics.displayable.event

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define DisplayChangeEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.displayable.event.DisplayChangeEvent")))
(define (DisplayChangeEvent.jclassValue) DisplayChangeEvent%)
(JR.registerType "DisplayChangeEvent" DisplayChangeEvent%)

(JR.registerClass! DisplayChangeEvent% AllBinaryEventObject% #f)

(define (DisplayChangeEvent.jinit_1 this _anyType)
  (AllBinaryEventObject.jinit_1 this _anyType)
    (let ()
      (let/ec jreturn
        (void))))
(define (DisplayChangeEvent.jnew_1 _anyType)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new DisplayChangeEvent% [jclass "DisplayChangeEvent"]))
  (DisplayChangeEvent.jinit_1 this _anyType)
  this)



