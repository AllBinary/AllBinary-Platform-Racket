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
  "../../org/allbinary/business/context/AbContext.rkt"
  "./TagHelperInterface.rkt")
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/AcceptableResponseGenerator.rkt" (AcceptableResponseGenerator.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/UserEmailEventNameData.rkt" (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons.rkt" (AdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/event/handler/factory/StoreAdminUserEmailEventHandlerSingletons.rkt" (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/AdminEmailInfo.rkt" (AdminEmailInfo.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/EmailInfo.rkt" (EmailInfo.jnew_1)])
(lazy-require ["../../org/allbinary/logic/communication/smtp/info/StoreEmailInfo.rkt" (StoreEmailInfo.jnew_3)])
(lazy-require ["../../org/allbinary/logic/control/search/SearchParams.rkt" (SearchParams.jnew_1)])
(lazy-require ["../../org/allbinary/logic/control/search/SearchRequest.rkt" (SearchRequest.jnew_6)])
(lazy-require ["../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../views/admin/inventory/listings/ProductListingFactory.rkt" (ProductListingFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../org/allbinary/business/context/AbContext.rkt"))
(provide (all-from-out "./TagHelperInterface.rkt"))

(define StaticPagesRequestHelper%
  (class AbContext%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.StaticPagesRequestHelper")
    (field [f_abeClientInformation JR.null])
    (field [f_request JR.null])
    (field [f_storeName JR.null])
    (field [f_searchParams JR.null])
    (field [f_xslFile JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeName this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (JR.set-field! f_searchParams this (SearchParams.jnew_1 (JR.get-field f_request this))))))
    (define/public (jm_email_0)
    (let ([_storeFrontInterface JR.null][_adminEmailSubject JR.null][_adminEmailTextBody JR.null][_adminBasicEmailInfo JR.null][_storeAdminBasicEmailInfo JR.null][_storeAdminEmailInfo JR.null][_adminEmailInfo JR.null][_adminUserEmailEventHandler JR.null][_storeAdminUserEmailEventHandler JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "email" _e)))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Generated Static Pages Notification Email" this "email")))
            (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.get-field f_storeName this)))
            (set! _adminEmailSubject "Generated Static Pages Email Notification")
            (set! _adminEmailTextBody (JR.concat "Generated static pages for store: " (JR.get-field f_storeName this)))
            (set! _adminBasicEmailInfo (AdminEmailInfo.jnew_2 _adminEmailSubject _adminEmailTextBody))
            (set! _storeAdminBasicEmailInfo (StoreEmailInfo.jnew_3 _storeFrontInterface _adminEmailSubject _adminEmailTextBody))
            (set! _storeAdminEmailInfo (EmailInfo.jnew_1 _storeAdminBasicEmailInfo))
            (set! _adminEmailInfo (EmailInfo.jnew_1 _adminBasicEmailInfo))
            (set! _adminUserEmailEventHandler (JR.send (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES)))
            (set! _storeAdminUserEmailEventHandler (JR.send (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0) jm_getInstance_3 (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES) (JR.get-field f_abeClientInformation this) _storeFrontInterface))
            (JR.send _storeAdminUserEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES) _storeAdminEmailInfo)
            (JR.send _adminUserEmailEventHandler jm_receiveEmailInfo_2 (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES) _adminEmailInfo)))))
    (define/public (jm_generateStaticPages_0)
    (let ([_contentType JR.null][_searchRequest JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to generate staticpages table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "generateStaticPages()" _e)))
            (jreturn _error)))])
            (set! _contentType (JR.send (AcceptableResponseGenerator.jm_getInstance_0) jm_get_1 (JR.get-field f_request this)))
            (set! _searchRequest (SearchRequest.jnew_6 JR.null (JR.get-field f_searchParams this) (JR.get-field f_xslFile this) _contentType (JR.send this jm_getPropertiesHashMap_0) (JR.send this jm_getPageContext_0)))
            (set! _success (JR.send (ProductListingFactory.jm_getInstance_1 _searchRequest) jm_generateAll_1 (JR.get-field f_storeName this)))
            (JR.send this jm_email_0)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "generateStaticPages()")))
            (jreturn _success)))))
    (define/public (jm_makePublic_0)
    (let ([_storeFrontInterface JR.null][_fromAbPath JR.null][_toAbPath JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to makePublic")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "makePublic()" _e)))
            (jreturn _error)))])
            (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.get-field f_storeName this)))
            (set! _fromAbPath (AbPath.jnew_2 (JR.concat (JR.send _storeFrontInterface jm_getTestHtmlPath_0) (JR.send _storeFrontInterface jm_getStaticPath_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (set! _toAbPath (AbPath.jnew_2 (JR.concat (JR.concat (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.send _storeFrontInterface jm_getName_0)) (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))) (JR.send _storeFrontInterface jm_getStaticPath_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
            (JR.send (FileUtil.jm_getInstance_0) jm_copy_2 _fromAbPath _toAbPath)
            (set! _success "Made Public")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "makePublic()")))
            (jreturn _success)))))))
(define (StaticPagesRequestHelper.jclassValue) StaticPagesRequestHelper%)
(JR.registerType "StaticPagesRequestHelper" StaticPagesRequestHelper%)

(JR.registerClass! StaticPagesRequestHelper% AbContext% #f)

(define (StaticPagesRequestHelper.jinit_2 this _propertiesHashMap _pageContext)
  (AbContext.jinit_2 this _propertiesHashMap _pageContext)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (JR.set-field! f_xslFile this (JR.send _propertiesHashMap jm_get_1 (JR.get-field f_TEMPLATEFILENAME (TransformInfoData.jm_getInstance_0))))
        (JR.send this jm_getFormData_0))))
(define (StaticPagesRequestHelper.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain AbContext%)
  (define this (new StaticPagesRequestHelper% [jclass "StaticPagesRequestHelper"]))
  (StaticPagesRequestHelper.jinit_2 this _propertiesHashMap _pageContext)
  this)



