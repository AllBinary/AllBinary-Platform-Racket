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
;; package views.admin.workflow

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"
  "../../../java/lang/Boolean.rkt"
  "./WorkFlowView.rkt")
(lazy-require ["../../../org/allbinary/data/tables/workflow/WorkFlowEntityFactory.rkt" (WorkFlowEntityFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/control/workflow/NewWorkFlowFactory.rkt" (NewWorkFlowFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./WorkFlowView.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/validate/ValidationComponentInterface.rkt"))

(define AddValidationView%
  (class WorkFlowView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.workflow.AddValidationView")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (jreturn #t)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Getting Validation Info")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (when (not (JR.null? (JR.send (JR.send (WorkFlowEntityFactory.jm_getInstance_0) jm_create2_0) jm_get_2 (JR.send (JR.get-field f_workFlowInterface this) jm_getName_0) (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getStoreName_0))))
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Workflow already exist" this "validationInfo()")))
                (JR.send _stringBuffer jm_append_1 "The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />")))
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
(define (AddValidationView.jclassValue) AddValidationView%)
(JR.registerType "AddValidationView" AddValidationView%)

(JR.registerClass! AddValidationView% WorkFlowView% #f)

(define (AddValidationView.jinit_1 this _transformInfoInterface)
  (WorkFlowView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_workFlowInterface this (JR.send (NewWorkFlowFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) (JR.send this jm_getPropertiesHashMap_0) (JR.send this jm_getPageContext_0))))))
(define (AddValidationView.jnew_1 _transformInfoInterface)
  (JR.clinitChain WorkFlowView%)
  (define this (new AddValidationView% [jclass "AddValidationView"]))
  (AddValidationView.jinit_1 this _transformInfoInterface)
  this)



