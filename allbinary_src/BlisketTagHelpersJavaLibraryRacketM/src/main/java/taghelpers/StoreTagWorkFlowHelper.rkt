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
;; package taghelpers

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../java/util/HashMap.rkt"
  "../admin/taghelpers/TagHelper.rkt"
  "../java/lang/Integer.rkt")
(lazy-require ["../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/control/workflow/StoreTagWorkFlowFactory.rkt" (StoreTagWorkFlowFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../admin/taghelpers/TagHelper.rkt"))

(define StoreTagWorkFlowHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.StoreTagWorkFlowHelper")
    (field [f_logUtil JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_storeWorkFlowInterface JR.null])
    (define/public (jm_process_0)
    (let ([_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to process workflow: ")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Process" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
            (jreturn (JR.send (JR.get-field f_storeWorkFlowInterface this) jm_process_0))))))))
(define (StoreTagWorkFlowHelper.jclassValue) StoreTagWorkFlowHelper%)
(JR.registerType "StoreTagWorkFlowHelper" StoreTagWorkFlowHelper%)

(JR.registerClass! StoreTagWorkFlowHelper% TagHelper% #f)

(define (StoreTagWorkFlowHelper.jinit_2 this _hashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Properties: " (JR.send _hashMap jm_toString_0)) this "StoreTagWorkFlowHelper()")))
        (JR.set-field! f_storeWorkFlowInterface this (JR.send (StoreTagWorkFlowFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) _hashMap _pageContext)))))
(define (StoreTagWorkFlowHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new StoreTagWorkFlowHelper% [jclass "StoreTagWorkFlowHelper"]))
  (StoreTagWorkFlowHelper.jinit_2 this _hashMap _pageContext)
  this)



