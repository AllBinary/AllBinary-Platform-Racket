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
;; package org.allbinary.business.context.modules.storefront.statistics.orders.history

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["./StoreFrontOrdersHistoryStatisticsData.rkt" (StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define StoreFrontOrdersHistoryStatisticsView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView")
    (field [f_storeFrontOrdersHistoryStatisticsInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (JR.get-field f_storeFrontOrdersHistoryStatisticsInterface this) jm_toHashMap_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0)) _hashMap))
        (jreturn _node))))))
(define (StoreFrontOrdersHistoryStatisticsView.jclassValue) StoreFrontOrdersHistoryStatisticsView%)
(JR.registerType "StoreFrontOrdersHistoryStatisticsView" StoreFrontOrdersHistoryStatisticsView%)

(define (StoreFrontOrdersHistoryStatisticsView.jinit_1 this _storeFrontOrdersHistoryStatisticsInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeFrontOrdersHistoryStatisticsInterface this _storeFrontOrdersHistoryStatisticsInterface))))
(define (StoreFrontOrdersHistoryStatisticsView.jnew_1 _storeFrontOrdersHistoryStatisticsInterface)
  (define this (new StoreFrontOrdersHistoryStatisticsView% [jclass "StoreFrontOrdersHistoryStatisticsView"]))
  (StoreFrontOrdersHistoryStatisticsView.jinit_1 this _storeFrontOrdersHistoryStatisticsInterface)
  this)



