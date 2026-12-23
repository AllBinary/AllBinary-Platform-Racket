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
(lazy-require ["./XmlOptionItemsEntity.rkt" (XmlOptionItemsEntity.jnew_0)])
(provide (all-defined-out))

(define XmlOptionItemsEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.item.options.XmlOptionItemsEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getXmlOptionItemsEntityInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (XmlOptionItemsEntity.jnew_0))))))))
(define (XmlOptionItemsEntityFactory.jclassValue) XmlOptionItemsEntityFactory%)
(JR.registerType "XmlOptionItemsEntityFactory" XmlOptionItemsEntityFactory%)

(define XmlOptionItemsEntityFactory.jcell_instance 'jnone)
(define (XmlOptionItemsEntityFactory.jstatic_instance)
  (when (eq? XmlOptionItemsEntityFactory.jcell_instance 'jnone) (set! XmlOptionItemsEntityFactory.jcell_instance (XmlOptionItemsEntityFactory.jnew_0)))
  XmlOptionItemsEntityFactory.jcell_instance)
(define (XmlOptionItemsEntityFactory.jsetstatic_instance value) (set! XmlOptionItemsEntityFactory.jcell_instance value))

(define (XmlOptionItemsEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (XmlOptionItemsEntityFactory.jnew_0)
  (define this (new XmlOptionItemsEntityFactory% [jclass "XmlOptionItemsEntityFactory"]))
  (XmlOptionItemsEntityFactory.jinit_0 this)
  this)

(define (XmlOptionItemsEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (XmlOptionItemsEntityFactory.jstatic_instance)))))



