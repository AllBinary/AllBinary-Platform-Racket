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

(define InventoryViewSearchInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.admin.inventory.listings.InventoryViewSearchInterface")
    (define/public (jm_searchSingleStaticPage_0)
      (raise (JR.newException "AbstractMethodError" "searchSingleStaticPage")))
    (define/public (jm_searchSingleDynamicPage_0)
      (raise (JR.newException "AbstractMethodError" "searchSingleDynamicPage")))
    (define/public (jm_search_0)
      (raise (JR.newException "AbstractMethodError" "search")))
    (define/public (jm_getProduct_1 _product)
      (raise (JR.newException "AbstractMethodError" "getProduct")))))
(define (InventoryViewSearchInterface.jclassValue) InventoryViewSearchInterface%)
(JR.registerType "InventoryViewSearchInterface" InventoryViewSearchInterface%)

(define (InventoryViewSearchInterface.jinit_0 this)
  (void))
(define (InventoryViewSearchInterface.jnew_0)
  (define this (new InventoryViewSearchInterface% [jclass "InventoryViewSearchInterface"]))
  (InventoryViewSearchInterface.jinit_0 this)
  this)



