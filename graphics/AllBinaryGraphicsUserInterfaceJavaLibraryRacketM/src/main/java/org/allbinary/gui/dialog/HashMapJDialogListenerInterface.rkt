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
;; package org.allbinary.gui.dialog

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt")
(provide (all-defined-out))

(define HashMapJDialogListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gui.dialog.HashMapJDialogListenerInterface")
    (define/public (jm_onHashMap_1 _hashMap)
      (raise (JR.newException "AbstractMethodError" "onHashMap")))))
(define (HashMapJDialogListenerInterface.jclassValue) HashMapJDialogListenerInterface%)
(JR.registerType "HashMapJDialogListenerInterface" HashMapJDialogListenerInterface%)

(define (HashMapJDialogListenerInterface.jinit_0 this)
  (void))
(define (HashMapJDialogListenerInterface.jnew_0)
  (define this (new HashMapJDialogListenerInterface% [jclass "HashMapJDialogListenerInterface"]))
  (HashMapJDialogListenerInterface.jinit_0 this)
  this)



