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
;; package org.allbinary.business.context.modules.storefront.statistics.users

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["./StoreFrontUsersStatisticsData.rkt" (StoreFrontUsersStatisticsData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define StoreFrontUsersStatisticsView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView")
    (field [f_storeFrontUsersStatisticsInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (JR.get-field f_storeFrontUsersStatisticsInterface this) jm_toHashMap_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (StoreFrontUsersStatisticsData.jm_getInstance_0)) _hashMap))
        (jreturn _node))))))
(define (StoreFrontUsersStatisticsView.jclassValue) StoreFrontUsersStatisticsView%)
(JR.registerType "StoreFrontUsersStatisticsView" StoreFrontUsersStatisticsView%)

(define (StoreFrontUsersStatisticsView.jinit_1 this _storeFrontUsersStatisticsInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeFrontUsersStatisticsInterface this _storeFrontUsersStatisticsInterface))))
(define (StoreFrontUsersStatisticsView.jnew_1 _storeFrontUsersStatisticsInterface)
  (define this (new StoreFrontUsersStatisticsView% [jclass "StoreFrontUsersStatisticsView"]))
  (StoreFrontUsersStatisticsView.jinit_1 this _storeFrontUsersStatisticsInterface)
  this)



