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
;; package org.allbinary.thirdparty.store

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ThirdPartyStore%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.thirdparty.store.ThirdPartyStore")
    (field [f_authorized #f])
    (field [f_name JR.null])
    (define/public (jm_authorize_1 _clientInformationInterface)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isAuthorized_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_authorized this)))))
    (define/public (jm_setAuthorized_1 _authorized)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_authorized this _authorized))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (ThirdPartyStore.jclassValue) ThirdPartyStore%)
(JR.registerType "ThirdPartyStore" ThirdPartyStore%)

(define (ThirdPartyStore.jinit_1 this _name)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
(define (ThirdPartyStore.jnew_1 _name)
  (define this (new ThirdPartyStore% [jclass "ThirdPartyStore"]))
  (ThirdPartyStore.jinit_1 this _name)
  this)



