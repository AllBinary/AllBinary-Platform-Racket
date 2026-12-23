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
;; package tags.generic.inventory

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../tags/StoreValidationTransformTag.rkt")
(lazy-require ["../../../org/allbinary/logic/communication/http/request/AbResponseHandler.rkt" (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 AbResponseHandler.jm_sendJspTagRedirect_2)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../taghelpers/InventoryHelperFactory.rkt" (InventoryHelperFactory.jnew_0)])
(lazy-require ["../../../org/allbinary/globals/GLOBALS2.rkt" (GLOBALS2.jstatic_SEARCH GLOBALS2.jstatic_VIEWSUMMARY GLOBALS2.jstatic_VIEW)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../tags/StoreValidationTransformTag.rkt"))

(define InventoryTag%
  (class StoreValidationTransformTag%
    (super-new)
    (define/override (jm_getClass_0) "tags.generic.inventory.InventoryTag")
    (define/public (jm_search_0)
    (let ([_anyType JR.null][_addressHelperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to search Inventory by keyword")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "search()" _e)))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LICENSINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception in Exception Handling" this "search()" _e)))))])
                (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _error "<br>"))
                (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat (JR.concat "Exception: " (JR.str _e)) "<br>")))))])
            (set! _anyType (JR.send (InventoryHelperFactory.jnew_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _addressHelperClass (JR.javaClass _anyType))
            (set! _method (JR.send _addressHelperClass jm_getMethod_2 "search" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 _result)))))
    (define/public (jm_viewSummary_0)
    (let ([_anyType JR.null][_helperClass JR.null][_method JR.null][_result JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to View Summary")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "viewSummary()" _e)))
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e2 (JR.caughtThrowable jerror)])
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_LICENSINGERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception in Exception Handling" this "viewSummary())" _e)))))])
                (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat _error "<br>"))
                (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 (JR.concat (JR.concat "Exception: " (JR.str _e)) "<br>")))))])
            (set! _anyType (JR.send (InventoryHelperFactory.jnew_0) jm_getInstance_2 (JR.send this jm_getPropertiesHashMap_0) (JR.get-field f_pageContext this)))
            (set! _helperClass (JR.javaClass _anyType))
            (set! _method (JR.send _helperClass jm_getMethod_2 "viewSummary" JR.null))
            (set! _result (JR.send _method jm_invoke_2 _anyType JR.null))
            (JR.send (JR.send (JR.get-field f_pageContext this) jm_getOut_0) jm_print_1 _result)))))
    (define/override (jm_doStartTag_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.get-field f_pageContext this) _e)
            (jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))])
            (when (not (JR.null? (JR.send this jm_getCommand_0)))
                (begin
                (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_SEARCH)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Search Inventory View")
                    (JR.send this jm_setObjectFile_1 "views.generic.inventory.AutoSearchValidationInventoryView")
                    (JR.send this jm_search_0)
                    (jreturn (StoreValidationTransformTag.jstatic_EVAL_BODY_INCLUDE)))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_VIEWSUMMARY)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Inventory View")
                    (JR.send this jm_setObjectFile_1 "views.generic.inventory.AutoValidationInventoryView")
                    (JR.send this jm_viewSummary_0)
                    (jreturn (StoreValidationTransformTag.jstatic_EVAL_BODY_INCLUDE)))
                    (if (eq? (JR.send (JR.send this jm_getCommand_0) jm_compareTo_1 (GLOBALS2.jstatic_VIEW)) 0)
                    (begin
                    (JR.send this jm_setName_1 "Basic Inventory View")
                    (JR.send this jm_setObjectFile_1 "views.generic.inventory.AutoValidationInventoryView")
                    (jreturn (super jm_doStartTag_0)))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (JR.send this jm_getCommand_0)))))))))))
            (raise (JR.newException "Exception" "Command Null"))))))))
(define (InventoryTag.jclassValue) InventoryTag%)
(JR.registerType "InventoryTag" InventoryTag%)

(JR.registerClass! InventoryTag% StoreValidationTransformTag% #f)

(define (InventoryTag.jinit_0 this)
  (StoreValidationTransformTag.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (InventoryTag.jnew_0)
  (JR.clinitChain StoreValidationTransformTag%)
  (define this (new InventoryTag% [jclass "InventoryTag"]))
  (InventoryTag.jinit_0 this)
  this)



