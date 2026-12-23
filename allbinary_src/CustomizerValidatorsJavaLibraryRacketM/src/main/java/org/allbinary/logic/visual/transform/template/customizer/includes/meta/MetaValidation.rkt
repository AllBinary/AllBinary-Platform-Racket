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
;; III
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.transform.template.customizer.includes.meta

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/dhtml/html/head/meta/HtmlMetaAttributeDataFactory.rkt" (HtmlMetaAttributeDataFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/dhtml/html/head/meta/HtmlMetaData.rkt" (HtmlMetaData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define MetaValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation")
    (field [f_logUtil JR.null])
    (field [f_label JR.null])
    (field [f_name JR.null])
    (field [f_httpEquiv JR.null])
    (field [f_content JR.null])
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
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null][_htmlMetaAttributeDataFactory JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _htmlMetaAttributeDataFactory (HtmlMetaAttributeDataFactory.jm_getInstance_0))
        (JR.send _hashMap jm_put_2 (JR.toString (JR.get-field f_LABEL (HtmlMetaData.jm_getInstance_0))) (JR.get-field f_label this))
        (JR.send _hashMap jm_put_2 (JR.toString (JR.get-field f_NAME _htmlMetaAttributeDataFactory)) (JR.get-field f_name this))
        (JR.send _hashMap jm_put_2 (JR.toString (JR.get-field f_HTTP_EQUIV _htmlMetaAttributeDataFactory)) (JR.get-field f_httpEquiv this))
        (JR.send _hashMap jm_put_2 (JR.toString (JR.get-field f_CONTENT _htmlMetaAttributeDataFactory)) (JR.get-field f_content this))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.toString (JR.get-field f_NAME (HtmlMetaData.jm_getInstance_0))) (JR.send this jm_toHashMap_0)))
        (jreturn _node))))))
(define (MetaValidation.jclassValue) MetaValidation%)
(JR.registerType "MetaValidation" MetaValidation%)

(JR.registerClass! MetaValidation% Validation% #f)

(define (MetaValidation.jinit_4 this _htmlMetaAttributeData _label _attributeValue _contentValue)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_label this _label)
        (if (JR.send _htmlMetaAttributeData jm_equals_1 (JR.get-field f_HTTP_EQUIV (HtmlMetaAttributeDataFactory.jm_getInstance_0)))
            (begin
            (JR.set-field! f_httpEquiv this _attributeValue))
            (when (JR.send _htmlMetaAttributeData jm_equals_1 (JR.get-field f_NAME (HtmlMetaAttributeDataFactory.jm_getInstance_0)))
            (begin
            (JR.set-field! f_name this _attributeValue))))
        (JR.set-field! f_content this _contentValue))))
(define (MetaValidation.jnew_4 _htmlMetaAttributeData _label _attributeValue _contentValue)
  (JR.clinitChain Validation%)
  (define this (new MetaValidation% [jclass "MetaValidation"]))
  (MetaValidation.jinit_4 this _htmlMetaAttributeData _label _attributeValue _contentValue)
  this)

(define (MetaValidation.jinit_1 this _document)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" (JR.get-field f_NOT_IMPLEMENTED (CommonStrings.jm_getInstance_0)))))))
(define (MetaValidation.jnew_1 _document)
  (JR.clinitChain Validation%)
  (define this (new MetaValidation% [jclass "MetaValidation"]))
  (MetaValidation.jinit_1 this _document)
  this)



