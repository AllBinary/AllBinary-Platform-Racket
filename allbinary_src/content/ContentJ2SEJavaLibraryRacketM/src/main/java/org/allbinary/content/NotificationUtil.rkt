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
  "../../../java/lang/System.rkt"
  "../../../java/lang/Integer.rkt")
(lazy-require ["../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["./Context.rkt" (Context.jstatic_NOTIFICATION_SERVICE)])
(lazy-require ["./CommandUriAction.rkt" (CommandUriAction.jm_getInstance_0)])
(lazy-require ["./Notification.rkt" (Notification.jnew_3)])
(lazy-require ["./PendingIntent.rkt" (PendingIntent.jm_getActivity_4)])
(provide (all-defined-out))

(define NotificationUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.content.NotificationUtil")
    (field [f_notificationManager JR.null])
    (define/public (jm_notify_3 _command _resource _message)
    (let ([_context JR.null][_intent JR.null][_integer JR.null][_notification JR.null][_pendingIntent JR.null])
      (let/ec jreturn
        (set! _context (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0))
        (set! _intent (JR.send (CommandUriAction.jm_getInstance_0) jm_getIntent_1 _command))
        (set! _integer (JR.send (ResourceUtil.jm_getInstance_0) jm_getResourceId_1 _resource))
        (set! _notification (Notification.jnew_3 (JR.i32 (JR.toIntegral _integer)) _message (JR.currentTimeMillis)))
        (set! _pendingIntent (PendingIntent.jm_getActivity_4 _context 0 _intent 0))
        (JR.send _notification jm_setLatestEventInfo_4 _context (JR.send _command jm_getLabel_0) _message _pendingIntent)
        (JR.send (JR.get-field f_notificationManager this) jm_notify_2 (JR.send (TsUtil.jm_getInstance_0) jm_hashCode_1 _command) _notification))))))
(define (NotificationUtil.jclassValue) NotificationUtil%)
(JR.registerType "NotificationUtil" NotificationUtil%)

(define NotificationUtil.jcell_SINGLETON 'jnone)
(define (NotificationUtil.jstatic_SINGLETON)
  (when (eq? NotificationUtil.jcell_SINGLETON 'jnone) (set! NotificationUtil.jcell_SINGLETON (NotificationUtil.jnew_0)))
  NotificationUtil.jcell_SINGLETON)
(define (NotificationUtil.jsetstatic_SINGLETON value) (set! NotificationUtil.jcell_SINGLETON value))

(define (NotificationUtil.jinit_0 this)
    (set-field! f_notificationManager this (JR.send (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0) jm_getSystemService_1 (Context.jstatic_NOTIFICATION_SERVICE)))
  (void))
(define (NotificationUtil.jnew_0)
  (define this (new NotificationUtil% [jclass "NotificationUtil"]))
  (NotificationUtil.jinit_0 this)
  this)

(define (NotificationUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (NotificationUtil.jstatic_SINGLETON)))))



