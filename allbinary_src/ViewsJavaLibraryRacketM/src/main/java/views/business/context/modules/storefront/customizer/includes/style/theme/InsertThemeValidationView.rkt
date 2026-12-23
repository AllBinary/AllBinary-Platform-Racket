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
;; package views.business.context.modules.storefront.customizer.includes.style.theme

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../../../../../../java/lang/Boolean.rkt"
  "./ThemeCustomizerView.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/http/request/NameSpaceRequestParams.rkt" (NameSpaceRequestParams.jnew_1)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/theme/ThemeValidation.rkt" (ThemeValidation.jnew_2)])
(lazy-require ["../../../../../../../../../views/business/context/modules/storefront/customizer/CustomizerUtil.rkt" (CustomizerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../views/business/context/modules/storefront/customizer/StoreCustomizerComponentUtil.rkt" (StoreCustomizerComponentUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ThemeCustomizerView.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define InsertThemeValidationView%
  (class ThemeCustomizerView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.includes.style.theme.InsertThemeValidationView")
    (field [f_requestHashMap JR.null])
    (define/override (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_isValid_0)
    (let ([_isValid JR.null][_themeValidation JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _isValid #t)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Started Validation" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)))))
            (set! _themeValidation (ThemeValidation.jnew_2 (JR.send this jm_getTransformInfoInterface_0) (JR.get-field f_requestHashMap this)))
            (when (eq? (JR.send _themeValidation jm_isValid_0) #f)
                (begin
                (set! _isValid #f)))
            (JR.set-field! f_validationInterface this (JR.send _themeValidation jm_getCssStyleValidation_0))
            (set! _isValid (JR.send (JR.get-field f_validationInterface this) jm_isValid_0))
            (when (eq? _isValid #t)
                (begin
                (JR.send (CustomizerUtil.jm_getInstance_0) jm_insert_2 (JR.send this jm_getTransformInfoInterface_0) (JR.get-field f_validationInterface this))))
            (jreturn _isValid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Getting Validation Info")))])
            (set! _stringBuffer (StringMaker.jnew_0))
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
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (jreturn (JR.send (StoreCustomizerComponentUtil.jm_getInstance_0) jm_generate_2 (JR.get-field f_abeClientInformation this) (JR.send this jm_getTransformInfoInterface_0)))))))
    (define/override (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getTransformInfoInterface_0)))))))
(define (InsertThemeValidationView.jclassValue) InsertThemeValidationView%)
(JR.registerType "InsertThemeValidationView" InsertThemeValidationView%)

(JR.registerClass! InsertThemeValidationView% ThemeCustomizerView% #f)

(define (InsertThemeValidationView.jinit_1 this _transformInfoInterface)
  (ThemeCustomizerView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this "started")))
        (JR.set-field! f_requestHashMap this (JR.send (NameSpaceRequestParams.jnew_1 (JR.send this jm_getPageContext_0)) jm_toHashMap_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this "begin loading theme"))))))
(define (InsertThemeValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain ThemeCustomizerView%)
  (define this (new InsertThemeValidationView% [jclass "InsertThemeValidationView"]))
  (InsertThemeValidationView.jinit_1 this _transformInfoInterface)
  this)



