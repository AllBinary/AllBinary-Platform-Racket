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
  "./BasicTable.rkt")
(lazy-require ["../../org/allbinary/business/installer/Portion.rkt" (Portion.jnew_1)])
(lazy-require ["../../org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterfaceFactory.rkt" (PaymentGatewayInterfaceFactory.jnew_0)])
(lazy-require ["../../org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil.rkt" (BasicPaymentTypeUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory.rkt" (PaymentGatewayEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/sql/AbSqlTableUtil.rkt" (AbSqlTableUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./BasicTable.rkt"))

(define PaymentGatewayHelper%
  (class BasicTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.PaymentGatewayHelper")
    (field [f_logUtil JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_httpServletRequest JR.null])
    (field [f_portion JR.null])
    (define/public (jm_insert_0)
    (let ([_paymentGatewayInterface JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "add()" _e)))
            (jreturn (JR.concat (JR.concat (JR.concat (JR.concat _error "<br>") "Exception: ") (JR.str _e)) "<br>"))))])
            (set! _paymentGatewayInterface (JR.send (PaymentGatewayInterfaceFactory.jnew_0) jm_getInstance_1 (JR.get-field f_httpServletRequest this)))
            (JR.send _paymentGatewayInterface jm_setStoreName_1 (JR.send (JR.get-field f_weblisketSession this) jm_getStoreName_0))
            (JR.send (PaymentGatewayEntityFactory.jm_getInstance_0) jm_add_1 _paymentGatewayInterface)
            (set! _success "Successfully Added New Payment Gateway")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "insert()")))
            (jreturn (JR.concat _success "<br/>"))))))
    (define/public (jm_update_0)
    (let ([_paymentGatewayInterface JR.null][_stringBuffer JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to update payment gateway information")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn (JR.concat (JR.concat (JR.concat (JR.concat _error "<br/>") "Exception: ") (JR.str _e)) "<br/>"))))])
            (set! _paymentGatewayInterface (JR.send (PaymentGatewayInterfaceFactory.jnew_0) jm_getInstance_1 (JR.get-field f_httpServletRequest this)))
            (JR.send _paymentGatewayInterface jm_setStoreName_1 (JR.send (JR.get-field f_weblisketSession this) jm_getStoreName_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Gateway Name: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _paymentGatewayInterface jm_getName_0))
                (JR.send _stringBuffer jm_append_1 " HashMap=")
                (JR.send _stringBuffer jm_append_1 (JR.toString (JR.send _paymentGatewayInterface jm_toHashMap_1 #t)))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "update()")))
            (JR.send (PaymentGatewayEntityFactory.jm_getInstance_0) jm_update_1 _paymentGatewayInterface)
            (set! _success "Successfully Updated Payment Gateway information")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "update()")))
            (jreturn (JR.concat _success "<br/>"))))))
    (define/public (jm_delete_0)
    (let ([_paymentGatewayInterface JR.null][_storeName JR.null][_gatewayName JR.null][_stringBuffer JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to remove payment gateway from table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "remove()" _e)))
            (jreturn (JR.concat (JR.concat (JR.concat (JR.concat _error "<br/>") "Exception: ") (JR.str _e)) "<br>"))))])
            (set! _paymentGatewayInterface (JR.send (PaymentGatewayInterfaceFactory.jnew_0) jm_getInstance_1 (JR.get-field f_httpServletRequest this)))
            (JR.send _paymentGatewayInterface jm_setStoreName_1 (JR.send (JR.get-field f_weblisketSession this) jm_getStoreName_0))
            (set! _storeName (JR.send _paymentGatewayInterface jm_getStoreName_0))
            (set! _gatewayName (JR.send _paymentGatewayInterface jm_getName_0))
            (JR.send (PaymentGatewayEntityFactory.jm_getInstance_0) jm_remove_2 _storeName (JR.send (BasicPaymentTypeUtil.jm_getInstance_0) jm_get_1 _gatewayName))
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 "Successfully Removed payment gateway where store name=")
            (JR.send _stringBuffer jm_append_1 _storeName)
            (JR.send _stringBuffer jm_append_1 " and gateway name=")
            (JR.send _stringBuffer jm_append_1 _gatewayName)
            (set! _success (JR.send _stringBuffer jm_toString_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "delete()")))
            (jreturn (JR.concat _success "<br/>"))))))
    (define/override (jm_drop_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to drop payment transaction result table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_DROP (JR.get-field f_commonStrings this)) _e)))
            (jreturn _error)))])
            (set! _success (JR.send (PaymentGatewayEntityFactory.jm_getInstance_0) jm_dropTable_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this (JR.get-field f_DROP (JR.get-field f_commonStrings this)))))
            (jreturn _success)))))
    (define/override (jm_create_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to create payment transaction result table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "create()" _e)))
            (jreturn _error)))])
            (set! _success (JR.send (PaymentGatewayEntityFactory.jm_getInstance_0) jm_createTable_0))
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
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_restoreTable_2 (PaymentGatewayEntityFactory.jm_getInstance_0) (JR.get-field f_portion this)))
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
            (set! _success "Restore Successful")
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_backupTable_1 (PaymentGatewayEntityFactory.jm_getInstance_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "backup()")))
            (jreturn _result)))))))
(define (PaymentGatewayHelper.jclassValue) PaymentGatewayHelper%)
(JR.registerType "PaymentGatewayHelper" PaymentGatewayHelper%)

(JR.registerClass! PaymentGatewayHelper% BasicTable% #f)

(define (PaymentGatewayHelper.jinit_2 this _hashMap _pageContext)
  (BasicTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PAYMENTERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))
            (raise _e)))])
            (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _pageContext))
            (JR.set-field! f_httpServletRequest this (JR.send _pageContext jm_getRequest_0))
            (JR.set-field! f_portion this (Portion.jnew_1 _hashMap))))))
(define (PaymentGatewayHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain BasicTable%)
  (define this (new PaymentGatewayHelper% [jclass "PaymentGatewayHelper"]))
  (PaymentGatewayHelper.jinit_2 this _hashMap _pageContext)
  this)



