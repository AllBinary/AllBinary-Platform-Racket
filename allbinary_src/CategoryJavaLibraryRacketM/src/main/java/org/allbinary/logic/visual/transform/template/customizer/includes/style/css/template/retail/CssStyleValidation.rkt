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
  "../../../../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/visual/dhtml/style/StyleData.rkt" (StyleData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/visual/dhtml/style/StylesData.rkt" (StylesData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/visual/dhtml/style/StylesValidationFactory.rkt" (StylesValidationFactory.jm_getInstance_0 StylesValidationFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"))
(provide (all-from-out "../../../../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define CssStyleValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation")
    (field [f_logUtil JR.null])
    (field [f_cssStyleElementVector JR.null])
    (define/override (jm_isValid_0)
    (let ([_isValid JR.null][_size JR.null][_styleValidationInterface JR.null][_i JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _isValid #t)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (set! _size (JR.send (JR.get-field f_cssStyleElementVector this) jm_size_0))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _styleValidationInterface (JR.send (JR.get-field f_cssStyleElementVector this) jm_get_1 _i))
                (when (not (JR.valueCall (JR.send _styleValidationInterface jm_isValid_0) 'jm_booleanValue_0))
                    (begin
                    (set! _isValid #f))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "End: " (JR.str _isValid)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (jreturn _isValid)))))
    (define/override (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/override (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_styleNode JR.null][_size JR.null][_styleDomNodeInterface JR.null][_i JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_NAME (StylesData.jm_getInstance_0))))
        (set! _styleNode (JR.send _document jm_createElement_1 (JR.get-field f_NAME (StyleData.jm_getInstance_0))))
        (JR.send _node jm_appendChild_1 _styleNode)
        (set! _size (JR.send (JR.get-field f_cssStyleElementVector this) jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _styleDomNodeInterface (JR.send (JR.get-field f_cssStyleElementVector this) jm_get_1 _i))
            (JR.send _styleNode jm_appendChild_1 (JR.send _styleDomNodeInterface jm_toXmlNode_1 _document)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node))))))
(define (CssStyleValidation.jclassValue) CssStyleValidation%)
(JR.registerType "CssStyleValidation" CssStyleValidation%)

(JR.registerClass! CssStyleValidation% Validation% #f)

(define (CssStyleValidation.jinit_0 this)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cssStyleElementVector this (BasicArrayListD.jnew_0)))))
(define (CssStyleValidation.jnew_0)
  (JR.clinitChain Validation%)
  (define this (new CssStyleValidation% [jclass "CssStyleValidation"]))
  (CssStyleValidation.jinit_0 this)
  this)

(define (CssStyleValidation.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Document"))
         ((lambda (_document)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cssStyleElementVector this (JR.send (StylesValidationFactory.jm_getInstance_0) jm_getInstance_1 _document))))) jp1)]
        [else
         ((lambda (_hashMap)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cssStyleElementVector this (StylesValidationFactory.jm_getInstance_1 _hashMap))))) jp1)]))

(define (CssStyleValidation.jnew_1 jp1)
  (JR.clinitChain Validation%)
  (define this (new CssStyleValidation% [jclass "CssStyleValidation"]))
  (CssStyleValidation.jinit_1 this jp1)
  this)



