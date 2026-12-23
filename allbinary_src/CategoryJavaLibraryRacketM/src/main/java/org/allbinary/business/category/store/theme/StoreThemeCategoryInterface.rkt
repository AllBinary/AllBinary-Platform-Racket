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
;; package org.allbinary.business.category.store.theme

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/business/category/CategoryInterface.rkt"
  "../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"
  "../../../../../../org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/business/category/CategoryInterface.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/logic/control/validate/ValidationInterface.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface.rkt"))

(define StoreThemeCategoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.store.theme.StoreThemeCategoryInterface")
    (define/public (jm_addTheme_1 _themeValidation)
      (raise (JR.newException "AbstractMethodError" "addTheme")))
    (define/public (jm_getThemes_0)
      (raise (JR.newException "AbstractMethodError" "getThemes")))))
(define (StoreThemeCategoryInterface.jclassValue) StoreThemeCategoryInterface%)
(JR.registerType "StoreThemeCategoryInterface" StoreThemeCategoryInterface%)

(define (StoreThemeCategoryInterface.jinit_0 this)
  (void))
(define (StoreThemeCategoryInterface.jnew_0)
  (define this (new StoreThemeCategoryInterface% [jclass "StoreThemeCategoryInterface"]))
  (StoreThemeCategoryInterface.jinit_0 this)
  this)



