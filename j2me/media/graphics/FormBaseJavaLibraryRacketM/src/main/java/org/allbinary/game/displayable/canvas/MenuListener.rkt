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
;; package org.allbinary.game.displayable.canvas

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/input/GameKeyEventSourceInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/input/GameKeyEventSourceInterface.rkt"))

(define MenuListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.displayable.canvas.MenuListener")
    (define/public (jm_open_0)
      (raise (JR.newException "AbstractMethodError" "open")))
    (define/public (jm_close_0)
      (raise (JR.newException "AbstractMethodError" "close")))))
(define (MenuListener.jclassValue) MenuListener%)
(JR.registerType "MenuListener" MenuListener%)

(define (MenuListener.jinit_0 this)
  (void))
(define (MenuListener.jnew_0)
  (define this (new MenuListener% [jclass "MenuListener"]))
  (MenuListener.jinit_0 this)
  this)



