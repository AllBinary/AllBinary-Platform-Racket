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
;; package org.allbinary.data.tables.user.commerce.inventory.item.special

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./SpecialItemsEntity.rkt" (SpecialItemsEntity.jnew_0)])
(provide (all-defined-out))

(define SpecialItemsEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.item.special.SpecialItemsEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getSpecialItemsEntityInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (SpecialItemsEntity.jnew_0))))))))
(define (SpecialItemsEntityFactory.jclassValue) SpecialItemsEntityFactory%)
(JR.registerType "SpecialItemsEntityFactory" SpecialItemsEntityFactory%)

(define SpecialItemsEntityFactory.jcell_instance 'jnone)
(define (SpecialItemsEntityFactory.jstatic_instance)
  (when (eq? SpecialItemsEntityFactory.jcell_instance 'jnone) (set! SpecialItemsEntityFactory.jcell_instance (SpecialItemsEntityFactory.jnew_0)))
  SpecialItemsEntityFactory.jcell_instance)
(define (SpecialItemsEntityFactory.jsetstatic_instance value) (set! SpecialItemsEntityFactory.jcell_instance value))

(define (SpecialItemsEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (SpecialItemsEntityFactory.jnew_0)
  (define this (new SpecialItemsEntityFactory% [jclass "SpecialItemsEntityFactory"]))
  (SpecialItemsEntityFactory.jinit_0 this)
  this)

(define (SpecialItemsEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SpecialItemsEntityFactory.jstatic_instance)))))



