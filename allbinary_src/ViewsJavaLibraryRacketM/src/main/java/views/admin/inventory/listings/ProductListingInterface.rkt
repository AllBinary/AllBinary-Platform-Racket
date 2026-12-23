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
;; package views.admin.inventory.listings

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ProductListingInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.listings.ProductListingInterface")
    (define/public (jm_generateAll_0)
      (raise (JR.newException "AbstractMethodError" "generateAll")))
    (define/public (jm_generateAll_1 _storeName)
      (raise (JR.newException "AbstractMethodError" "generateAll")))))
(define (ProductListingInterface.jclassValue) ProductListingInterface%)
(JR.registerType "ProductListingInterface" ProductListingInterface%)

(define (ProductListingInterface.jinit_0 this)
  (void))
(define (ProductListingInterface.jnew_0)
  (define this (new ProductListingInterface% [jclass "ProductListingInterface"]))
  (ProductListingInterface.jinit_0 this)
  this)



