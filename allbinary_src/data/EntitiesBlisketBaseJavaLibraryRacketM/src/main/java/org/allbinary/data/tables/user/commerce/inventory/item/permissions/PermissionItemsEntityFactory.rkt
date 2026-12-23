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
;; package org.allbinary.data.tables.user.commerce.inventory.item.permissions

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./PermissionItemsEntity.rkt" (PermissionItemsEntity.jnew_0)])
(provide (all-defined-out))

(define PermissionItemsEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory")
    (field [f_logUtil JR.null])))
(define (PermissionItemsEntityFactory.jclassValue) PermissionItemsEntityFactory%)
(JR.registerType "PermissionItemsEntityFactory" PermissionItemsEntityFactory%)

(define PermissionItemsEntityFactory.jcell_instance 'jnone)
(define (PermissionItemsEntityFactory.jstatic_instance)
  (when (eq? PermissionItemsEntityFactory.jcell_instance 'jnone) (set! PermissionItemsEntityFactory.jcell_instance (PermissionItemsEntityFactory.jnew_0)))
  PermissionItemsEntityFactory.jcell_instance)
(define (PermissionItemsEntityFactory.jsetstatic_instance value) (set! PermissionItemsEntityFactory.jcell_instance value))

(define (PermissionItemsEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (PermissionItemsEntityFactory.jnew_0)
  (define this (new PermissionItemsEntityFactory% [jclass "PermissionItemsEntityFactory"]))
  (PermissionItemsEntityFactory.jinit_0 this)
  this)

(define (PermissionItemsEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PermissionItemsEntityFactory.jstatic_instance)))))

(define (PermissionItemsEntityFactory.jm_getPermissionItemsEntityInstance_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "PermissionItemsEntityFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (PermissionItemsEntity.jnew_0))))))



