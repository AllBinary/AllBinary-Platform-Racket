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
;; package org.allbinary.business.category.properties

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "./CategoryPropertiesFactoryInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./CategoryProperties.rkt" (CategoryProperties.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./CategoryPropertiesFactoryInterface.rkt"))

(define CategoryPropertiesFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.CategoryPropertiesFactory")
    (field [f_logUtil JR.null])
    (field [f_categoryPropertiesInterface JR.null])
    (define/public (jm_getInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_ENTITYFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn JR.null)))])
            (jreturn (JR.get-field f_categoryPropertiesInterface this))))))))
(define (CategoryPropertiesFactory.jclassValue) CategoryPropertiesFactory%)
(JR.registerType "CategoryPropertiesFactory" CategoryPropertiesFactory%)

(define (CategoryPropertiesFactory.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this (CategoryProperties.jnew_1 _name))))) jp1)]
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this (CategoryProperties.jnew_1 _node))))) jp1)]
        [else
         ((lambda (_categoryPropertiesHashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this (CategoryProperties.jnew_1 _categoryPropertiesHashMap))))) jp1)]))

(define (CategoryPropertiesFactory.jnew_1 jp1)
  (define this (new CategoryPropertiesFactory% [jclass "CategoryPropertiesFactory"]))
  (CategoryPropertiesFactory.jinit_1 this jp1)
  this)



