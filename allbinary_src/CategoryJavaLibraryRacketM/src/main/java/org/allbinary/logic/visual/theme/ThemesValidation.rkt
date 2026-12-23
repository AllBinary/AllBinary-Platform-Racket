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
;; package org.allbinary.logic.visual.theme

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./ThemesData.rkt" (ThemesData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/control/validate/Validation.rkt"))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define ThemesValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.theme.ThemesValidation")
    (field [f_themeVector JR.null])
    (define/override (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/override (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_size JR.null][_themeDomNodeInterface JR.null][_i JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_NAME (ThemesData.jm_getInstance_0))))
        (set! _size (JR.send (JR.get-field f_themeVector this) jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _themeDomNodeInterface (JR.send (JR.get-field f_themeVector this) jm_get_1 _i))
            (JR.send _node jm_appendChild_1 (JR.send _themeDomNodeInterface jm_toXmlNode_1 _document)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node))))))
(define (ThemesValidation.jclassValue) ThemesValidation%)
(JR.registerType "ThemesValidation" ThemesValidation%)

(JR.registerClass! ThemesValidation% Validation% #f)

(define (ThemesValidation.jinit_0 this)
  (Validation.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_themeVector this (BasicArrayListD.jnew_0)))))
(define (ThemesValidation.jnew_0)
  (JR.clinitChain Validation%)
  (define this (new ThemesValidation% [jclass "ThemesValidation"]))
  (ThemesValidation.jinit_0 this)
  this)

(define (ThemesValidation.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
  (Validation.jinit_0 this)
    
    (let ()
      (let/ec jreturn (void)))) jp1)]
        [else
         ((lambda (_hashMap)
  (Validation.jinit_0 this)
    
    (let ()
      (let/ec jreturn (void)))) jp1)]))

(define (ThemesValidation.jnew_1 jp1)
  (JR.clinitChain Validation%)
  (define this (new ThemesValidation% [jclass "ThemesValidation"]))
  (ThemesValidation.jinit_1 this jp1)
  this)



