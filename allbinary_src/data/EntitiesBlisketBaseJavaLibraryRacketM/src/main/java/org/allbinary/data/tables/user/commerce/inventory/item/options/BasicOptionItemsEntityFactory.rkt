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
;; package org.allbinary.data.tables.user.commerce.inventory.item.options

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./BasicOptionItemsEntity.rkt" (BasicOptionItemsEntity.jnew_0)])
(provide (all-defined-out))

(define BasicOptionItemsEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getBasicOptionItemsEntityInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (BasicOptionItemsEntity.jnew_0))))))))
(define (BasicOptionItemsEntityFactory.jclassValue) BasicOptionItemsEntityFactory%)
(JR.registerType "BasicOptionItemsEntityFactory" BasicOptionItemsEntityFactory%)

(define BasicOptionItemsEntityFactory.jcell_instance 'jnone)
(define (BasicOptionItemsEntityFactory.jstatic_instance)
  (when (eq? BasicOptionItemsEntityFactory.jcell_instance 'jnone) (set! BasicOptionItemsEntityFactory.jcell_instance (BasicOptionItemsEntityFactory.jnew_0)))
  BasicOptionItemsEntityFactory.jcell_instance)
(define (BasicOptionItemsEntityFactory.jsetstatic_instance value) (set! BasicOptionItemsEntityFactory.jcell_instance value))

(define (BasicOptionItemsEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasicOptionItemsEntityFactory.jnew_0)
  (define this (new BasicOptionItemsEntityFactory% [jclass "BasicOptionItemsEntityFactory"]))
  (BasicOptionItemsEntityFactory.jinit_0 this)
  this)

(define (BasicOptionItemsEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BasicOptionItemsEntityFactory.jstatic_instance)))))



