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
;; package org.allbinary.logic.visual.dhtml.style.css.property.font

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt"
  "./FontFamilyView.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./FontFamilyView.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))

(define FontFamilyValidation%
  (class FontFamilyView%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyValidation")
    (field [f_logUtil JR.null])
    (define/public (jm_isValid_0)
    (let ([_valid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate data" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "FontFamilyValidation" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "CssValidation: " (JR.str _valid)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (jreturn _valid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation info error" this "validationInfo()" _e)))
            (jreturn "Error Validating Data")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Css Font Family Property Validation Error")
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (FontFamilyValidation.jclassValue) FontFamilyValidation%)
(JR.registerType "FontFamilyValidation" FontFamilyValidation%)

(JR.registerClass! FontFamilyValidation% FontFamilyView% #f)

(define (FontFamilyValidation.jinit_0 this)
  (FontFamilyView.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (FontFamilyValidation.jnew_0)
  (JR.clinitChain FontFamilyView%)
  (define this (new FontFamilyValidation% [jclass "FontFamilyValidation"]))
  (FontFamilyValidation.jinit_0 this)
  this)

(define (FontFamilyValidation.jinit_1 this _node)
  (FontFamilyView.jinit_1 this _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (FontFamilyValidation.jnew_1 _node)
  (JR.clinitChain FontFamilyView%)
  (define this (new FontFamilyValidation% [jclass "FontFamilyValidation"]))
  (FontFamilyValidation.jinit_1 this _node)
  this)



