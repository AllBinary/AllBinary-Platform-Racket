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
  "../../../../java/io/File.rkt")
(provide (all-defined-out))

(define FileJDialogListenerInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gui.dialog.FileJDialogListenerInterface")
    (define/public (jm_onFiles_1 _files)
      (raise (JR.newException "AbstractMethodError" "onFiles")))))
(define (FileJDialogListenerInterface.jclassValue) FileJDialogListenerInterface%)
(JR.registerType "FileJDialogListenerInterface" FileJDialogListenerInterface%)

(define (FileJDialogListenerInterface.jinit_0 this)
  (void))
(define (FileJDialogListenerInterface.jnew_0)
  (define this (new FileJDialogListenerInterface% [jclass "FileJDialogListenerInterface"]))
  (FileJDialogListenerInterface.jinit_0 this)
  this)



