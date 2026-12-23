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
;; package org.allbinary.content

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Integer.rkt")
(lazy-require ["../../../android/app/PendingIntent.rkt" (PendingIntent.jm_getActivity_4)])
(lazy-require ["../../../android/content/Context.rkt" (Context.jstatic_NOTIFICATION_SERVICE)])
(lazy-require ["../../../org/allbinary/android/AndroidInfoFactory.rkt" (AndroidInfoFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./NotificationBuilder.rkt" (NotificationBuilder.jstatic_NULL_NOTIFICATION_BUILDER)])
(lazy-require ["./NotificationBuilderAPI23.rkt" (NotificationBuilderAPI23.jnew_0)])
(lazy-require ["./CommandUriAction.rkt" (CommandUriAction.jm_getInstance_0)])
(provide (all-defined-out))

(define NotificationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.content.NotificationUtil")
    (field [f_logUtil JR.null])
    (field [f_notificationManager JR.null])
    (field [f_notificationBuilder JR.null])
    (define/public (jm_notify_3 _command _resource _message)
    (let ([_context JR.null][_intent JR.null][_integer JR.null][_FLAG_IMMUTABLE JR.null][_SDK_VERSION JR.null][_pendingIntent JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _context (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0))
        (set! _intent (JR.send (CommandUriAction.jm_getInstance_0) jm_getIntent_1 _command))
        (set! _integer (JR.send (ResourceUtil.jm_getInstance_0) jm_getResourceId_1 _resource))
        (set! _FLAG_IMMUTABLE (JR.i32 (arithmetic-shift 1 (bitwise-and 26 31))))
        (set! _SDK_VERSION (JR.send (AndroidInfoFactory.jm_getInstance_0) jm_getVersion_0))
        (set! _pendingIntent (PendingIntent.jm_getActivity_4 _context 0 _intent (if (> _SDK_VERSION 22) _FLAG_IMMUTABLE 0)))
        (when (JR.null? (JR.get-field f_notificationBuilder this))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_NOT_IMPLEMENTED _commonStrings))
            (jreturn (void))))
        (JR.send (JR.get-field f_notificationBuilder this) jm_build_5 _context _command _message _integer _pendingIntent))))))
(define (NotificationUtil.jclassValue) NotificationUtil%)
(JR.registerType "NotificationUtil" NotificationUtil%)

(define NotificationUtil.jcell_SINGLETON 'jnone)
(define (NotificationUtil.jstatic_SINGLETON)
  (when (eq? NotificationUtil.jcell_SINGLETON 'jnone) (set! NotificationUtil.jcell_SINGLETON (NotificationUtil.jnew_0)))
  NotificationUtil.jcell_SINGLETON)
(define (NotificationUtil.jsetstatic_SINGLETON value) (set! NotificationUtil.jcell_SINGLETON value))

(define (NotificationUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_notificationManager this (JR.send (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0) jm_getSystemService_1 (Context.jstatic_NOTIFICATION_SERVICE)))
    
    (let ([_SDK_VERSION JR.null])
      (let/ec jreturn
        (set! _SDK_VERSION (JR.send (AndroidInfoFactory.jm_getInstance_0) jm_getVersion_0))
        (if (> _SDK_VERSION 22)
            (begin
            (JR.set-field! f_notificationBuilder this (NotificationBuilderAPI23.jnew_0)))
            (begin
            (JR.set-field! f_notificationBuilder this (NotificationBuilder.jstatic_NULL_NOTIFICATION_BUILDER)))))))
(define (NotificationUtil.jnew_0)
  (define this (new NotificationUtil% [jclass "NotificationUtil"]))
  (NotificationUtil.jinit_0 this)
  this)

(define (NotificationUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (NotificationUtil.jstatic_SINGLETON)))))



