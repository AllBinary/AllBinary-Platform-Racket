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
  "./TagHelper.rkt")
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelper.rkt"))

(define BasketHelper%
  (class TagHelper%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.BasketHelper")
    (field [f_logUtil JR.null])
    (field [f_weblisketSession JR.null])
    (field [f_storeFrontInterface JR.null])
    (field [f_propertiesHashMap JR.null])
    (field [f_pageContext JR.null])
    (field [f_MAX 0])
    (define/public (jm_isBasketEmpty_0)
    (let ([_basket JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "isBasketEmpty()" _e)))
            (jreturn #t)))])
            (set! _basket (JR.send (JR.send (JR.get-field f_weblisketSession this) jm_getOrder_0) jm_getBasket_0))
            (if (<= (JR.valueCall (JR.send _basket jm_getNumberOfItems_0) 'jm_intValue_0) 0)
                (begin
                (jreturn #t))
                (begin
                (jreturn #f)))))))))
(define (BasketHelper.jclassValue) BasketHelper%)
(JR.registerType "BasketHelper" BasketHelper%)

(JR.registerClass! BasketHelper% TagHelper% #f)

(define (BasketHelper.jinit_2 this _hashMap _pageContext)
  (TagHelper.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    (set-field! f_MAX this 200)
    (let ([_storeName JR.null])
      (let/ec jreturn
        (JR.set-field! f_propertiesHashMap this _hashMap)
        (JR.set-field! f_pageContext this _pageContext)
        (set! _storeName (JR.send (JR.get-field f_propertiesHashMap this) jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
        (when (not (JR.null? _storeName))
            (begin
            (JR.set-field! f_storeFrontInterface this (StoreFrontFactory.jm_getInstance_1 _storeName))))
        (JR.set-field! f_weblisketSession this (WeblisketSession.jnew_2 _hashMap _pageContext)))))
(define (BasketHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain TagHelper%)
  (define this (new BasketHelper% [jclass "BasketHelper"]))
  (BasketHelper.jinit_2 this _hashMap _pageContext)
  this)



