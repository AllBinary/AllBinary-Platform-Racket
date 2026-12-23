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
;; package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

(require racket/class racket/lazy-require
  "../../../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"
  "../../../../../../../../../../../../java/lang/Boolean.rkt"
  "./CssStyleValidation.rkt")
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/visual/dhtml/style/StyleData.rkt" (StyleData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/visual/dhtml/style/StylesData.rkt" (StylesData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/visual/dhtml/style/color/ColorsView.rkt" (ColorsView.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./CssStyleValidation.rkt"))
(provide (all-from-out "../../../../../../../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))
(provide (all-from-out "../../../../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define EditCssStyleValidation%
  (class CssStyleValidation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.EditCssStyleValidation")
    (define/override (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_isValid_0)))))
    (define/override (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_validationInfo_0)))))
    (define/override (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_styleNode JR.null][_size JR.null][_styleDomNodeInterface JR.null][_i JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_NAME (StylesData.jm_getInstance_0))))
        (set! _styleNode (JR.send _document jm_createElement_1 (JR.get-field f_NAME (StyleData.jm_getInstance_0))))
        (JR.send _node jm_appendChild_1 _styleNode)
        (JR.send _styleNode jm_appendChild_1 (JR.send (ColorsView.jnew_0) jm_toXmlNode_1 _document))
        (set! _size (JR.send (JR.get-field f_cssStyleElementVector this) jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _styleDomNodeInterface (JR.send (JR.get-field f_cssStyleElementVector this) jm_get_1 _i))
            (JR.send _styleNode jm_appendChild_1 (JR.send _styleDomNodeInterface jm_toXmlNode_1 _document)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node))))))
(define (EditCssStyleValidation.jclassValue) EditCssStyleValidation%)
(JR.registerType "EditCssStyleValidation" EditCssStyleValidation%)

(JR.registerClass! EditCssStyleValidation% CssStyleValidation% #f)

(define (EditCssStyleValidation.jinit_0 this)
  (CssStyleValidation.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (EditCssStyleValidation.jnew_0)
  (JR.clinitChain CssStyleValidation%)
  (define this (new EditCssStyleValidation% [jclass "EditCssStyleValidation"]))
  (EditCssStyleValidation.jinit_0 this)
  this)

(define (EditCssStyleValidation.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Document"))
         ((lambda (_document)
  (CssStyleValidation.jinit_1 this _document)
    (let ()
      (let/ec jreturn
        (void)))) jp1)]
        [else
         ((lambda (_hashMap)
  (CssStyleValidation.jinit_1 this _hashMap)
    (let ()
      (let/ec jreturn
        (void)))) jp1)]))

(define (EditCssStyleValidation.jnew_1 jp1)
  (JR.clinitChain CssStyleValidation%)
  (define this (new EditCssStyleValidation% [jclass "EditCssStyleValidation"]))
  (EditCssStyleValidation.jinit_1 this jp1)
  this)



