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
;; package org.allbinary.data.tables.user.commerce.money.payment.transaction

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./TransactionResultEntity.rkt" (TransactionResultEntity.jnew_0)])
(provide (all-defined-out))

(define TransactionResultEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getTransactionResultEntityInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (TransactionResultEntity.jnew_0))))))))
(define (TransactionResultEntityFactory.jclassValue) TransactionResultEntityFactory%)
(JR.registerType "TransactionResultEntityFactory" TransactionResultEntityFactory%)

(define TransactionResultEntityFactory.jcell_instance 'jnone)
(define (TransactionResultEntityFactory.jstatic_instance)
  (when (eq? TransactionResultEntityFactory.jcell_instance 'jnone) (set! TransactionResultEntityFactory.jcell_instance (TransactionResultEntityFactory.jnew_0)))
  TransactionResultEntityFactory.jcell_instance)
(define (TransactionResultEntityFactory.jsetstatic_instance value) (set! TransactionResultEntityFactory.jcell_instance value))

(define (TransactionResultEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (TransactionResultEntityFactory.jnew_0)
  (define this (new TransactionResultEntityFactory% [jclass "TransactionResultEntityFactory"]))
  (TransactionResultEntityFactory.jinit_0 this)
  this)

(define (TransactionResultEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransactionResultEntityFactory.jstatic_instance)))))



