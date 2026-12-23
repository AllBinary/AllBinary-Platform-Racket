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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/HashMap.rkt"
  "./ModifyTable.rkt")
(lazy-require ["../../org/allbinary/data/tables/workflow/WorkFlowEntityFactory.rkt" (WorkFlowEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/control/workflow/NewWorkFlowFactory.rkt" (NewWorkFlowFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/control/workflow/WorkFlowData.rkt" (WorkFlowData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ModifyTable.rkt"))

(define WorkFlowRequestHelper%
  (class ModifyTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.WorkFlowRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_workFlowInterface JR.null])
    (define/override (jm_delete_0)
    (let ([_stringUtil JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
                (set! _error "Failed to get data from workflowinterface to set error string")
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e2)))
                (jreturn _error)))])
                (set! _error (JR.concat (JR.concat (JR.concat (JR.concat "Failed to remove workflow with " (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0))) "= ") (JR.send (JR.get-field f_workFlowInterface this) jm_getName_0)) " from "))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e)))
                (raise (JR.newException "Exception" _e)))))])
            (set! _stringUtil (StringUtil.jm_getInstance_0))
            (JR.send (JR.send (WorkFlowEntityFactory.jm_getInstance_0) jm_create2_0) jm_delete_2 (JR.send (JR.get-field f_workFlowInterface this) jm_getName_0) (JR.get-field f_EMPTY_STRING _stringUtil))
            (set! _success (JR.concat (JR.concat (JR.concat (JR.concat "Successfully Removed the workflow with " (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0))) "= ") (JR.send (JR.get-field f_workFlowInterface this) jm_getName_0)) " from "))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "delete()")))
            (jreturn _success)))))
    (define/override (jm_insert_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add User")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "add()" _e)))
            (jreturn _error)))])
            (set! _success "New User Successfully added to the Users Table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "add()")))
            (jreturn _success)))))
    (define/override (jm_update_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to update WorkFlow")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _success "Updated WorkFlow Successfully")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "update()")))
            (jreturn _success)))))))
(define (WorkFlowRequestHelper.jclassValue) WorkFlowRequestHelper%)
(JR.registerType "WorkFlowRequestHelper" WorkFlowRequestHelper%)

(JR.registerClass! WorkFlowRequestHelper% ModifyTable% #f)

(define (WorkFlowRequestHelper.jinit_2 this _hashMap _pageContext)
  (ModifyTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_workFlowInterface this (JR.send (NewWorkFlowFactory.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) _hashMap _pageContext)))))
(define (WorkFlowRequestHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain ModifyTable%)
  (define this (new WorkFlowRequestHelper% [jclass "WorkFlowRequestHelper"]))
  (WorkFlowRequestHelper.jinit_2 this _hashMap _pageContext)
  this)



