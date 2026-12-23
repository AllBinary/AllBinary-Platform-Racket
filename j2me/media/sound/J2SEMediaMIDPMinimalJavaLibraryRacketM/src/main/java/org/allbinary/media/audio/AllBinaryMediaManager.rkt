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
  "../../../../java/io/BufferedInputStream.rkt"
  "../../../../java/io/ByteArrayInputStream.rkt"
  "../../../../java/io/IOException.rkt"
  "../../../../java/io/InputStream.rkt")
(lazy-require ["../../../../javax/microedition/media/Manager.rkt" (Manager.jstatic_TONE_DEVICE_LOCATOR)])
(lazy-require ["../../../../javax/microedition/media/MediaException.rkt" (MediaException.jnew_1)])
(lazy-require ["../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/audio/AudioContentTypeDataFactory.rkt" (AudioContentTypeDataFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./Sounds.rkt" (Sounds.jnew_1)])
(lazy-require ["./NoPlayer.rkt" (NoPlayer.jstatic_NO_PLAYER)])
(lazy-require ["./PCClipWavPlayer.rkt" (PCClipWavPlayer.jnew_1)])
(provide (all-defined-out))

;J2SEMediaMIDPMinimalJavaLibrary
(define AllBinaryMediaManager%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AllBinaryMediaManager")))
(define (AllBinaryMediaManager.jclassValue) AllBinaryMediaManager%)
(JR.registerType "AllBinaryMediaManager" AllBinaryMediaManager%)

(define AllBinaryMediaManager.jcell_THIS 'jnone)
(define (AllBinaryMediaManager.jstatic_THIS)
  (when (eq? AllBinaryMediaManager.jcell_THIS 'jnone) (set! AllBinaryMediaManager.jcell_THIS "AllBinaryMediaManagerPC"))
  AllBinaryMediaManager.jcell_THIS)
(define (AllBinaryMediaManager.jsetstatic_THIS value) (set! AllBinaryMediaManager.jcell_THIS value))

(define AllBinaryMediaManager.jcell_CREATE_PLAYER 'jnone)
(define (AllBinaryMediaManager.jstatic_CREATE_PLAYER)
  (when (eq? AllBinaryMediaManager.jcell_CREATE_PLAYER 'jnone) (set! AllBinaryMediaManager.jcell_CREATE_PLAYER "createPlayer"))
  AllBinaryMediaManager.jcell_CREATE_PLAYER)
(define (AllBinaryMediaManager.jsetstatic_CREATE_PLAYER value) (set! AllBinaryMediaManager.jcell_CREATE_PLAYER value))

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
        (JR.send (ProgressCanvasFactory.jm_getInstance_0) jm_addNormalPortion_2 50 "Media Manager")
        (JR.send (Sounds.jnew_1 _soundsFactoryInterface) jm_init_0))))

(define (AllBinaryMediaManager.jm_shutdown_1 _soundsFactoryInterface)
    (let ()
      (let/ec jreturn
        (JR.send (Sounds.jnew_1 _soundsFactoryInterface) jm_stopAll_0)
        (JR.send (Sounds.jnew_1 _soundsFactoryInterface) jm_closeAll_0)
        (JR.send (TsUtil.jm_getInstance_0) jm_gc_0))))

(define (AllBinaryMediaManager.jm_createPlayer_1 _resource)
    (let ([_inputStream JR.null][_bufferedInputStream JR.null][_logUtil JR.null][_commonString JR.null])
      (let/ec jreturn
        (if (and (and (not (JR.null? _resource)) (not (JR.null? (Manager.jstatic_TONE_DEVICE_LOCATOR)))) (JR.startsWith _resource (Manager.jstatic_TONE_DEVICE_LOCATOR)))
            (begin
            (jreturn (AllBinaryMediaManager.jm_createPlayerFromInputStream_2 (ByteArrayInputStream.jnew_1 (JR.get-field f_NULL_BYTE_ARRAY (NullUtil.jm_getInstance_0))) (JR.send (JR.get-field f_MIME_AUDIO_TONE (AudioContentTypeDataFactory.jm_getInstance_0)) jm_getName_0))))
            (if (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_SOUND (GameFeatureFactory.jm_getInstance_0)))
            (begin
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (set! _commonString (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonString) (AllBinaryMediaManager.jstatic_THIS) (AllBinaryMediaManager.jstatic_CREATE_PLAYER) _e)
                (jreturn (NoPlayer.jstatic_NO_PLAYER))))])
                (set! _inputStream (JR.classCall (ResourceUtil.jm_getInstance_0) 'jm_getResourceAsStream_1 _resource))
                (set! _bufferedInputStream (BufferedInputStream.jnew_1 _inputStream))
                (jreturn (PCClipWavPlayer.jnew_1 _bufferedInputStream))))
            (begin
            (jreturn (NoPlayer.jstatic_NO_PLAYER))))))))

(define (AllBinaryMediaManager.jm_createPlayerFromInputStream_2 _stream _type)
    (let ()
      (let/ec jreturn
        (raise (MediaException.jnew_1 "No Impl")))))

(define (AllBinaryMediaManager.jm_playTone_3 _frequency _time _volume)
    (let ()
      (let/ec jreturn
        (raise (MediaException.jnew_1 "No Impl")))))

(define (AllBinaryMediaManager.jm_isInitialized_0)
    (let ()
      (let/ec jreturn
        (jreturn #t))))



