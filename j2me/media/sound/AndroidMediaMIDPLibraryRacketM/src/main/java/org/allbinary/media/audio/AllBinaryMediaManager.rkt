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
  "../../../../java/io/IOException.rkt"
  "../../../../java/io/InputStream.rkt")
(lazy-require ["../../../../javax/microedition/media/MediaException.rkt" (MediaException.jnew_1)])
(lazy-require ["../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./Sounds.rkt" (Sounds.jnew_1)])
(lazy-require ["./AndroidMediaPlayerWrapper.rkt" (AndroidMediaPlayerWrapper.jnew_1 AndroidMediaPlayerWrapper.jclassValue)])
(lazy-require ["./MediaPlayerUtil.rkt" (MediaPlayerUtil.jm_getInstance_0)])
(lazy-require ["./NoPlayer.rkt" (NoPlayer.jstatic_NO_PLAYER)])
(provide (all-defined-out))

;AndroidMediaMIDPLibrary
(define AllBinaryMediaManager%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AllBinaryMediaManager")))
(define (AllBinaryMediaManager.jclassValue) AllBinaryMediaManager%)
(JR.registerType "AllBinaryMediaManager" AllBinaryMediaManager%)

(define AllBinaryMediaManager.jcell_THIS 'jnone)
(define (AllBinaryMediaManager.jstatic_THIS)
  (when (eq? AllBinaryMediaManager.jcell_THIS 'jnone) (set! AllBinaryMediaManager.jcell_THIS "AllBinaryMediaManagerAndroid"))
  AllBinaryMediaManager.jcell_THIS)
(define (AllBinaryMediaManager.jsetstatic_THIS value) (set! AllBinaryMediaManager.jcell_THIS value))

(define AllBinaryMediaManager.jcell_mostUsedTotal 'jnone)
(define (AllBinaryMediaManager.jstatic_mostUsedTotal)
  (when (eq? AllBinaryMediaManager.jcell_mostUsedTotal 'jnone) (set! AllBinaryMediaManager.jcell_mostUsedTotal 0))
  AllBinaryMediaManager.jcell_mostUsedTotal)
(define (AllBinaryMediaManager.jsetstatic_mostUsedTotal value) (set! AllBinaryMediaManager.jcell_mostUsedTotal value))

(define (AllBinaryMediaManager.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AllBinaryMediaManager.jnew_0)
  (define this (new AllBinaryMediaManager% [jclass "AllBinaryMediaManager"]))
  (AllBinaryMediaManager.jinit_0 this)
  this)

(define (AllBinaryMediaManager.jm_isMuted_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))

(define (AllBinaryMediaManager.jm_setMuted_1 _aMuted)
    (let ()
      (let/ec jreturn (void))))

(define (AllBinaryMediaManager.jm_update_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))

(define (AllBinaryMediaManager.jm_init_1 _soundsFactoryInterface)
    (let ([_logUtil JR.null][_commonString JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonString (CommonStrings.jm_getInstance_0))
        (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonString) (AllBinaryMediaManager.jstatic_THIS) (JR.get-field f_INIT _commonString))
        (AllBinaryMediaManager.jm_shutdown_1 _soundsFactoryInterface)
        (JR.send (ProgressCanvasFactory.jm_getInstance_0) jm_addNormalPortion_2 50 "Media Manager")
        (JR.send (TsUtil.jm_getInstance_0) jm_gc_0)
        (JR.send (Sounds.jnew_1 _soundsFactoryInterface) jm_init_0)
        (JR.send _logUtil jm_putF_3 (JR.get-field f_END _commonString) (AllBinaryMediaManager.jstatic_THIS) (JR.get-field f_INIT _commonString)))))

(define (AllBinaryMediaManager.jm_shutdown_1 _soundsFactoryInterface)
    (let ([_logUtil JR.null][_commonString JR.null][_soundInterfaceArray JR.null][_player JR.null][_player2 JR.null][_androidMediaPlayerWrapper JR.null][_i JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonString (CommonStrings.jm_getInstance_0))
        (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonString) (AllBinaryMediaManager.jstatic_THIS) "shutdown")
        (when (JR.send _soundsFactoryInterface jm_isInitialized_0)
            (begin
            (JR.send (Sounds.jnew_1 _soundsFactoryInterface) jm_stopAll_0)
            (set! _soundInterfaceArray (JR.send _soundsFactoryInterface jm_getSoundInterfaceArray_0))
            (set! _player JR.null)
            (set! _player2 JR.null)
            (set! _androidMediaPlayerWrapper JR.null)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length _soundInterfaceArray))
                    (let/ec jcontinue
                (when (not (JR.null? (vector-ref _soundInterfaceArray _i)))
                    (begin
                    (set! _player (JR.send (vector-ref _soundInterfaceArray _i) jm_getPlayerP_0))
                    (when (not (JR.null? _player))
                        (begin
                        (set! _player2 (JR.send _player jm_getPlayerP_0))
                        (if (is-a? _player2 (AndroidMediaPlayerWrapper.jclassValue))
                            (begin
                            (set! _androidMediaPlayerWrapper _player2)
                            (JR.send (MediaPlayerUtil.jm_getInstance_0) jm_waitForMediaPlayer_1 (JR.send _androidMediaPlayerWrapper jm_getMediaPlayer_0)))
                            (begin
                            (raise (JR.newException "Exception" (JR.concat "Unknown Property Player: " (JR.javaClass _player)))))))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.send (Sounds.jnew_1 _soundsFactoryInterface) jm_closeAll_0)
            (JR.send (TsUtil.jm_getInstance_0) jm_gc_0)
            (JR.send _soundsFactoryInterface jm_setInitialized_1 #f)
            (set! AllBinaryMediaManager.jcell_mostUsedTotal 0)))
        (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonString) (AllBinaryMediaManager.jstatic_THIS) "shutdown"))))

(define (AllBinaryMediaManager.jm_createPlayer_1 _resource)
    (let ([_logUtil JR.null])
      (let/ec jreturn
        (set! AllBinaryMediaManager.jcell_mostUsedTotal (JR.i32 (+ (AllBinaryMediaManager.jstatic_mostUsedTotal) 1)))
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (if (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_SOUND (GameFeatureFactory.jm_getInstance_0)))
            (begin
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (JR.send _logUtil jm_put_4 (JR.concat (JR.concat "Could not create AndroidMediaPlayerWrapper using NoPlayer at " (JR.get-field f_TOTAL_LABEL (CommonLabels.jm_getInstance_0))) (JR.str (AllBinaryMediaManager.jstatic_mostUsedTotal))) (AllBinaryMediaManager.jstatic_THIS) "createPlayer" _e)
                (jreturn (NoPlayer.jstatic_NO_PLAYER))))])
                (jreturn (AndroidMediaPlayerWrapper.jnew_1 _resource))))
            (begin
            (jreturn (NoPlayer.jstatic_NO_PLAYER)))))))

(define (AllBinaryMediaManager.jm_createPlayerFromInputStream_2 _stream _type)
    (let ()
      (let/ec jreturn
        (raise (MediaException.jnew_1 "No Input Stream Player")))))

(define (AllBinaryMediaManager.jm_playTone_3 _frequency _time _volume)
    (let ()
      (let/ec jreturn
        (raise (MediaException.jnew_1 "No Tone Player")))))

(define (AllBinaryMediaManager.jm_isInitialized_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))



