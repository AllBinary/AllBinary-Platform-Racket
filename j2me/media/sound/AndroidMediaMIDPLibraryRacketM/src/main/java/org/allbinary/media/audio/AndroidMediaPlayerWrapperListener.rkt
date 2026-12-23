#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./MediaPlayer_OnBufferingUpdateListener.rkt"
  "./MediaPlayer_OnPreparedListener.rkt"
  "./MediaPlayer_OnErrorListener.rkt"
  "./MediaPlayer_OnCompletionListener.rkt")
(lazy-require ["../../../../javax/microedition/media/PlayerListener.rkt" (PlayerListener.jstatic_DEVICE_UNAVAILABLE PlayerListener.jstatic_DEVICE_AVAILABLE PlayerListener.jstatic_ERROR PlayerListener.jstatic_END_OF_MEDIA)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./AndroidMediaPlayerWrapper.rkt" (AndroidMediaPlayerWrapper.jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER)])
(provide (all-defined-out))

(define AndroidMediaPlayerWrapperListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_androidMediaPlayerWrapper JR.null])
    (field [f_mOnBufferingUpdateListener JR.null])
    (field [f_mOnPreparedListener JR.null])
    (field [f_mOnErrorListener JR.null])
    (field [f_mOnCompletionListener JR.null])))
(define (AndroidMediaPlayerWrapperListener.jclassValue) AndroidMediaPlayerWrapperListener%)
(JR.registerType "AndroidMediaPlayerWrapperListener" AndroidMediaPlayerWrapperListener%)

(define (AndroidMediaPlayerWrapperListener.jinit_1 this _androidMediaPlayerWrapper)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_androidMediaPlayerWrapper this (AndroidMediaPlayerWrapper.jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER))
    (set-field! f_mOnBufferingUpdateListener this (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jnew_2 this this))
    (set-field! f_mOnPreparedListener this (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jnew_2 this this))
    (set-field! f_mOnErrorListener this (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jnew_2 this this))
    (set-field! f_mOnCompletionListener this (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jnew_2 this this))
    (let ([_mediaPlayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (JR.set-field! f_androidMediaPlayerWrapper this _androidMediaPlayerWrapper)
            (set! _mediaPlayer (JR.send _androidMediaPlayerWrapper jm_getMediaPlayer_0))
            (JR.send _mediaPlayer jm_setOnCompletionListener_1 (JR.get-field f_mOnCompletionListener this))
            (JR.send _mediaPlayer jm_setOnBufferingUpdateListener_1 (JR.get-field f_mOnBufferingUpdateListener this))
            (JR.send _mediaPlayer jm_setOnPreparedListener_1 (JR.get-field f_mOnPreparedListener this))
            (JR.send _mediaPlayer jm_setOnErrorListener_1 (JR.get-field f_mOnErrorListener this))))))
(define (AndroidMediaPlayerWrapperListener.jnew_1 _androidMediaPlayerWrapper)
  (define this (new AndroidMediaPlayerWrapperListener% [jclass "AndroidMediaPlayerWrapperListener"]))
  (AndroidMediaPlayerWrapperListener.jinit_1 this _androidMediaPlayerWrapper)
  this)

(define AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener")
    (field [f_jouter JR.null])
    (define/public (jm_onBufferingUpdate_2 _mediaPlayer _i)
    (let ()
      (let/ec jreturn (void))))))
(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclassValue) AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener%)
(JR.registerType "AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener" AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener%)

(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jinit_1 this _jouter)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jnew_1 _jouter)
  (define this (new AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener% [jclass "AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener"]))
  (AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jinit_1 this _jouter)
  this)


(define AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener")
    (field [f_jouter JR.null])
    (define/public (jm_onPrepared_1 _mp)
    (let ()
      (let/ec jreturn (void))))))
(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclassValue) AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener%)
(JR.registerType "AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener" AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener%)

(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jinit_1 this _jouter)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jnew_1 _jouter)
  (define this (new AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener% [jclass "AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener"]))
  (AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jinit_1 this _jouter)
  this)


(define AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener")
    (field [f_jouter JR.null])
    (define/public (jm_onError_3 _mp _what _extra)
    (let ()
      (let/ec jreturn
            (jreturn #f))))))
(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclassValue) AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener%)
(JR.registerType "AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener" AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener%)

(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jinit_1 this _jouter)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jnew_1 _jouter)
  (define this (new AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener% [jclass "AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener"]))
  (AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jinit_1 this _jouter)
  this)


(define AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener")
    (field [f_jouter JR.null])
    (define/public (jm_onCompletion_1 _mp)
    (let ()
      (let/ec jreturn (void))))))
(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclassValue) AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener%)
(JR.registerType "AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener" AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener%)

(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jinit_1 this _jouter)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jnew_1 _jouter)
  (define this (new AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener% [jclass "AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener"]))
  (AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jinit_1 this _jouter)
  this)


