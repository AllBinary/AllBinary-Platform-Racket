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
;; package org.allbinary.logic.visual.transform.template.customizer.page

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"
  "../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../org/allbinary/business/page/PageData.rkt" (PageData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData.rkt" (TitleData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleValidation.rkt" (TitleValidation.jnew_0 TitleValidation.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/logic/control/validate/Validation.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define PageValidation%
  (class Validation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.page.PageValidation")
    (field [f_logUtil JR.null])
    (field [f_title JR.null])
    (define/public (jm_getFormData_1 _hashMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_title this (TitleValidation.jnew_1 _hashMap)))))
    (define/override (jm_isValid_0)
    (let ([_valid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "PageValidation" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (when (not (JR.valueCall (JR.send (JR.get-field f_title this) jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (set! _valid #f)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "PageValidation: " (JR.str _valid)) this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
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
            (when (not (JR.valueCall (JR.send (JR.get-field f_title this) jm_isValid_0) 'jm_booleanValue_0))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_title this) jm_validationInfo_0))))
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
        (set! _node (JR.send _document jm_createElement_1 (JR.get-field f_NAME (PageData.jm_getInstance_0))))
        (JR.send _node jm_appendChild_1 (JR.send (JR.get-field f_title this) jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (PageValidation.jclassValue) PageValidation%)
(JR.registerType "PageValidation" PageValidation%)

(JR.registerClass! PageValidation% Validation% #f)

(define (PageValidation.jinit_0 this)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_title this (TitleValidation.jnew_0)))))
(define (PageValidation.jnew_0)
  (JR.clinitChain Validation%)
  (define this (new PageValidation% [jclass "PageValidation"]))
  (PageValidation.jinit_0 this)
  this)

(define (PageValidation.jinit_1 this jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Document"))
         ((lambda (_document)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME (TitleData.jm_getInstance_0)) (JR.send _document jm_getElementsByTagName_1 (JR.get-field f_NAME (PageData.jm_getInstance_0)))))
        (JR.set-field! f_title this (TitleValidation.jnew_1 _node))))) jp1)]
        [else
         ((lambda (_hashMap)
  (Validation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_getFormData_1 _hashMap)))) jp1)]))

(define (PageValidation.jnew_1 jp1)
  (JR.clinitChain Validation%)
  (define this (new PageValidation% [jclass "PageValidation"]))
  (PageValidation.jinit_1 this jp1)
  this)



