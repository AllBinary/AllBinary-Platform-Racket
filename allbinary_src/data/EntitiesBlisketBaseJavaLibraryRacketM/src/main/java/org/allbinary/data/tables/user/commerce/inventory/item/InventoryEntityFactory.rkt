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
;; package org.allbinary.data.tables.user.commerce.inventory.item

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./InventoryEntity.rkt" (InventoryEntity.jnew_0)])
(provide (all-defined-out))

(define InventoryEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInventoryEntityInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "getInventoryEntityInstance()" _e)))
            (jreturn JR.null)))])
            (jreturn (InventoryEntity.jnew_0))))))))
(define (InventoryEntityFactory.jclassValue) InventoryEntityFactory%)
(JR.registerType "InventoryEntityFactory" InventoryEntityFactory%)

(define InventoryEntityFactory.jcell_instance 'jnone)
(define (InventoryEntityFactory.jstatic_instance)
  (when (eq? InventoryEntityFactory.jcell_instance 'jnone) (set! InventoryEntityFactory.jcell_instance (InventoryEntityFactory.jnew_0)))
  InventoryEntityFactory.jcell_instance)
(define (InventoryEntityFactory.jsetstatic_instance value) (set! InventoryEntityFactory.jcell_instance value))

(define (InventoryEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (InventoryEntityFactory.jnew_0)
  (define this (new InventoryEntityFactory% [jclass "InventoryEntityFactory"]))
  (InventoryEntityFactory.jinit_0 this)
  this)

(define (InventoryEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InventoryEntityFactory.jstatic_instance)))))



