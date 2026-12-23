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
;; package org.allbinary.data.tables.category

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./CategoryEntity.rkt" (CategoryEntity.jnew_0)])
(provide (all-defined-out))

(define CategoryEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.category.CategoryEntityFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getCategoryEntityInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this "getCategoryEntityInstance()" _e)))
            (jreturn JR.null)))])
            (jreturn (CategoryEntity.jnew_0))))))))
(define (CategoryEntityFactory.jclassValue) CategoryEntityFactory%)
(JR.registerType "CategoryEntityFactory" CategoryEntityFactory%)

(define CategoryEntityFactory.jcell_instance 'jnone)
(define (CategoryEntityFactory.jstatic_instance)
  (when (eq? CategoryEntityFactory.jcell_instance 'jnone) (set! CategoryEntityFactory.jcell_instance (CategoryEntityFactory.jnew_0)))
  CategoryEntityFactory.jcell_instance)
(define (CategoryEntityFactory.jsetstatic_instance value) (set! CategoryEntityFactory.jcell_instance value))

(define (CategoryEntityFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (CategoryEntityFactory.jnew_0)
  (define this (new CategoryEntityFactory% [jclass "CategoryEntityFactory"]))
  (CategoryEntityFactory.jinit_0 this)
  this)

(define (CategoryEntityFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CategoryEntityFactory.jstatic_instance)))))



