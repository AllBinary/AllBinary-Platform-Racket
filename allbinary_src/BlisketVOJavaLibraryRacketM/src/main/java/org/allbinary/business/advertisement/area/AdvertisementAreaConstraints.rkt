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
;; package org.allbinary.business.advertisement.area

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./AdvertisementAreaConstraintsInterface.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../org/allbinary/logic/control/contraints/display/browser/DisplayInBrowserContraints.rkt" (DisplayInBrowserContraints.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/control/contraints/size/TwoDimensionalConstraint.rkt" (TwoDimensionalConstraint.jnew_1)])
(lazy-require ["./AdvertisementAreaData.rkt" (AdvertisementAreaData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementAreaConstraintsInterface.rkt"))

(define AdvertisementAreaConstraints%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.area.AdvertisementAreaConstraints")
    (field [f_displayInBrowserContraintsInterface JR.null])
    (field [f_twoDimensionConstraintsInterface JR.null])
    (define/public (jm_setDisplayInBrowserContraints_1 _displayInBrowserContraintsInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_displayInBrowserContraintsInterface this _displayInBrowserContraintsInterface))))
    (define/public (jm_getTwoDimensionContraints_1 _twoDimensionConstraintsInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_twoDimensionConstraintsInterface this _twoDimensionConstraintsInterface))))
    (define/public (jm_getDisplayInBrowserContraints_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_displayInBrowserContraintsInterface this)))))
    (define/public (jm_getTwoDimensionContraints_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_twoDimensionConstraintsInterface this)))))))
(define (AdvertisementAreaConstraints.jclassValue) AdvertisementAreaConstraints%)
(JR.registerType "AdvertisementAreaConstraints" AdvertisementAreaConstraints%)

(define (AdvertisementAreaConstraints.jinit_1 this _document)
    
    
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (AdvertisementAreaData.jm_getInstance_0)) (JR.send _document jm_getChildNodes_0)))
        (JR.set-field! f_displayInBrowserContraintsInterface this (DisplayInBrowserContraints.jnew_1 _node))
        (JR.set-field! f_twoDimensionConstraintsInterface this (TwoDimensionalConstraint.jnew_1 _node)))))
(define (AdvertisementAreaConstraints.jnew_1 _document)
  (define this (new AdvertisementAreaConstraints% [jclass "AdvertisementAreaConstraints"]))
  (AdvertisementAreaConstraints.jinit_1 this _document)
  this)



