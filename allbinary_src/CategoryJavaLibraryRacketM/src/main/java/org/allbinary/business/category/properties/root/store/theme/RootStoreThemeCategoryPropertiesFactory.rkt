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
;; package org.allbinary.business.category.properties.root.store.theme

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./RootStoreThemeCategoryProperties.rkt" (RootStoreThemeCategoryProperties.jnew_1 RootStoreThemeCategoryProperties.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface.rkt"))

(define RootStoreThemeCategoryPropertiesFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory")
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
(define (RootStoreThemeCategoryPropertiesFactory.jclassValue) RootStoreThemeCategoryPropertiesFactory%)
(JR.registerType "RootStoreThemeCategoryPropertiesFactory" RootStoreThemeCategoryPropertiesFactory%)

(define (RootStoreThemeCategoryPropertiesFactory.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this (RootStoreThemeCategoryProperties.jnew_1 _transformInfoInterface)))))
(define (RootStoreThemeCategoryPropertiesFactory.jnew_1 _transformInfoInterface)
  (define this (new RootStoreThemeCategoryPropertiesFactory% [jclass "RootStoreThemeCategoryPropertiesFactory"]))
  (RootStoreThemeCategoryPropertiesFactory.jinit_1 this _transformInfoInterface)
  this)

(define (RootStoreThemeCategoryPropertiesFactory.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "TransformInfoInterface") (JR.namedInstance? jp2 "AbPath"))
         ((lambda (_transformInfoInterface _abPath)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this (RootStoreThemeCategoryProperties.jnew_2 _transformInfoInterface _abPath))))) jp1 jp2)]
        [(and (JR.namedInstance? jp1 "TransformInfoInterface") (JR.namedInstance? jp2 "Node"))
         ((lambda (_transformInfoInterface _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this (RootStoreThemeCategoryProperties.jnew_2 _transformInfoInterface _node))))) jp1 jp2)]
        [else
         ((lambda (_transformInfoInterface _categoryPropertiesHashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryPropertiesInterface this (RootStoreThemeCategoryProperties.jnew_2 _transformInfoInterface _categoryPropertiesHashMap))))) jp1 jp2)]))

(define (RootStoreThemeCategoryPropertiesFactory.jnew_2 jp1 jp2)
  (define this (new RootStoreThemeCategoryPropertiesFactory% [jclass "RootStoreThemeCategoryPropertiesFactory"]))
  (RootStoreThemeCategoryPropertiesFactory.jinit_2 this jp1 jp2)
  this)



