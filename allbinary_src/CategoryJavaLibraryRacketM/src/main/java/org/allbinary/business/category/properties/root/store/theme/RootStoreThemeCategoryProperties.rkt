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
  "../../../../../../../../org/allbinary/business/category/properties/root/store/RootStoreCategoryProperties.rkt")
(lazy-require ["../../../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontFactory.rkt" (StoreFrontFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/business/category/properties/root/store/RootStoreCategoryProperties.rkt"))

(define RootStoreThemeCategoryProperties%
  (class RootStoreCategoryProperties%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties")
    (define/override (jm_initPath_0)
    (let ([_transformInfoHttpStoreInterface JR.null][_storeFrontInterface JR.null][_stringBuffer JR.null][_abPath JR.null][_httpServletRequest JR.null])
      (let/ec jreturn
        (set! _transformInfoHttpStoreInterface (JR.get-field f_transformInfoInterface this))
        (set! _storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.send _transformInfoHttpStoreInterface jm_getStoreName_0)))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send _storeFrontInterface jm_getName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_THEMEPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
        (set! _abPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (set! _httpServletRequest (JR.send (JR.send _transformInfoHttpStoreInterface jm_getPageContext_0) jm_getRequest_0))
        (JR.set-field! f_webAppAbPath this (AbPath.jnew_2 (JR.concat (JR.str (JR.send _httpServletRequest jm_getContextPath_0)) (JR.send _abPath jm_toString_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.send this jm_setRootFilePath_1 (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.send _abPath jm_toString_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))))))
(define (RootStoreThemeCategoryProperties.jclassValue) RootStoreThemeCategoryProperties%)
(JR.registerType "RootStoreThemeCategoryProperties" RootStoreThemeCategoryProperties%)

(JR.registerClass! RootStoreThemeCategoryProperties% RootStoreCategoryProperties% #f)

(define (RootStoreThemeCategoryProperties.jinit_1 this _transformInfoInterface)
  (RootStoreCategoryProperties.jinit_1 this _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (RootStoreThemeCategoryProperties.jnew_1 _transformInfoInterface)
  (JR.clinitChain RootStoreCategoryProperties%)
  (define this (new RootStoreThemeCategoryProperties% [jclass "RootStoreThemeCategoryProperties"]))
  (RootStoreThemeCategoryProperties.jinit_1 this _transformInfoInterface)
  this)

(define (RootStoreThemeCategoryProperties.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "TransformInfoInterface") (JR.namedInstance? jp2 "AbPath"))
         ((lambda (_transformInfoInterface _abPath)
  (RootStoreCategoryProperties.jinit_2 this _transformInfoInterface _abPath)
    (let ()
      (let/ec jreturn
        (void)))) jp1 jp2)]
        [(and (JR.namedInstance? jp1 "TransformInfoInterface") (JR.namedInstance? jp2 "Node"))
         ((lambda (_transformInfoInterface _node)
  (RootStoreCategoryProperties.jinit_2 this _transformInfoInterface _node)
    (let ()
      (let/ec jreturn
        (void)))) jp1 jp2)]
        [else
         ((lambda (_transformInfoInterface _categoryPropertiesHashMap)
  (RootStoreCategoryProperties.jinit_2 this _transformInfoInterface _categoryPropertiesHashMap)
    (let ()
      (let/ec jreturn
        (void)))) jp1 jp2)]))

(define (RootStoreThemeCategoryProperties.jnew_2 jp1 jp2)
  (JR.clinitChain RootStoreCategoryProperties%)
  (define this (new RootStoreThemeCategoryProperties% [jclass "RootStoreThemeCategoryProperties"]))
  (RootStoreThemeCategoryProperties.jinit_2 this jp1 jp2)
  this)



