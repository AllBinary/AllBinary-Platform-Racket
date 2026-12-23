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
(lazy-require ["../../org/allbinary/business/user/modules/admin/configuration/AdminConfiguration.rkt" (AdminConfiguration.jnew_1)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ModifyTable.rkt"))

(define AdminConfigurationRequestHelper%
  (class ModifyTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.AdminConfigurationRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_request JR.null])
    (define/override (jm_insert_0)
    (let ([_success JR.null][_adminConfigurationInterface JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to created AdminConfiguration")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insert()" _e)))
            (jreturn _error)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "insert()")))
            (set! _success "Successfully inserted AdminConfiguration")
            (set! _adminConfigurationInterface (AdminConfiguration.jnew_1 (JR.get-field f_request this)))
            (JR.send _adminConfigurationInterface jm_write_0)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "insert()")))
            (jreturn _success)))))
    (define/override (jm_delete_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to delete")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e)))
            (jreturn _error)))])
            (set! _success "Successfully deleted AdminConfiguration")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "delete()")))
            (jreturn _success)))))
    (define/override (jm_update_0)
    (let ([_success JR.null][_adminConfigurationInterface JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to update")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _success "Updated AdminConfiguration Successful")
            (set! _adminConfigurationInterface (AdminConfiguration.jnew_1 (JR.get-field f_request this)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "update()")))
            (jreturn _success)))))))
(define (AdminConfigurationRequestHelper.jclassValue) AdminConfigurationRequestHelper%)
(JR.registerType "AdminConfigurationRequestHelper" AdminConfigurationRequestHelper%)

(JR.registerClass! AdminConfigurationRequestHelper% ModifyTable% #f)

(define (AdminConfigurationRequestHelper.jinit_2 this _hashMap _pageContext)
  (ModifyTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0)))))
(define (AdminConfigurationRequestHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain ModifyTable%)
  (define this (new AdminConfigurationRequestHelper% [jclass "AdminConfigurationRequestHelper"]))
  (AdminConfigurationRequestHelper.jinit_2 this _hashMap _pageContext)
  this)



