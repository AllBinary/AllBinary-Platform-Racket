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
;; package org.allbinary.graphics.displayable.command

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MyCommandInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.displayable.command.MyCommandInterface")
    (define/public (jm_addCommand_1 _command)
      (raise (JR.newException "AbstractMethodError" "addCommand")))
    (define/public (jm_removeAllCommands_0)
      (raise (JR.newException "AbstractMethodError" "removeAllCommands")))))
(define (MyCommandInterface.jclassValue) MyCommandInterface%)
(JR.registerType "MyCommandInterface" MyCommandInterface%)

(define (MyCommandInterface.jinit_0 this)
  (void))
(define (MyCommandInterface.jnew_0)
  (define this (new MyCommandInterface% [jclass "MyCommandInterface"]))
  (MyCommandInterface.jinit_0 this)
  this)



