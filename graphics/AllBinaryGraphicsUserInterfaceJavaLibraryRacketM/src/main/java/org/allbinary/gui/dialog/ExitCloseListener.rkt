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
  "../../../../java/lang/System.rkt"
  "./CloseJDialogListenerInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CloseJDialogListenerInterface.rkt"))

(define ExitCloseListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gui.dialog.ExitCloseListener")
    (define/public (jm_onClose_0)
    (let ()
      (let/ec jreturn
        (System.jm_exit_1 (JR.i32 (- 1))))))))
(define (ExitCloseListener.jclassValue) ExitCloseListener%)
(JR.registerType "ExitCloseListener" ExitCloseListener%)

(define (ExitCloseListener.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ExitCloseListener.jnew_0)
  (define this (new ExitCloseListener% [jclass "ExitCloseListener"]))
  (ExitCloseListener.jinit_0 this)
  this)



