#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.android

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../android/graphics/Canvas.rkt" (Canvas.jnew_0)])
(lazy-require ["../../../android/media/MediaPlayer.rkt" (MediaPlayer.jnew_0)])
(provide (all-defined-out))

(define NullAndroidCanvas%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.android.NullAndroidCanvas")))
(define (NullAndroidCanvas.jclassValue) NullAndroidCanvas%)
(JR.registerType "NullAndroidCanvas" NullAndroidCanvas%)

(define NullAndroidCanvas.jcell_NULL_CANVAS 'jnone)
(define (NullAndroidCanvas.jstatic_NULL_CANVAS)
  (when (eq? NullAndroidCanvas.jcell_NULL_CANVAS 'jnone) (set! NullAndroidCanvas.jcell_NULL_CANVAS (Canvas.jnew_0)))
  NullAndroidCanvas.jcell_NULL_CANVAS)
(define (NullAndroidCanvas.jsetstatic_NULL_CANVAS value) (set! NullAndroidCanvas.jcell_NULL_CANVAS value))

(define NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER 'jnone)
(define (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER)
  (when (eq? NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER 'jnone) (set! NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER (MediaPlayer.jnew_0)))
  NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER)
(define (NullAndroidCanvas.jsetstatic_NULL_MEDIA_PLAYER value) (set! NullAndroidCanvas.jcell_NULL_MEDIA_PLAYER value))

(define (NullAndroidCanvas.jinit_0 this)
  (void))
(define (NullAndroidCanvas.jnew_0)
  (define this (new NullAndroidCanvas% [jclass "NullAndroidCanvas"]))
  (NullAndroidCanvas.jinit_0 this)
  this)



