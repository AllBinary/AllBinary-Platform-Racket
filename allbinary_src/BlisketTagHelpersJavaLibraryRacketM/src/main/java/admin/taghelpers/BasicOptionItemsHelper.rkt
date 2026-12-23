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
(lazy-require ["../../org/allbinary/data/tables/user/commerce/inventory/item/options/BasicOptionItemsEntityFactory.rkt" (BasicOptionItemsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/sql/AbSqlTableUtil.rkt" (AbSqlTableUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./BasicTable.rkt"))

(define BasicOptionItemsHelper%
  (class BasicTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasicOptionItemsHelper")
    (field [f_logUtil JR.null])
    (field [f_portion JR.null])
    (define/override (jm_create_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to create table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "create()" _e)))
            (jreturn _error)))])
            (set! _success (JR.send (JR.send (BasicOptionItemsEntityFactory.jm_getInstance_0) jm_getBasicOptionItemsEntityInstance_0) jm_createTable_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "create()")))
            (jreturn _success)))))
    (define/override (jm_drop_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to drop pricing tables")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_DROP (JR.get-field f_commonStrings this)) _e)))
            (jreturn _error)))])
            (set! _success (JR.send (JR.send (BasicOptionItemsEntityFactory.jm_getInstance_0) jm_getBasicOptionItemsEntityInstance_0) jm_dropTable_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this (JR.get-field f_DROP (JR.get-field f_commonStrings this)))))
            (jreturn _success)))))
    (define/override (jm_restore_0)
    (let ([_success JR.null][_basicOptionItemsEntity JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to restore backup")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "restore()" _e)))
            (jreturn _error)))])
            (set! _success "Restore Successful")
            (set! _basicOptionItemsEntity (JR.send (BasicOptionItemsEntityFactory.jm_getInstance_0) jm_getBasicOptionItemsEntityInstance_0))
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_restoreTable_2 _basicOptionItemsEntity (JR.get-field f_portion this)))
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
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_backupTable_1 (JR.send (BasicOptionItemsEntityFactory.jm_getInstance_0) jm_getBasicOptionItemsEntityInstance_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "backup()")))
            (jreturn _result)))))))
(define (BasicOptionItemsHelper.jclassValue) BasicOptionItemsHelper%)
(JR.registerType "BasicOptionItemsHelper" BasicOptionItemsHelper%)

(JR.registerClass! BasicOptionItemsHelper% BasicTable% #f)

(define (BasicOptionItemsHelper.jinit_2 this _hashMap _pageContext)
  (BasicTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_portion this (Portion.jnew_1 _hashMap)))))
(define (BasicOptionItemsHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain BasicTable%)
  (define this (new BasicOptionItemsHelper% [jclass "BasicOptionItemsHelper"]))
  (BasicOptionItemsHelper.jinit_2 this _hashMap _pageContext)
  this)



