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
;; package tags.workflow.processing.basic

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../tags/StoreWorkFlowTag.rkt")
(lazy-require ["../../../../org/allbinary/business/DynamicObjectData.rkt" (DynamicObjectData.jstatic_NAME)])
(lazy-require ["../../../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../tags/StoreWorkFlowTag.rkt"))

;and remove the hidden fields
(define BasicWorkFlowTag%
  (class StoreWorkFlowTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.workflow.processing.basic.BasicWorkFlowTag")
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreWorkFlowTag.jstatic_SKIP_BODY))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_DO_START_TAG (JR.get-field f_tagStrings this)))))
            (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_put_2 (DynamicObjectData.jstatic_NAME) "workflows.template.data.BasicStoreWorkFlow")
            (jreturn (super jm_doStartTag_0))))))))
(define (BasicWorkFlowTag.jclassValue) BasicWorkFlowTag%)
(JR.registerType "BasicWorkFlowTag" BasicWorkFlowTag%)

(JR.registerClass! BasicWorkFlowTag% StoreWorkFlowTag% #f)

(define (BasicWorkFlowTag.jinit_0 this)
  (StoreWorkFlowTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_JSPTAG (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (BasicWorkFlowTag.jnew_0)
  (JR.clinitChain StoreWorkFlowTag%)
  (define this (new BasicWorkFlowTag% [jclass "BasicWorkFlowTag"]))
  (BasicWorkFlowTag.jinit_0 this)
  this)