(define AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener%
  (class AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener")
    (field [f_ON_BUFFERING_UPDATE JR.null])
    (field [f_androidMediaPlayerWrapperListener JR.null])
    (define/override (jm_onBufferingUpdate_2 _mediaPlayer _i)
    (let ([_logUtil JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (JR.send _logUtil jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Update buffer: ") jm_appendint_1 _i) jm_append_1 "%") jm_toString_0) this (JR.get-field f_ON_BUFFERING_UPDATE this))
            (JR.send (JR.get-field f_androidMediaPlayerWrapper (JR.get-field f_androidMediaPlayerWrapperListener this)) jm_update_1 (PlayerListener.jstatic_DEVICE_UNAVAILABLE)))))))
(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jclassValue) AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener%)
(JR.registerType "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener" AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener%)

(JR.registerClass! AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener% AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener% #f)

(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jinit_2 this _jouter _androidMediaPlayerWrapperListener)
  (AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jinit_1 this _jouter)
        
        (set-field! f_ON_BUFFERING_UPDATE this "onBufferingUpdate()")
        
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_androidMediaPlayerWrapperListener this _androidMediaPlayerWrapperListener))))
(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jnew_2 _jouter _androidMediaPlayerWrapperListener)
  (JR.clinitChain AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener%)
  (define this (new AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener% [jclass "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener"]))
  (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jinit_2 this _jouter _androidMediaPlayerWrapperListener)
  this)


(define AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener%
  (class AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener")
    (field [f_ON_PREPARE JR.null])
    (field [f_androidMediaPlayerWrapperListener JR.null])
    (define/override (jm_onPrepared_1 _mp)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_ON_PREPARE this))
            (JR.send (JR.get-field f_androidMediaPlayerWrapper (JR.get-field f_androidMediaPlayerWrapperListener this)) jm_update_1 (PlayerListener.jstatic_DEVICE_AVAILABLE)))))))
(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jclassValue) AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener%)
(JR.registerType "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener" AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener%)

(JR.registerClass! AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener% AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener% #f)

(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jinit_2 this _jouter _androidMediaPlayerWrapperListener)
  (AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jinit_1 this _jouter)
        
        (set-field! f_ON_PREPARE this "onPrepare()")
        
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_androidMediaPlayerWrapperListener this _androidMediaPlayerWrapperListener))))
(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jnew_2 _jouter _androidMediaPlayerWrapperListener)
  (JR.clinitChain AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener%)
  (define this (new AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener% [jclass "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener"]))
  (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jinit_2 this _jouter _androidMediaPlayerWrapperListener)
  this)


(define AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener%
  (class AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener")
    (field [f_ON_ERROR JR.null])
    (field [f_androidMediaPlayerWrapperListener JR.null])
    (define/override (jm_onError_3 _mp _what _extra)
    (let ([_logUtil JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (JR.send _logUtil jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_START_LABEL (CommonLabels.jm_getInstance_0))) jm_append_1 "What: ") jm_appendint_1 _what) jm_append_1 " Extra: ") jm_appendint_1 _extra) jm_toString_0) this (JR.get-field f_ON_ERROR this))
            (JR.send (JR.get-field f_androidMediaPlayerWrapper (JR.get-field f_androidMediaPlayerWrapperListener this)) jm_update_1 (PlayerListener.jstatic_ERROR))
            (jreturn #t))))))
(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jclassValue) AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener%)
(JR.registerType "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener" AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener%)

(JR.registerClass! AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener% AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener% #f)

(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jinit_2 this _jouter _androidMediaPlayerWrapperListener)
  (AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jinit_1 this _jouter)
        
        (set-field! f_ON_ERROR this "onError()")
        
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_androidMediaPlayerWrapperListener this _androidMediaPlayerWrapperListener))))
(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jnew_2 _jouter _androidMediaPlayerWrapperListener)
  (JR.clinitChain AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener%)
  (define this (new AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener% [jclass "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener"]))
  (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jinit_2 this _jouter _androidMediaPlayerWrapperListener)
  this)


(define AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener%
  (class AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener")
    (field [f_ON_COMPLETE JR.null])
    (field [f_androidMediaPlayerWrapperListener JR.null])
    (define/override (jm_onCompletion_1 _mp)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send _logUtil jm_putF_3 (JR.get-field f_START _commonStrings) this (JR.get-field f_ON_COMPLETE this))
            (JR.send (JR.get-field f_androidMediaPlayerWrapper (JR.get-field f_androidMediaPlayerWrapperListener this)) jm_update_1 (PlayerListener.jstatic_END_OF_MEDIA)))))))
(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jclassValue) AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener%)
(JR.registerType "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener" AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener%)

(JR.registerClass! AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener% AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener% #f)

(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jinit_2 this _jouter _androidMediaPlayerWrapperListener)
  (AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jinit_1 this _jouter)
        
        (set-field! f_ON_COMPLETE this "onComplete()")
        
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_androidMediaPlayerWrapperListener this _androidMediaPlayerWrapperListener))))
(define (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jnew_2 _jouter _androidMediaPlayerWrapperListener)
  (JR.clinitChain AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener%)
  (define this (new AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener% [jclass "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener"]))
  (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jinit_2 this _jouter _androidMediaPlayerWrapperListener)
  this)




