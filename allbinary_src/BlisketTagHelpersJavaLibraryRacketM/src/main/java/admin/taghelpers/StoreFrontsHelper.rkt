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
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/installer/Portion.rkt" (Portion.jnew_1)])
(lazy-require ["../../org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory.rkt" (StoreFrontsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/sql/AbSqlTableUtil.rkt" (AbSqlTableUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/visual/dhtml/html/select/HtmlSelect.rkt" (HtmlSelect.jnew_4)])
(lazy-require ["../../org/allbinary/string/CommonPhoneStrings.rkt" (CommonPhoneStrings.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./BasicTable.rkt"))

(define StoreFrontsHelper%
  (class BasicTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.StoreFrontsHelper")
    (field [f_logUtil JR.null])
    (field [f_portion JR.null])
    (field [f_commonPhoneStrings JR.null])
    (define/override (jm_drop_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to drop storefronts table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_DROP (JR.get-field f_commonStrings this)) _e)))
            (jreturn _error)))])
            (set! _success (JR.send (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0) jm_dropTable_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this (JR.get-field f_DROP (JR.get-field f_commonStrings this)))))
            (jreturn _success)))))
    (define/override (jm_create_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to create new storefronts table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "create()" _e)))
            (jreturn _error)))])
            (set! _success (JR.send (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0) jm_createTable_0))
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
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_restoreTable_2 (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0) (JR.get-field f_portion this)))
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
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_backupTable_1 (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "backup()")))
            (jreturn _result)))))
    (define/public (jm_generateSelect_0)
    (let ([_success JR.null][_storeNamesVector JR.null][_storeSelect JR.null][_size JR.null][_storeName JR.null][_index JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to generate storefronts select")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateSelect()" _e)))
            (jreturn _error)))])
            (set! _success (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
            (set! _storeNamesVector (JR.send (JR.send (StoreFrontsEntityFactory.jm_getInstance_0) jm_getStoreFrontsEntityInstance_0) jm_getStoreFrontNames_0))
            (set! _storeSelect (HtmlSelect.jnew_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (JR.get-field f_ONE (JR.get-field f_commonPhoneStrings this)) (JR.get-field f_SELECTSTORENAME (StoreFrontData.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (JR.send _storeSelect jm_addAttribute_2 (StoreFrontsHelper.jstatic_CLASS) (StoreFrontsHelper.jstatic_TEXT))
            (set! _size (JR.send _storeNamesVector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _storeName (JR.send _storeNamesVector jm_get_1 _index))
                (JR.send _storeSelect jm_addOption_1 _storeName))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _success (JR.concat _success (JR.str _storeSelect)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "generateSelect()")))
            (jreturn _success)))))))
(define (StoreFrontsHelper.jclassValue) StoreFrontsHelper%)
(JR.registerType "StoreFrontsHelper" StoreFrontsHelper%)

(JR.registerClass! StoreFrontsHelper% BasicTable% #f)

(define StoreFrontsHelper.jcell_CLASS 'jnone)
(define (StoreFrontsHelper.jstatic_CLASS)
  (when (eq? StoreFrontsHelper.jcell_CLASS 'jnone) (set! StoreFrontsHelper.jcell_CLASS "class"))
  StoreFrontsHelper.jcell_CLASS)
(define (StoreFrontsHelper.jsetstatic_CLASS value)
  (JR.clinitChain BasicTable%) (set! StoreFrontsHelper.jcell_CLASS value))

(define StoreFrontsHelper.jcell_TEXT 'jnone)
(define (StoreFrontsHelper.jstatic_TEXT)
  (when (eq? StoreFrontsHelper.jcell_TEXT 'jnone) (set! StoreFrontsHelper.jcell_TEXT "text"))
  StoreFrontsHelper.jcell_TEXT)
(define (StoreFrontsHelper.jsetstatic_TEXT value)
  (JR.clinitChain BasicTable%) (set! StoreFrontsHelper.jcell_TEXT value))

(define (StoreFrontsHelper.jinit_2 this _hashMap _pageContext)
  (BasicTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (set-field! f_commonPhoneStrings this (CommonPhoneStrings.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_portion this (Portion.jnew_1 _hashMap)))))
(define (StoreFrontsHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain BasicTable%)
  (define this (new StoreFrontsHelper% [jclass "StoreFrontsHelper"]))
  (StoreFrontsHelper.jinit_2 this _hashMap _pageContext)
  this)



