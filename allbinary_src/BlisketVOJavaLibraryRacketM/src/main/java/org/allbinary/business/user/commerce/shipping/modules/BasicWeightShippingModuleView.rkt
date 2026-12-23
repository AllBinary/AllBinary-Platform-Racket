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
;; package org.allbinary.business.user.commerce.shipping.modules

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../java/lang/Boolean.rkt"
  "./BasicWeightShippingModule.rkt")
(lazy-require ["../../../../../../../org/allbinary/business/user/commerce/shipping/ShippingMethodData.rkt" (ShippingMethodData.jstatic_NAME ShippingMethodData.jstatic_DESCRIPTION)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./BasicWeightShippingModule.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define BasicWeightShippingModuleView%
  (class BasicWeightShippingModule%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView")
    (field [f_logUtil JR.null])
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_shippingMethodNode JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "toXmlNode" _e)))
            (jreturn JR.null)))])
            (set! _shippingMethodNode (JR.send _document jm_createElement_1 (ShippingMethodData.jstatic_NAME)))
            (JR.send _shippingMethodNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (ShippingMethodData.jstatic_NAME) (JR.send this jm_getName_0)))
            (JR.send _shippingMethodNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document (ShippingMethodData.jstatic_DESCRIPTION) (JR.send this jm_getDescription_0)))
            (jreturn _shippingMethodNode)))))
    (define/public (jm_toXmlDoc_0)
    (let ([_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "toXmlDoc" _e)))
            (jreturn JR.null)))])
            (set! _document (DomDocumentHelper.jm_create_0))
            (jreturn _document)))))
    (define/public (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view" _e)))
            (jreturn JR.null)))])
            (jreturn (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)))))))))
(define (BasicWeightShippingModuleView.jclassValue) BasicWeightShippingModuleView%)
(JR.registerType "BasicWeightShippingModuleView" BasicWeightShippingModuleView%)

(JR.registerClass! BasicWeightShippingModuleView% BasicWeightShippingModule% #f)

(define (BasicWeightShippingModuleView.jinit_0 this)
  (BasicWeightShippingModule.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasicWeightShippingModuleView.jnew_0)
  (JR.clinitChain BasicWeightShippingModule%)
  (define this (new BasicWeightShippingModuleView% [jclass "BasicWeightShippingModuleView"]))
  (BasicWeightShippingModuleView.jinit_0 this)
  this)



