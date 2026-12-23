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
;; package org.allbinary.business.context.modules.storefront

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/business/user/commerce/inventory/basket/BasketData.rkt" (BasketData.jstatic_NAME)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define StoreFrontView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefront.StoreFrontView")
    (field [f_logUtil JR.null])
    (field [f_storeFrontInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_storeFrontData JR.null][_node JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (JR.get-field f_storeFrontInterface this) jm_toHashMap_0))
        (set! _storeFrontData (StoreFrontData.jm_getInstance_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_CURRENTHOMEHOSTNAME _storeFrontData) (JR.send (JR.get-field f_storeFrontInterface this) jm_getCurrentHomeHostName_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_CURRENTHOMEHOSTNAMEPATH _storeFrontData) (JR.send (JR.get-field f_storeFrontInterface this) jm_getCurrentHomeHostNamePath_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_CURRENTHOSTNAME _storeFrontData) (JR.send (JR.get-field f_storeFrontInterface this) jm_getCurrentHostName_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_CURRENTHOSTNAMEPATH _storeFrontData) (JR.send (JR.get-field f_storeFrontInterface this) jm_getCurrentHostNamePath_0))
        (JR.send _hashMap jm_put_2 (BasketData.jstatic_NAME) (JR.send (JR.get-field f_storeFrontInterface this) jm_getBasketName_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME _storeFrontData) _hashMap))
        (jreturn _node))))))
(define (StoreFrontView.jclassValue) StoreFrontView%)
(JR.registerType "StoreFrontView" StoreFrontView%)

(define (StoreFrontView.jinit_1 this _storeFrontInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Constructing: StoreFrontView for: " (JR.send _storeFrontInterface jm_getName_0)) this (JR.get-field f_GET_INSTANCE _commonStrings))))
        (JR.set-field! f_storeFrontInterface this _storeFrontInterface))))
(define (StoreFrontView.jnew_1 _storeFrontInterface)
  (define this (new StoreFrontView% [jclass "StoreFrontView"]))
  (StoreFrontView.jinit_1 this _storeFrontInterface)
  this)



