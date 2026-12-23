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
;; package org.allbinary.business.user.commerce.inventory.item

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/http/request/RequestParams.rkt" (RequestParams.jnew_1)])
(lazy-require ["./Item.rkt" (Item.jnew_1)])
(provide (all-defined-out))

(define ItemFactoryUnused%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.ItemFactoryUnused")))
(define (ItemFactoryUnused.jclassValue) ItemFactoryUnused%)
(JR.registerType "ItemFactoryUnused" ItemFactoryUnused%)

(define (ItemFactoryUnused.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ItemFactoryUnused.jnew_0)
  (define this (new ItemFactoryUnused% [jclass "ItemFactoryUnused"]))
  (ItemFactoryUnused.jinit_0 this)
  this)

(define (ItemFactoryUnused.jm_getInstance_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "HashMap"))
         ((lambda (_hashMap)
    (let ()
      (let/ec jreturn
        (jreturn (Item.jnew_1 _hashMap))))) jp1)]
        [else
         ((lambda (_request)
    (let ()
      (let/ec jreturn
        (jreturn (Item.jnew_1 (JR.send (RequestParams.jnew_1 _request) jm_toHashMap_0)))))) jp1)]))



