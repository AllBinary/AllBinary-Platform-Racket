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
;; package org.allbinary.graphics.j2me.workarea.canvas.event

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MyCanvasEventListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener")
    (define/public (jm_delete_1 _evt)
      (raise (JR.newException "AbstractMethodError" "delete")))
    (define/public (jm_duplicate_1 _evt)
      (raise (JR.newException "AbstractMethodError" "duplicate")))
    (define/public (jm_select_1 _evt)
      (raise (JR.newException "AbstractMethodError" "select")))
    (define/public (jm_rotate_1 _evt)
      (raise (JR.newException "AbstractMethodError" "rotate")))
    (define/public (jm_explode_1 _evt)
      (raise (JR.newException "AbstractMethodError" "explode")))
    (define/public (jm_autoExplode_1 _evt)
      (raise (JR.newException "AbstractMethodError" "autoExplode")))
    (define/public (jm_center_1 _evt)
      (raise (JR.newException "AbstractMethodError" "center")))))
(define (MyCanvasEventListener.jclassValue) MyCanvasEventListener%)
(JR.registerType "MyCanvasEventListener" MyCanvasEventListener%)

(define (MyCanvasEventListener.jinit_0 this)
  (void))
(define (MyCanvasEventListener.jnew_0)
  (define this (new MyCanvasEventListener% [jclass "MyCanvasEventListener"]))
  (MyCanvasEventListener.jinit_0 this)
  this)



