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
;; package org.allbinary.business.category.properties.root

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/lang/Boolean.rkt"
  "./RootCategoryPropertiesInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jm_createAbPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RootCategoryPropertiesInterface.rkt"))

(define RootCategoryPropertiesAbstract%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.root.RootCategoryPropertiesAbstract")
    (field [f_category JR.null])
    (field [f_fileName JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getValue_0)))))
    (define/public (jm_getValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_category this)))))
    (define/public (jm_setValue_1 _value)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "No Value Allowed")))))
    (define/public (jm_setRootFilePath_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "No Value Allowed"))))) jp1)]
        [else
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException"))))) jp1)]))
    (define/public (jm_getRootFilePath_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "No Value Allowed")))))
    (define/public (jm_isRealRoot_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "No A Real Root")))))
    (define/public (jm_isRoot_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "Root but not implemented")))))
    (define/public (jm_getWebAppPath_1 _categoryHierarchyInterface)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "Not Root")))))
    (define/public (jm_getPath_1 _categoryHierarchyInterface)
    (let ()
      (let/ec jreturn
        (jreturn (AbPath.jm_createAbPath_0)))))
    (define/public (jm_getFileName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_fileName this)))))
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))
    (define/public (jm_toHashMap_0)
    (let ([_categoryHashMap JR.null])
      (let/ec jreturn
        (set! _categoryHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _categoryHashMap jm_put_2 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)) (JR.get-field f_category this))
        (jreturn _categoryHashMap))))
    (define/public (jm_toVector_0)
    (let ([_categoryVector JR.null])
      (let/ec jreturn
        (set! _categoryVector (BasicArrayListD.jnew_0))
        (JR.send _categoryVector jm_add_1 (JR.get-field f_category this))
        (jreturn _categoryVector))))
    (define/public (jm_toValidationInfoDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_toValidationInfoNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_validationInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))))
(define (RootCategoryPropertiesAbstract.jclassValue) RootCategoryPropertiesAbstract%)
(JR.registerType "RootCategoryPropertiesAbstract" RootCategoryPropertiesAbstract%)

(define (RootCategoryPropertiesAbstract.jinit_0 this)
    (set-field! f_category this (JR.get-field f_ROOTCATEGORY (CategoryData.jm_getInstance_0)))
    (set-field! f_fileName this (JR.concat (JR.concat (JR.get-field f_category this) (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0))) (JR.get-field f_UNCRYPTED_EXTENSION (CategoryData.jm_getInstance_0))))
    (let ()
      (let/ec jreturn (void))))
(define (RootCategoryPropertiesAbstract.jnew_0)
  (define this (new RootCategoryPropertiesAbstract% [jclass "RootCategoryPropertiesAbstract"]))
  (RootCategoryPropertiesAbstract.jinit_0 this)
  this)



