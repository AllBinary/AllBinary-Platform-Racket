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
  "../../../java/lang/Integer.rkt"
  "./NotificationBuilder.rkt")
(lazy-require ["../../../android/app/Notification/Builder.rkt" (Builder.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./NotificationBuilder.rkt"))

(define NotificationBuilderAPI23%
  (class NotificationBuilder%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.content.NotificationBuilderAPI23")
    (define/override (jm_build_5 _context _command _message _integer _pendingIntent)
    (let ([_notification JR.null])
      (let/ec jreturn
        (set! _notification (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (Builder.jnew_1 _context) jm_setSmallIcon_1 (JR.i32 (JR.toIntegral _integer))) jm_setTicker_1 _message) jm_setWhen_1 (JR.currentTimeMillis)) jm_setContentTitle_1 (JR.send _command jm_getLabel_0)) jm_setContentText_1 _message) jm_setContentIntent_1 _pendingIntent) jm_build_0))
        (jreturn _notification))))))
(define (NotificationBuilderAPI23.jclassValue) NotificationBuilderAPI23%)
(JR.registerType "NotificationBuilderAPI23" NotificationBuilderAPI23%)

(JR.registerClass! NotificationBuilderAPI23% NotificationBuilder% #f)

(define (NotificationBuilderAPI23.jinit_0 this)
  (NotificationBuilder.jinit_0 this)
  (void))
(define (NotificationBuilderAPI23.jnew_0)
  (JR.clinitChain NotificationBuilder%)
  (define this (new NotificationBuilderAPI23% [jclass "NotificationBuilderAPI23"]))
  (NotificationBuilderAPI23.jinit_0 this)
  this)



