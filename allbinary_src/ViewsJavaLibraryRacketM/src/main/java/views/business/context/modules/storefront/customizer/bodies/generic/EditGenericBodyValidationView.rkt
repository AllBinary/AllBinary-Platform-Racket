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
;; package views.business.context.modules.storefront.customizer.bodies.generic

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../../../../../../java/lang/Boolean.rkt"
  "./GenericBodyCustomizerView.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/template/customizer/bodies/GenericBodyValidation.rkt" (GenericBodyValidation.jnew_1)])
(lazy-require ["../../../../../../../../views/business/context/modules/storefront/customizer/CustomizerUtil.rkt" (CustomizerUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./GenericBodyCustomizerView.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define EditGenericBodyValidationView%
  (class GenericBodyCustomizerView%
    (super-new)
    (define/override (jm_getClass_0) "views.business.context.modules.storefront.customizer.bodies.generic.EditGenericBodyValidationView")
    (define/public (jm_isValid_0)
    (let ([_document JR.null][_isValid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _document (JR.send (CustomizerUtil.jm_getInstance_0) jm_getViewDataForComponentsInObjectConfig_1 (JR.send this jm_getTransformInfoInterface_0)))
            (JR.set-field! f_body this (GenericBodyValidation.jnew_1 _document))
            (set! _isValid (JR.send (JR.get-field f_body this) jm_isValid_0))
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
            (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_body this) jm_validationInfo_0))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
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
(define (EditGenericBodyValidationView.jclassValue) EditGenericBodyValidationView%)
(JR.registerType "EditGenericBodyValidationView" EditGenericBodyValidationView%)

(JR.registerClass! EditGenericBodyValidationView% GenericBodyCustomizerView% #f)

(define (EditGenericBodyValidationView.jinit_1 this _transformInfoInterface)
  (GenericBodyCustomizerView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (EditGenericBodyValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain GenericBodyCustomizerView%)
  (define this (new EditGenericBodyValidationView% [jclass "EditGenericBodyValidationView"]))
  (EditGenericBodyValidationView.jinit_1 this _transformInfoInterface)
  this)



