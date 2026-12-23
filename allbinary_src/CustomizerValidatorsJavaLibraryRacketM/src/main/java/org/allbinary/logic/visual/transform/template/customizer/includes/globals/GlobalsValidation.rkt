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
;; package org.allbinary.logic.visual.transform.template.customizer.includes.globals

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontView.rkt" (StoreFrontView.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./GlobalsData.rkt" (GlobalsData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define GlobalsValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsValidation")
    (field [f_logUtil JR.null])
    (field [f_storeFrontInterface JR.null])
    (define/override (jm_isValid_0)
    (let ([_valid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (jreturn _valid)))))
    (define/override (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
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
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (GlobalsData.jstatic_NAME)))
        (JR.send _node jm_appendChild_1 (JR.send (StoreFrontView.jnew_1 (JR.get-field f_storeFrontInterface this)) jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (GlobalsValidation.jclassValue) GlobalsValidation%)
(JR.registerType "GlobalsValidation" GlobalsValidation%)

(JR.registerClass! GlobalsValidation% Validation% #f)

(define (GlobalsValidation.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_storeName)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName))))) jp1)]
        [else
         ((lambda (_document)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (CommonStrings.jm_getInstance_0))))))) jp1)]))

(define (GlobalsValidation.jnew_1 jp1)
  (JR.clinitChain Validation%)
  (define this (new GlobalsValidation% [jclass "GlobalsValidation"]))
  (GlobalsValidation.jinit_1 this jp1)
  this)



