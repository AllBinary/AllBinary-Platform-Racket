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
;; package views.admin.storefront.statistics

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt")
(lazy-require ["../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../org/allbinary/business/context/modules/storefront/statistics/RealTimeStoreFrontStatistics.rkt" (RealTimeStoreFrontStatistics.jnew_1)])
(lazy-require ["../../../../org/allbinary/business/context/modules/storefront/statistics/RealTimeStoreFrontStatisticsView.rkt" (RealTimeStoreFrontStatisticsView.jnew_2)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../views/business/context/modules/storefront/HttpStoreComponentView.rkt"))

(define StoreFrontStatisticsComponent%
  (class HttpStoreComponentView%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.storefront.statistics.StoreFrontStatisticsComponent")
    (field [f_newStoreFrontInterface JR.null])
    (field [f_domNodeInterface JR.null])
    (define/public (jm_addDomNodeInterfaces_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addDomNodeInterface_1 (JR.get-field f_domNodeInterface this)))))
    (define/override (jm_view_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "view()" _e)))
            (raise _e)))])
            (JR.send this jm_addDomNodeInterfaces_0)
            (jreturn (super jm_view_0))))))))
(define (StoreFrontStatisticsComponent.jclassValue) StoreFrontStatisticsComponent%)
(JR.registerType "StoreFrontStatisticsComponent" StoreFrontStatisticsComponent%)

(JR.registerClass! StoreFrontStatisticsComponent% HttpStoreComponentView% #f)

(define (StoreFrontStatisticsComponent.jinit_1 this _transformInfoInterface)
  (HttpStoreComponentView.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_newStoreFrontInterface this (StoreFrontFactory.jm_getInstance_1 (JR.send _transformInfoInterface jm_getStoreName_0)))
        (JR.set-field! f_domNodeInterface this (RealTimeStoreFrontStatisticsView.jnew_2 (RealTimeStoreFrontStatistics.jnew_1 (JR.get-field f_newStoreFrontInterface this)) (JR.send (JR.send this jm_getWeblisketSession_0) jm_getRole_0))))))
(define (StoreFrontStatisticsComponent.jnew_1 _transformInfoInterface)
  (JR.clinitChain HttpStoreComponentView%)
  (define this (new StoreFrontStatisticsComponent% [jclass "StoreFrontStatisticsComponent"]))
  (StoreFrontStatisticsComponent.jinit_1 this _transformInfoInterface)
  this)



