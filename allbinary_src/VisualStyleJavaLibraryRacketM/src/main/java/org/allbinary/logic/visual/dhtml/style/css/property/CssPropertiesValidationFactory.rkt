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
;; package org.allbinary.logic.visual.dhtml.style.css.property

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./CssPropertyData.rkt" (CssPropertyData.jm_getInstance_0)])
(lazy-require ["./CssPropertyValidationFactory.rkt" (CssPropertyValidationFactory.jm_getInstance_1)])
(provide (all-defined-out))

(define CssPropertiesValidationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory")))
(define (CssPropertiesValidationFactory.jclassValue) CssPropertiesValidationFactory%)
(JR.registerType "CssPropertiesValidationFactory" CssPropertiesValidationFactory%)

(define (CssPropertiesValidationFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CssPropertiesValidationFactory.jnew_0)
  (define this (new CssPropertiesValidationFactory% [jclass "CssPropertiesValidationFactory"]))
  (CssPropertiesValidationFactory.jinit_0 this)
  this)

(define (CssPropertiesValidationFactory.jm_getInstance_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "NodeList"))
         ((lambda (_nodeList)
    (let ([_propertiesVector JR.null][_node JR.null][_cssPropertyValidationInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _propertiesVector (BasicArrayListD.jnew_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _node (JR.send _nodeList jm_item_1 _index))
            (when (eq? (JR.send (JR.send _node jm_getNodeName_0) jm_compareTo_1 (JR.get-field f_NAME (CssPropertyData.jm_getInstance_0))) 0)
                (begin
                (set! _cssPropertyValidationInterface (CssPropertyValidationFactory.jm_getInstance_1 _node))
                (JR.send _propertiesVector jm_add_1 _cssPropertyValidationInterface))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _propertiesVector)))) jp1)]
        [else
         ((lambda (_hashMap)
    (let ([_styles JR.null])
      (let/ec jreturn
        (set! _styles (BasicArrayListD.jnew_0))
        (jreturn _styles)))) jp1)]))



