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
;; package views.admin.storefront

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../java/lang/Boolean.rkt"
  "./StoreFrontComponent.rkt")
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./StoreFrontComponent.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define DeleteValidationStoreFrontView%
  (class StoreFrontComponent%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.storefront.DeleteValidationStoreFrontView")
    (define/public (jm_isValid_0)
    (let ([_valid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (when (eq? (JR.send (JR.get-field f_newStoreFrontInterface this) jm_isNameValid_0) #f)
                (begin
                (set! _valid #f)))
            (when (JR.null? (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.get-field f_newStoreFrontInterface this) jm_getName_0)))
                (begin
                (set! _valid #f)))
            (JR.set-field! f_newStoreFrontInterface this (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.get-field f_newStoreFrontInterface this) jm_getName_0)))
            (jreturn _valid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (when (eq? (JR.send (JR.get-field f_newStoreFrontInterface this) jm_isNameValid_0) #f)
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_newStoreFrontInterface this) jm_nameValidationInfo_0))))
            (when (JR.null? (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.get-field f_newStoreFrontInterface this) jm_getName_0)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.str (JR.get-field f_newStoreFrontInterface this)) " does not exist.<br>"))))
            (jreturn "Unkown Error")))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (DeleteValidationStoreFrontView.jclassValue) DeleteValidationStoreFrontView%)
(JR.registerType "DeleteValidationStoreFrontView" DeleteValidationStoreFrontView%)

(JR.registerClass! DeleteValidationStoreFrontView% StoreFrontComponent% #f)

(define (DeleteValidationStoreFrontView.jinit_1 this _transformInfoInterface)
  (StoreFrontComponent.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (DeleteValidationStoreFrontView.jnew_1 _transformInfoInterface)
  (JR.clinitChain StoreFrontComponent%)
  (define this (new DeleteValidationStoreFrontView% [jclass "DeleteValidationStoreFrontView"]))
  (DeleteValidationStoreFrontView.jinit_1 this _transformInfoInterface)
  this)



