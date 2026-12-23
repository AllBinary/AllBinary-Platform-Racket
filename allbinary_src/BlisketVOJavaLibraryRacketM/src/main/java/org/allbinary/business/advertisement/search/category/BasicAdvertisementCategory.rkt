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
;; package org.allbinary.business.advertisement.search.category

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./AdvertisementCategoryInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementCategoryInterface.rkt"))

(define BasicAdvertisementCategory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.search.category.BasicAdvertisementCategory")
    (field [f_categoryId JR.null])
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_categoryId this)))))))
(define (BasicAdvertisementCategory.jclassValue) BasicAdvertisementCategory%)
(JR.registerType "BasicAdvertisementCategory" BasicAdvertisementCategory%)

(define (BasicAdvertisementCategory.jinit_1 this _categoryId)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_categoryId this _categoryId))))
(define (BasicAdvertisementCategory.jnew_1 _categoryId)
  (define this (new BasicAdvertisementCategory% [jclass "BasicAdvertisementCategory"]))
  (BasicAdvertisementCategory.jinit_1 this _categoryId)
  this)



