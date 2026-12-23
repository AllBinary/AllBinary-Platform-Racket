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
;; package org.allbinary.business.context.modules.storefronts

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./BasicStoreFrontsEntity.rkt" (BasicStoreFrontsEntity.jnew_0)])
(provide (all-defined-out))

(define BasicStoreFrontFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.modules.storefronts.BasicStoreFrontFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getInstance_1 _storeName)
    (let ([_storeFronts JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (set! _storeFronts (BasicStoreFrontsEntity.jnew_0))
            (jreturn (JR.send _storeFronts jm_getStoreFrontInterface_1 _storeName))))))))
(define (BasicStoreFrontFactory.jclassValue) BasicStoreFrontFactory%)
(JR.registerType "BasicStoreFrontFactory" BasicStoreFrontFactory%)

(define BasicStoreFrontFactory.jcell_instance 'jnone)
(define (BasicStoreFrontFactory.jstatic_instance)
  (when (eq? BasicStoreFrontFactory.jcell_instance 'jnone) (set! BasicStoreFrontFactory.jcell_instance (BasicStoreFrontFactory.jnew_0)))
  BasicStoreFrontFactory.jcell_instance)
(define (BasicStoreFrontFactory.jsetstatic_instance value) (set! BasicStoreFrontFactory.jcell_instance value))

(define (BasicStoreFrontFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasicStoreFrontFactory.jnew_0)
  (define this (new BasicStoreFrontFactory% [jclass "BasicStoreFrontFactory"]))
  (BasicStoreFrontFactory.jinit_0 this)
  this)

(define (BasicStoreFrontFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BasicStoreFrontFactory.jstatic_instance)))))



