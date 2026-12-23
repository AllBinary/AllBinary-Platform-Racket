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
  "../../../views/business/context/HttpContextView.rkt"
  "../../../java/lang/Boolean.rkt")
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFront.rkt" (StoreFront.jnew_1)])
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../views/ValidationOnlyTempUtil.rkt" (ValidationOnlyTempUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../views/business/context/HttpContextView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define AddValidationStoreFrontView%
  (class HttpContextView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.storefront.AddValidationStoreFrontView")
    (field [f_newStoreFrontInterface JR.null])
    (define/public (jm_isValid_0)
    (let ([_valid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (when (eq? (JR.send (JR.get-field f_newStoreFrontInterface this) jm_isValid_0) #f)
                (begin
                (set! _valid #f)))
            (when (not (JR.null? (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.get-field f_newStoreFrontInterface this) jm_getName_0))))
                (begin
                (set! _valid #f)))
            (when (JR.send (AbFile.jm_createAbFileFromAbPath_1 (AbPath.jnew_2 (JR.send this jm_getStoreViewsPath_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))) jm_isFile_0)
                (begin
                (set! _valid #f)))
            (jreturn _valid)))))
    (define/public (jm_getStoreViewsPath_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_newStoreFrontInterface this) jm_getName_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (when (eq? (JR.send (JR.get-field f_newStoreFrontInterface this) jm_isValid_0) #f)
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_newStoreFrontInterface this) jm_validationInfo_0))))
            (when (not (JR.null? (StoreFrontFactory.jm_getInstance_1 (JR.send (JR.get-field f_newStoreFrontInterface this) jm_getName_0))))
                (begin
                (JR.send _stringBuffer jm_append_1 "Store name already used<br/>")))
            (when (JR.send (AbFile.jm_createAbFileFromAbPath_1 (AbPath.jnew_2 (JR.send this jm_getStoreViewsPath_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))) jm_isFile_0)
                (begin
                (JR.send _stringBuffer jm_append_1 "Store name clashes with template name<br/>")))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (ValidationOnlyTempUtil.jm_getInstance_0) jm_view_1 this)))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (AddValidationStoreFrontView.jclassValue) AddValidationStoreFrontView%)
(JR.registerType "AddValidationStoreFrontView" AddValidationStoreFrontView%)

(JR.registerClass! AddValidationStoreFrontView% HttpContextView% #f)

(define (AddValidationStoreFrontView.jinit_1 this _transformInfoInterface)
  (HttpContextView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_newStoreFrontInterface this (StoreFront.jnew_1 (JR.send (JR.send this jm_getPageContext_0) jm_getRequest_0)))
        (when (JR.null? (JR.send (JR.get-field f_newStoreFrontInterface this) jm_getName_0))
            (begin
            (JR.send (JR.get-field f_newStoreFrontInterface this) jm_setName_1 (JR.send (JR.send this jm_getWeblisketSession_0) jm_getStoreName_0)))))))
(define (AddValidationStoreFrontView.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpContextView%)
  (define this (new AddValidationStoreFrontView% [jclass "AddValidationStoreFrontView"]))
  (AddValidationStoreFrontView.jinit_1 this _transformInfoInterface)
  this)



