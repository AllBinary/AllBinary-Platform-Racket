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
;; package org.allbinary.data.tables.user.commerce.inventory.item.groups

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./BasicGroupItemsEntity.rkt" (BasicGroupItemsEntity.jnew_0)])
(provide (all-defined-out))

(define BasicGroupItemsEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getBasicGroupItemsEntityInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (BasicGroupItemsEntity.jnew_0))))))))
(define (BasicGroupItemsEntityFactory.jclassValue) BasicGroupItemsEntityFactory%)
(JR.registerType "BasicGroupItemsEntityFactory" BasicGroupItemsEntityFactory%)

(define BasicGroupItemsEntityFactory.jcell_instance 'jnone)
(define (BasicGroupItemsEntityFactory.jstatic_instance)
  (when (eq? BasicGroupItemsEntityFactory.jcell_instance 'jnone) (set! BasicGroupItemsEntityFactory.jcell_instance (BasicGroupItemsEntityFactory.jnew_0)))
  BasicGroupItemsEntityFactory.jcell_instance)
(define (BasicGroupItemsEntityFactory.jsetstatic_instance value) (set! BasicGroupItemsEntityFactory.jcell_instance value))

(define (BasicGroupItemsEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasicGroupItemsEntityFactory.jnew_0)
  (define this (new BasicGroupItemsEntityFactory% [jclass "BasicGroupItemsEntityFactory"]))
  (BasicGroupItemsEntityFactory.jinit_0 this)
  this)

(define (BasicGroupItemsEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BasicGroupItemsEntityFactory.jstatic_instance)))))



