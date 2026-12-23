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
(lazy-require ["../../../org/allbinary/android/NullParcelable.rkt" (NullParcelable.jstatic_NULL_PARCELABLE)])
(provide (all-defined-out))

(define NotificationBuilder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.content.NotificationBuilder")
    (define/public (jm_build_5 _context _command _message _integer _pendingIntent)
    (let ()
      (let/ec jreturn
        (jreturn (NullParcelable.jstatic_NULL_PARCELABLE)))))))
(define (NotificationBuilder.jclassValue) NotificationBuilder%)
(JR.registerType "NotificationBuilder" NotificationBuilder%)

(define NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER 'jnone)
(define (NotificationBuilder.jstatic_NULL_NOTIFICATION_BUILDER)
  (when (eq? NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER 'jnone) (set! NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER (NotificationBuilder.jnew_0)))
  NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER)
(define (NotificationBuilder.jsetstatic_NULL_NOTIFICATION_BUILDER value) (set! NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER value))

(define (NotificationBuilder.jinit_0 this)
  (void))
(define (NotificationBuilder.jnew_0)
  (define this (new NotificationBuilder% [jclass "NotificationBuilder"]))
  (NotificationBuilder.jinit_0 this)
  this)



