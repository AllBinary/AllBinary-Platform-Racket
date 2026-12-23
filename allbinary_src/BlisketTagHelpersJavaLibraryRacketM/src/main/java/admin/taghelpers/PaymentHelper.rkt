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
  "../../java/lang/Integer.rkt"
  "./Table.rkt")
(lazy-require ["../../org/allbinary/business/installer/Portion.rkt" (Portion.jnew_1)])
(lazy-require ["../../org/allbinary/business/user/commerce/money/payment/PaymentFactory.rkt" (PaymentFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/money/payment/PaymentEntityFactory.rkt" (PaymentEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/sql/AbSqlTableUtil.rkt" (AbSqlTableUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./Table.rkt"))

(define PaymentHelper%
  (class Table%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PaymentHelper")
    (field [f_logUtil JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_request JR.null])
    (field [f_value JR.null])
    (field [f_portion JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_value this (JR.send (JR.get-field f_request this) jm_getParameter_1 "VALUE")))))
    (define/override (jm_insert_0)
    (let ([_success JR.null][_paymentEntity JR.null][_paymentInterface JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add Payment")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "addPayment()" _e)))
            (jreturn _error)))])
            (set! _success "Successfully Added Payment")
            (set! _paymentEntity (JR.send (PaymentEntityFactory.jm_getInstance_0) jm_getPaymentEntityInstance_0))
            (set! _paymentInterface (PaymentFactory.jm_getInstance_1 (JR.get-field f_request this)))
            (JR.send _paymentEntity jm_add_2 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0) _paymentInterface)
            (JR.send _paymentEntity jm_setDefault_2 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0) (JR.send _paymentEntity jm_getLastId_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "addPayment()")))
            (jreturn _success)))))
    (define/public (jm_select_0)
    (let ([_success JR.null][_paymentEntity JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to select Payment")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "selectPayment()" _e)))
            (jreturn _error)))])
            (set! _success "Successfully Selected Payment")
            (set! _paymentEntity (JR.send (PaymentEntityFactory.jm_getInstance_0) jm_getPaymentEntityInstance_0))
            (JR.send _paymentEntity jm_setDefault_2 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0) (JR.get-field f_value this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "selectPayment()")))
            (jreturn _success)))))
    (define/override (jm_delete_0)
    (let ([_success JR.null][_paymentEntity JR.null][_paymentInterface JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to remove Payment")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "removePayment()" _e)))
            (jreturn _error)))])
            (set! _success "Successfully Removed Payment")
            (set! _paymentEntity (JR.send (PaymentEntityFactory.jm_getInstance_0) jm_getPaymentEntityInstance_0))
            (JR.send _paymentEntity jm_remove_2 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0) (JR.get-field f_value this))
            (set! _paymentInterface (JR.send _paymentEntity jm_getDefault_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0)))
            (when (JR.null? _paymentInterface)
                (begin
                (JR.send _paymentEntity jm_setDefault_2 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0) (JR.send _paymentEntity jm_getLastId_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "removePayment()")))
            (jreturn _success)))))
    (define/override (jm_drop_0)
    (let ([_paymentEntity JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to drop Admin table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_DROP (JR.get-field f_commonStrings this)) _e)))
            (jreturn _error)))])
            (set! _paymentEntity (JR.send (PaymentEntityFactory.jm_getInstance_0) jm_getPaymentEntityInstance_0))
            (set! _success (JR.send _paymentEntity jm_dropTable_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this (JR.get-field f_DROP (JR.get-field f_commonStrings this)))))
            (jreturn _success)))))
    (define/override (jm_create_0)
    (let ([_paymentEntity JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to create user table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "create()" _e)))
            (jreturn _error)))])
            (set! _paymentEntity (JR.send (PaymentEntityFactory.jm_getInstance_0) jm_getPaymentEntityInstance_0))
            (set! _success (JR.send _paymentEntity jm_createTable_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "create()")))
            (jreturn _success)))))
    (define/override (jm_restore_0)
    (let ([_success JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to restore backup")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "restore()" _e)))
            (jreturn _error)))])
            (set! _success "Restore Successful")
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_restoreTable_2 (JR.send (PaymentEntityFactory.jm_getInstance_0) jm_getPaymentEntityInstance_0) (JR.get-field f_portion this)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "restore()")))
            (jreturn _result)))))
    (define/override (jm_backup_0)
    (let ([_success JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to make backup")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "backup()" _e)))
            (jreturn _error)))])
            (set! _success "Backup Successful")
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_backupTable_1 (JR.send (PaymentEntityFactory.jm_getInstance_0) jm_getPaymentEntityInstance_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "backup()")))
            (jreturn _result)))))
    (define/override (jm_update_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this))))))))
(define (PaymentHelper.jclassValue) PaymentHelper%)
(JR.registerType "PaymentHelper" PaymentHelper%)

(JR.registerClass! PaymentHelper% Table% #f)

(define (PaymentHelper.jinit_2 this _hashMap _pageContext)
  (Table.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _pageContext))
        (JR.set-field! f_portion this (Portion.jnew_1 _hashMap))
        (JR.send this jm_getFormData_0))))
(define (PaymentHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain Table%)
  (define this (new PaymentHelper% [jclass "PaymentHelper"]))
  (PaymentHelper.jinit_2 this _hashMap _pageContext)
  this)



