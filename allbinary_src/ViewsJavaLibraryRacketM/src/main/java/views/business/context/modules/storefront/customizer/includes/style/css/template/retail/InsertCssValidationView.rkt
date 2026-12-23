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
;; package views.business.context.modules.storefront.customizer.includes.style.css.template.retail

(require racket/class racket/lazy-require
  "../../../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../../../../../../../../views/business/context/modules/storefront/customizer/includes/style/css/CssCustomizerView.rkt"
  "../../../../../../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../../../../../../org/allbinary/logic/communication/http/request/NameSpaceRequestParams.rkt" (NameSpaceRequestParams.jnew_1)])
(lazy-require ["../../../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/includes/style/css/template/retail/CssStyleValidation.rkt" (CssStyleValidation.jnew_1)])
(lazy-require ["../../../../../../../../../../../views/business/context/modules/storefront/customizer/CustomizerUtil.rkt" (CustomizerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../views/business/context/modules/storefront/customizer/StoreCustomizerComponentUtil.rkt" (StoreCustomizerComponentUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../../../views/business/context/modules/storefront/customizer/includes/style/css/CssCustomizerView.rkt"))
(provide (all-from-out "../../../../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define InsertCssValidationView%
  (class CssCustomizerView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.includes.style.css.template.retail.InsertCssValidationView")
    (define/override (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_isValid_0)
    (let ([_isValid JR.null])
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
            (when (eq? _isValid #t)
                (begin
                (JR.send (CustomizerUtil.jm_getInstance_0) jm_insert_2 (JR.send this jm_getTransformInfoInterface_0) (JR.get-field f_styleValidationInterface this))))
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
(define (InsertCssValidationView.jclassValue) InsertCssValidationView%)
(JR.registerType "InsertCssValidationView" InsertCssValidationView%)

(JR.registerClass! InsertCssValidationView% CssCustomizerView% #f)

(define (InsertCssValidationView.jinit_1 this _transformInfoInterface)
  (CssCustomizerView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ([_requestHashMap JR.null])
      (let/ec jreturn
        (void)
        (set! _requestHashMap (JR.send (NameSpaceRequestParams.jnew_1 (JR.send this jm_getPageContext_0)) jm_toHashMap_0))
        (JR.set-field! f_styleValidationInterface this (CssStyleValidation.jnew_1 _requestHashMap)))))
(define (InsertCssValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain CssCustomizerView%)
  (define this (new InsertCssValidationView% [jclass "InsertCssValidationView"]))
  (InsertCssValidationView.jinit_1 this _transformInfoInterface)
  this)



