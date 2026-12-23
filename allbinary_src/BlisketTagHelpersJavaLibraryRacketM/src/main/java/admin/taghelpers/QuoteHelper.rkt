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
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFront.rkt" (StoreFront.jnew_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/business/installer/Portion.rkt" (Portion.jnew_1)])
(lazy-require ["../../org/allbinary/data/tables/user/UserEntityFactory.rkt" (UserEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/data/tables/user/quoterequest/QuoteRequestEntityFactory.rkt" (QuoteRequestEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/UserEmailEventNameData.rkt" (UserEmailEventNameData.jstatic_QUOTEREQUEST)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons.rkt" (AdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/handler/factory/StoreAdminUserEmailEventHandlerSingletons.rkt" (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/handler/factory/UserEmailEventHandlerSingletons.rkt" (UserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/EmailInfo.rkt" (EmailInfo.jnew_1)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/StoreEmailInfo.rkt" (StoreEmailInfo.jnew_3)])
(lazy-require ["../../org/allbinary/logic/communication/sql/AbSqlTableUtil.rkt" (AbSqlTableUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./BasicTable.rkt"))

(define QuoteHelper%
  (class BasicTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.QuoteHelper")
    (field [f_logUtil JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_portion JR.null])
    (define/public (jm_emailUser_1 _quoteRequest)
    (let ([_user JR.null][_userEmailSubject JR.null][_stringBuffer JR.null][_userEmailTextBody JR.null][_basicEmailInfo JR.null][_emailInfo JR.null][_userEmailEventHandler JR.null])
      (let/ec jreturn
        (set! _user (JR.send (UserEntityFactory.jm_getInstance_0) jm_getUser_1 (JR.send _quoteRequest jm_getUserName_0)))
        (set! _userEmailSubject "Quote Request Receipt")
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "This is just a verification email. ")
        (JR.send _stringBuffer jm_append_1 "We usually respond to quote request within 24 hours.")
        (JR.send _stringBuffer jm_append_1 "\n\nThank You For Your Business.")
        (set! _userEmailTextBody (JR.send _stringBuffer jm_toString_0))
        (set! _basicEmailInfo (StoreEmailInfo.jnew_3 (JR.get-field f_storeFrontInterface this) _userEmailSubject _userEmailTextBody))
        (set! _emailInfo (EmailInfo.jnew_1 _basicEmailInfo))
        (set! _userEmailEventHandler (JR.send (UserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_3 (JR.get-field f_abeClientInformation this) (UserEmailEventNameData.jstatic_QUOTEREQUEST) _user))
        (JR.send _userEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_QUOTEREQUEST) _emailInfo))))
    (define/public (jm_emailAdmins_1 _quoteRequest)
    (let ([_adminEmailSubject JR.null][_stringBuffer JR.null][_adminEmailTextBody JR.null][_basicEmailInfo JR.null][_emailInfo JR.null][_storeAdminUserEmailEventHandler JR.null][_adminUserEmailEventHandler JR.null])
      (let/ec jreturn
        (set! _adminEmailSubject "Quote Request")
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "\nUserName: ")
        (JR.send _stringBuffer jm_append_1 (JR.send _quoteRequest jm_getUserName_0))
        (JR.send _stringBuffer jm_append_1 "\nProject Info: \n")
        (JR.send _stringBuffer jm_append_1 (JR.send _quoteRequest jm_getProjectInfo_0))
        (JR.send _stringBuffer jm_append_1 "\nUser Comments: \n")
        (JR.send _stringBuffer jm_append_1 (JR.send _quoteRequest jm_getUserComments_0))
        (JR.send _stringBuffer jm_append_1 "\nBudget: \n")
        (JR.send _stringBuffer jm_append_1 (JR.send _quoteRequest jm_getBudget_0))
        (JR.send _stringBuffer jm_append_1 "\nTime Frame: \n")
        (JR.send _stringBuffer jm_append_1 (JR.send _quoteRequest jm_getTimeFrame_0))
        (JR.send _stringBuffer jm_append_1 "\nComments: \n")
        (JR.send _stringBuffer jm_append_1 (JR.send _quoteRequest jm_getComments_0))
        (set! _adminEmailTextBody (JR.send _stringBuffer jm_toString_0))
        (set! _basicEmailInfo (StoreEmailInfo.jnew_3 (JR.get-field f_storeFrontInterface this) _adminEmailSubject _adminEmailTextBody))
        (set! _emailInfo (EmailInfo.jnew_1 _basicEmailInfo))
        (set! _storeAdminUserEmailEventHandler (JR.send (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) (UserEmailEventNameData.jstatic_QUOTEREQUEST)))
        (set! _adminUserEmailEventHandler (JR.send (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_3 (UserEmailEventNameData.jstatic_QUOTEREQUEST) (JR.get-field f_abeClientInformation this) (JR.get-field f_storeFrontInterface this)))
        (JR.send _storeAdminUserEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_QUOTEREQUEST) _emailInfo)
        (JR.send _adminUserEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_QUOTEREQUEST) _emailInfo))))
    (define/public (jm_email_0)
    (let ([_quoteRequestEntity JR.null][_userName JR.null][_vector JR.null][_id JR.null][_size JR.null][_nextId JR.null][_index JR.null][_quoteRequest JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "email" _e)))
            (jreturn "Thank You For Your Business.<p>")))])
            (set! _quoteRequestEntity (JR.send (QuoteRequestEntityFactory.jm_getInstance_0) jm_getQuoteRequestEntityInstance_0))
            (set! _userName (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0))
            (set! _vector (JR.send _quoteRequestEntity jm_getIds_1 _userName))
            (set! _id 0)
            (set! _size (JR.send _vector jm_size_0))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _nextId (JR.i32 (JR.toIntegral (JR.send _vector jm_get_1 _index))))
                (when (< _id _nextId)
                    (begin
                    (set! _id _nextId))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _quoteRequest (JR.send _quoteRequestEntity jm_get_2 _userName _id))
            (if (not (JR.null? _quoteRequest))
                (begin
                (JR.send this jm_emailUser_1 _quoteRequest)
                (JR.send this jm_emailAdmins_1 _quoteRequest)
                (jreturn "Thank You For Your Business.<p/>"))
                (begin
                (raise (JR.newException "Exception" "No Quote Request"))))))))
    (define/override (jm_drop_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to drop QuoteRequest table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_DROP (JR.get-field f_commonStrings this)) _e)))
            (jreturn _error)))])
            (set! _success (JR.send (JR.send (QuoteRequestEntityFactory.jm_getInstance_0) jm_getQuoteRequestEntityInstance_0) jm_dropTable_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this (JR.get-field f_DROP (JR.get-field f_commonStrings this)))))
            (jreturn _success)))))
    (define/override (jm_create_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to create new QuoteRequest table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "create()" _e)))
            (jreturn _error)))])
            (set! _success (JR.send (JR.send (QuoteRequestEntityFactory.jm_getInstance_0) jm_getQuoteRequestEntityInstance_0) jm_createTable_0))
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
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_restoreTable_2 (JR.send (QuoteRequestEntityFactory.jm_getInstance_0) jm_getQuoteRequestEntityInstance_0) (JR.get-field f_portion this)))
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
            (set! _result (JR.send (AbSqlTableUtil.jm_getInstance_0) jm_backupTable_1 (JR.send (QuoteRequestEntityFactory.jm_getInstance_0) jm_getQuoteRequestEntityInstance_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "backup()")))
            (jreturn _result)))))))
(define (QuoteHelper.jclassValue) QuoteHelper%)
(JR.registerType "QuoteHelper" QuoteHelper%)

(JR.registerClass! QuoteHelper% BasicTable% #f)

(define (QuoteHelper.jinit_2 this _hashMap _pageContext)
  (BasicTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
    (let ([_storeName JR.null])
      (let/ec jreturn
        (set! _storeName (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (if (not (JR.null? _storeName))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName)))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFront.jnew_0))))
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _pageContext))
        (JR.set-field! f_portion this (Portion.jnew_1 _hashMap)))))
(define (QuoteHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain BasicTable%)
  (define this (new QuoteHelper% [jclass "QuoteHelper"]))
  (QuoteHelper.jinit_2 this _hashMap _pageContext)
  this)



