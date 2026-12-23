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
;; package workflows.template.data

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/HashMap.rkt"
  "../../../org/allbinary/logic/control/workflow/StoreWorkFlowInterface.rkt"
  "./BasicWorkFlow.rkt")
(lazy-require ["../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicWorkFlow.rkt"))
(provide (all-from-out "../../../org/allbinary/logic/control/workflow/StoreWorkFlowInterface.rkt"))

(define BasicStoreWorkFlow%
  (class BasicWorkFlow%
    (super-new)
    (define/override (jm_getClass_0) "workflows.template.data.BasicStoreWorkFlow")
    (define/public (jm_getStoreName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send this jm_getPropertiesHashMap_0) jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)))))))))
(define (BasicStoreWorkFlow.jclassValue) BasicStoreWorkFlow%)
(JR.registerType "BasicStoreWorkFlow" BasicStoreWorkFlow%)

(JR.registerClass! BasicStoreWorkFlow% BasicWorkFlow% #f)

(define (BasicStoreWorkFlow.jinit_2 this _propertiesHashMap _pageContext)
  (BasicWorkFlow.jinit_2 this _propertiesHashMap _pageContext)
    (let ()
      (let/ec jreturn
        (void))))
(define (BasicStoreWorkFlow.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain BasicWorkFlow%)
  (define this (new BasicStoreWorkFlow% [jclass "BasicStoreWorkFlow"]))
  (BasicStoreWorkFlow.jinit_2 this _propertiesHashMap _pageContext)
  this)



