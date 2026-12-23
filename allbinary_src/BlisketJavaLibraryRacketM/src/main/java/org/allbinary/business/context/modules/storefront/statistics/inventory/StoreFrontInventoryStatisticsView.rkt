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
;; package org.allbinary.business.context.modules.storefront.statistics.inventory

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["./StoreFrontInventoryStatisticsData.rkt" (StoreFrontInventoryStatisticsData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define StoreFrontInventoryStatisticsView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView")
    (field [f_storeFrontInventoryStatisticsInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (JR.get-field f_storeFrontInventoryStatisticsInterface this) jm_toHashMap_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (StoreFrontInventoryStatisticsData.jm_getInstance_0)) _hashMap))
        (jreturn _node))))))
(define (StoreFrontInventoryStatisticsView.jclassValue) StoreFrontInventoryStatisticsView%)
(JR.registerType "StoreFrontInventoryStatisticsView" StoreFrontInventoryStatisticsView%)

(define (StoreFrontInventoryStatisticsView.jinit_1 this _storeFrontInventoryStatisticsInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeFrontInventoryStatisticsInterface this _storeFrontInventoryStatisticsInterface))))
(define (StoreFrontInventoryStatisticsView.jnew_1 _storeFrontInventoryStatisticsInterface)
  (define this (new StoreFrontInventoryStatisticsView% [jclass "StoreFrontInventoryStatisticsView"]))
  (StoreFrontInventoryStatisticsView.jinit_1 this _storeFrontInventoryStatisticsInterface)
  this)



