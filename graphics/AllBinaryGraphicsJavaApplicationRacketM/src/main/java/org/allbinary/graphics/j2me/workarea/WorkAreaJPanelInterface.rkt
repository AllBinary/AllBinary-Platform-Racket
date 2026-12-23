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
;; package org.allbinary.graphics.j2me.workarea

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/event/KeyListener.rkt")
(provide (all-defined-out))

(define WorkAreaJPanelInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_deselect_0)
      (raise (JR.newException "AbstractMethodError" "deselect")))
    (define/public (jm_select_0)
      (raise (JR.newException "AbstractMethodError" "select")))
    (define/public (jm_changeZoom_1 _factor)
      (raise (JR.newException "AbstractMethodError" "changeZoom")))
    (define/public (jm_explodeAll_0)
      (raise (JR.newException "AbstractMethodError" "explodeAll")))
    (define/public (jm_autoRotate_2 _increments _totalAngle)
      (raise (JR.newException "AbstractMethodError" "autoRotate")))
    (define/public (jm_autoExplode_2 _numberOfFrames _explodeType)
      (raise (JR.newException "AbstractMethodError" "autoExplode")))
    (define/public (jm_autoMirror_0)
      (raise (JR.newException "AbstractMethodError" "autoMirror")))
    (define/public (jm_play_0)
      (raise (JR.newException "AbstractMethodError" "play")))
    (define/public (jm_stop_0)
      (raise (JR.newException "AbstractMethodError" "stop")))
    (define/public (jm_isPlaying_0)
      (raise (JR.newException "AbstractMethodError" "isPlaying")))
    (define/public (jm_toDocument_0)
      (raise (JR.newException "AbstractMethodError" "toDocument")))))
(define (WorkAreaJPanelInterface.jclassValue) WorkAreaJPanelInterface%)
(JR.registerType "WorkAreaJPanelInterface" WorkAreaJPanelInterface%)

(define (WorkAreaJPanelInterface.jinit_0 this)
  (void))
(define (WorkAreaJPanelInterface.jnew_0)
  (define this (new WorkAreaJPanelInterface% [jclass "WorkAreaJPanelInterface"]))
  (WorkAreaJPanelInterface.jinit_0 this)
  this)



