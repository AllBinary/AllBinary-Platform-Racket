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
;; package views.admin.inventory.listings

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../views/generic/inventory/InventorySearch.rkt" (InventorySearch.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define InventoryViewFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.listings.InventoryViewFactory")))
(define (InventoryViewFactory.jclassValue) InventoryViewFactory%)
(JR.registerType "InventoryViewFactory" InventoryViewFactory%)

(define (InventoryViewFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InventoryViewFactory.jnew_0)
  (define this (new InventoryViewFactory% [jclass "InventoryViewFactory"]))
  (InventoryViewFactory.jinit_0 this)
  this)

(define (InventoryViewFactory.jm_getInstance_1 _searchRequest)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "InventoryViewFactory" "getInstance(SearchRequest)" _e)))
            (jreturn JR.null)))])
            (jreturn (InventorySearch.jnew_1 _searchRequest))))))



