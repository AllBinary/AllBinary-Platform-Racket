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
;; package org.allbinary.data.tables.context.module.storefronts

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./StoreFrontsEntity.rkt" (StoreFrontsEntity.jnew_0)])
(provide (all-defined-out))

(define StoreFrontsEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getStoreFrontsEntityInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (StoreFrontsEntity.jnew_0))))))))
(define (StoreFrontsEntityFactory.jclassValue) StoreFrontsEntityFactory%)
(JR.registerType "StoreFrontsEntityFactory" StoreFrontsEntityFactory%)

(define StoreFrontsEntityFactory.jcell_instance 'jnone)
(define (StoreFrontsEntityFactory.jstatic_instance)
  (when (eq? StoreFrontsEntityFactory.jcell_instance 'jnone) (set! StoreFrontsEntityFactory.jcell_instance (StoreFrontsEntityFactory.jnew_0)))
  StoreFrontsEntityFactory.jcell_instance)
(define (StoreFrontsEntityFactory.jsetstatic_instance value) (set! StoreFrontsEntityFactory.jcell_instance value))

(define (StoreFrontsEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (StoreFrontsEntityFactory.jnew_0)
  (define this (new StoreFrontsEntityFactory% [jclass "StoreFrontsEntityFactory"]))
  (StoreFrontsEntityFactory.jinit_0 this)
  this)

(define (StoreFrontsEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StoreFrontsEntityFactory.jstatic_instance)))))



