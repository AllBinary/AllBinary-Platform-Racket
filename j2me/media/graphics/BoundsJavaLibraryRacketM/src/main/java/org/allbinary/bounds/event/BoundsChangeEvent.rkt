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
;; package org.allbinary.bounds.event

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/AllBinaryEventObject.rkt"))

(define BoundsChangeEvent%
  (class AllBinaryEventObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.bounds.event.BoundsChangeEvent")
    (define/public (jm_getRectangle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getSource_0)))))))
(define (BoundsChangeEvent.jclassValue) BoundsChangeEvent%)
(JR.registerType "BoundsChangeEvent" BoundsChangeEvent%)

(JR.registerClass! BoundsChangeEvent% AllBinaryEventObject% #f)

(define (BoundsChangeEvent.jinit_1 this _rectangle)
  (AllBinaryEventObject.jinit_1 this _rectangle)
    (let ()
      (let/ec jreturn
        (void))))
(define (BoundsChangeEvent.jnew_1 _rectangle)
  (JR.clinitChain AllBinaryEventObject%)
  (define this (new BoundsChangeEvent% [jclass "BoundsChangeEvent"]))
  (BoundsChangeEvent.jinit_1 this _rectangle)
  this)



