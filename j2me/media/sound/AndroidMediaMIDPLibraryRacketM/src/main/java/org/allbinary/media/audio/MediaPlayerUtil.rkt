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
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define MediaPlayerUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.MediaPlayerUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_waitForMediaPlayer_1 _mediaPlayer)
    (let ([_MESSAGE JR.null][_METHOD_NAME JR.null][_index JR.null])
      (let/ec jreturn
        (set! _MESSAGE "Not Stopped Waiting")
        (set! _METHOD_NAME "wait")
        (set! _index 0)
        (let/ec jbreak (let jloop () (when (and (JR.send _mediaPlayer jm_isPlaying_0) (< _index 50))
                (let/ec jcontinue
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _MESSAGE this _METHOD_NAME)
            (Thread.jm_sleep_1 100)
            (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (MediaPlayerUtil.jclassValue) MediaPlayerUtil%)
(JR.registerType "MediaPlayerUtil" MediaPlayerUtil%)

(define MediaPlayerUtil.jcell_instance 'jnone)
(define (MediaPlayerUtil.jstatic_instance)
  (when (eq? MediaPlayerUtil.jcell_instance 'jnone) (set! MediaPlayerUtil.jcell_instance (MediaPlayerUtil.jnew_0)))
  MediaPlayerUtil.jcell_instance)
(define (MediaPlayerUtil.jsetstatic_instance value) (set! MediaPlayerUtil.jcell_instance value))

(define (MediaPlayerUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (MediaPlayerUtil.jnew_0)
  (define this (new MediaPlayerUtil% [jclass "MediaPlayerUtil"]))
  (MediaPlayerUtil.jinit_0 this)
  this)

(define (MediaPlayerUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (MediaPlayerUtil.jstatic_instance)))))



