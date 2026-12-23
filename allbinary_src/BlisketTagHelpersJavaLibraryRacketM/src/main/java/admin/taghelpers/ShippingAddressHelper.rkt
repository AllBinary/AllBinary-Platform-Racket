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
  "./BasicTable.rkt")
(lazy-require ["../../org/allbinary/business/installer/Portion.rkt" (Portion.jnew_1)])
(lazy-require ["../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../org/allbinary/business/user/address/StreetAddress.rkt" (StreetAddress.jnew_1)])
(lazy-require ["../../org/allbinary/data/tables/user/address/billing/BillingAddressesEntityFactory.rkt" (BillingAddressesEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity.rkt" (ShippingAddressesEntity.jnew_1)])
(lazy-require ["../../org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntityFactory.rkt" (ShippingAddressesEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSessionData.rkt" (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/sql/AbSqlTableUtil.rkt" (AbSqlTableUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./BasicTable.rkt"))

(define ShippingAddressHelper%
  (class BasicTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.ShippingAddressHelper")
    (field [f_logUtil JR.null])
    (field [f_stringUtil JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_request JR.null])
    (field [f_userName JR.null])
    (field [f_streetAddress JR.null])
    (field [f_portion JR.null])
    (define/public (jm_getAddressForm_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userName this (JR.send (JR.get-field f_request this) jm_getParameter_1 (UserData.jstatic_USERNAME)))
        (when (JR.null? (JR.get-field f_userName this))
            (begin
            (JR.set-field! f_userName this (JR.send (JR.get-field f_request this) jm_getParameter_1 (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)))))
        (JR.set-field! f_streetAddress this (StreetAddress.jnew_1 (JR.get-field f_request this))))))
    (define/override (jm_drop_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to drop Admin table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_DROP (JR.get-field f_commonStrings this)) _e)))
            (jreturn _error)))])
            (set! _success (JR.send (ShippingAddressesEntity.jnew_1 (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))) jm_drop_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this (JR.get-field f_DROP (JR.get-field f_commonStrings this)))))
            (jreturn _success)))))
    (define/override (jm_create_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to create user table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "create()" _e)))
            (jreturn _error)))])
            (set! _success (JR.send (ShippingAddressesEntity.jnew_1 (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))) jm_createTable_0))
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
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_restoreTable_2 (ShippingAddressesEntity.jnew_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) (JR.get-field f_portion this)))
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
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_backupTable_1 (ShippingAddressesEntity.jnew_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "backup()")))
            (jreturn _result)))))
    (define/public (jm_insert_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add Shipping streetAddress")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "insert" _e)))
            (jreturn _error)))])
            (set! _success "Successfully Added Shipping Address")
            (JR.send (JR.send (ShippingAddressesEntityFactory.jm_getInstance_0) jm_getInstance_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0)) jm_add_1 (JR.get-field f_streetAddress this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "insert")))
            (jreturn _success)))))
    (define/public (jm_update_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed update of a Users Shipping Address Table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update" _e)))
            (jreturn _error)))])
            (set! _success "Successfully Updated Shipping Address")
            (JR.send (JR.send (ShippingAddressesEntityFactory.jm_getInstance_0) jm_getInstance_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0)) jm_update_1 (JR.get-field f_streetAddress this))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Successfull update of a Users Shipping Address table" this "update()")))
            (jreturn _success)))))
    (define/public (jm_setToBillingAddress_0)
    (let ([_streetAddress JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed Setting Shipping address to Billing Address")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "setToBillingAddress()" _e)))
            (jreturn _error)))])
            (set! _streetAddress (JR.send (JR.send (BillingAddressesEntityFactory.jm_getInstance_0) jm_getInstance_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0)) jm_getDefault_0))
            (if (not (JR.null? _streetAddress))
                (begin
                (JR.send (JR.send (ShippingAddressesEntityFactory.jm_getInstance_0) jm_getInstance_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0)) jm_add_1 _streetAddress))
                (begin
                (jreturn "No Billing Address")))
            (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))
    (define/public (jm_delete_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to remove Shipping Address")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "remove()" _e)))
            (jreturn _error)))])
            (set! _success "Successfully Removed Shipping Address")
            (JR.send (JR.send (ShippingAddressesEntityFactory.jm_getInstance_0) jm_getInstance_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0)) jm_remove_1 (JR.send (JR.get-field f_streetAddress this) jm_getId_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "remove()")))
            (jreturn _success)))))
    (define/public (jm_set_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to set Shipping Address")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "set()" _e)))
            (jreturn _error)))])
            (set! _success "Successfully Set Shipping Address")
            (JR.send (JR.send (ShippingAddressesEntityFactory.jm_getInstance_0) jm_getInstance_1 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0)) jm_setDefault_1 (JR.send (JR.get-field f_streetAddress this) jm_getId_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "set()")))
            (jreturn _success)))))))
(define (ShippingAddressHelper.jclassValue) ShippingAddressHelper%)
(JR.registerType "ShippingAddressHelper" ShippingAddressHelper%)

(JR.registerClass! ShippingAddressHelper% BasicTable% #f)

(define (ShippingAddressHelper.jinit_2 this _hashMap _pageContext)
  (BasicTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _pageContext))
        (JR.set-field! f_portion this (Portion.jnew_1 _hashMap))
        (JR.send this jm_getAddressForm_0))))
(define (ShippingAddressHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain BasicTable%)
  (define this (new ShippingAddressHelper% [jclass "ShippingAddressHelper"]))
  (ShippingAddressHelper.jinit_2 this _hashMap _pageContext)
  this)



