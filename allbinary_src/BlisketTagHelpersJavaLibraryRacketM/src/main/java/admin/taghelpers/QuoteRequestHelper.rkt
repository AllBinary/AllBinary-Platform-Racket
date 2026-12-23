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
  "../../java/lang/Boolean.rkt"
  "./ModifyTable.rkt")
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/business/user/quoterequest/QuoteRequest.rkt" (QuoteRequest.jnew_2)])
(lazy-require ["../../org/allbinary/data/tables/user/quoterequest/QuoteRequestEntityFactory.rkt" (QuoteRequestEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ModifyTable.rkt"))

;TWB - Am I missing the correct Quote Request? Probably not
(define QuoteRequestHelper%
  (class ModifyTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.QuoteRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_quoteRequest JR.null])
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_quoteRequest this) jm_isValid_0)))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_quoteRequest this) jm_validationInfo_0)))))
    (define/override (jm_insert_0)
    (let ([_values JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to add QuoteRequest")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "add()" _e)))
            (jreturn _error)))])
            (set! _values (JR.send (JR.get-field f_quoteRequest this) jm_toVector_0))
            (JR.send (JR.send (QuoteRequestEntityFactory.jm_getInstance_0) jm_getQuoteRequestEntityInstance_0) jm_insert_1 _values)
            (set! _success "New QuoteRequest Successfully added to the QuoteRequest Table")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "add()")))
            (jreturn _success)))))
    (define/override (jm_update_0)
    (let ([_values JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to update QuoteRequest")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _values (JR.send (JR.get-field f_quoteRequest this) jm_toHashMap_0))
            (JR.send (JR.send (QuoteRequestEntityFactory.jm_getInstance_0) jm_getQuoteRequestEntityInstance_0) jm_update_2 (JR.send (JR.get-field f_quoteRequest this) jm_getUserName_0) _values)
            (set! _success "New QuoteRequest Successfully updated")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "update()")))
            (jreturn _success)))))
    (define/override (jm_delete_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this))))))))
(define (QuoteRequestHelper.jclassValue) QuoteRequestHelper%)
(JR.registerType "QuoteRequestHelper" QuoteRequestHelper%)

(JR.registerClass! QuoteRequestHelper% ModifyTable% #f)

(define (QuoteRequestHelper.jinit_2 this _hashMap _pageContext)
  (ModifyTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_request JR.null][_storeName JR.null])
      (let/ec jreturn
        (set! _request (JR.send _pageContext jm_getRequest_0))
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _pageContext))
        (JR.set-field! f_quoteRequest this (QuoteRequest.jnew_2 (JR.send (JR.get-field f_weblisketSession this) jm_getUserName_0) _request))
        (set! _storeName (JR.send _hashMap jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (when (not (JR.null? _storeName))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName)))))))
(define (QuoteRequestHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain ModifyTable%)
  (define this (new QuoteRequestHelper% [jclass "QuoteRequestHelper"]))
  (QuoteRequestHelper.jinit_2 this _hashMap _pageContext)
  this)



