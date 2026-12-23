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
;; package org.allbinary.logic.visual.dhtml.style.css

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./CssElementValidationFactory.rkt" (CssElementValidationFactory.jm_getInstance_1)])
(provide (all-defined-out))

(define CssElementsValidationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory")))
(define (CssElementsValidationFactory.jclassValue) CssElementsValidationFactory%)
(JR.registerType "CssElementsValidationFactory" CssElementsValidationFactory%)

(define (CssElementsValidationFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CssElementsValidationFactory.jnew_0)
  (define this (new CssElementsValidationFactory% [jclass "CssElementsValidationFactory"]))
  (CssElementsValidationFactory.jinit_0 this)
  this)

(define (CssElementsValidationFactory.jm_getInstance_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "BasicArrayList"))
         ((lambda (_cssElementStyleNodeList)
    (let ([_styles JR.null][_size JR.null][_cssElementStyleNode JR.null][_cssValidationInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _styles (BasicArrayListD.jnew_0))
        (set! _size (JR.send _cssElementStyleNodeList jm_size_0))
        (set! _cssElementStyleNode JR.null)
        (set! _cssValidationInterface JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _cssElementStyleNode (JR.send _cssElementStyleNodeList jm_get_1 _index))
            (set! _cssValidationInterface (CssElementValidationFactory.jm_getInstance_1 _cssElementStyleNode))
            (JR.send _styles jm_add_1 _cssValidationInterface))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _styles)))) jp1)]
        [else
         ((lambda (_hashMap)
    (let ([_styles JR.null])
      (let/ec jreturn
        (set! _styles (BasicArrayListD.jnew_0))
        (jreturn _styles)))) jp1)]))



