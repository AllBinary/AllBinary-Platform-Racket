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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CloseJDialogListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gui.dialog.CloseJDialogListenerInterface")
    (define/public (jm_onClose_0)
      (raise (JR.newException "AbstractMethodError" "onClose")))))
(define (CloseJDialogListenerInterface.jclassValue) CloseJDialogListenerInterface%)
(JR.registerType "CloseJDialogListenerInterface" CloseJDialogListenerInterface%)

(define (CloseJDialogListenerInterface.jinit_0 this)
  (void))
(define (CloseJDialogListenerInterface.jnew_0)
  (define this (new CloseJDialogListenerInterface% [jclass "CloseJDialogListenerInterface"]))
  (CloseJDialogListenerInterface.jinit_0 this)
  this)



