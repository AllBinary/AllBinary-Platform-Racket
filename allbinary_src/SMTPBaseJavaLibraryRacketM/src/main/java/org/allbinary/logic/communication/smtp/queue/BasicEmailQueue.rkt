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
;; package org.allbinary.logic.communication.smtp.queue

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/queue/BasicQueue.rkt"
  "./EmailQueueInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/queue/BasicQueue.rkt"))
(provide (all-from-out "./EmailQueueInterface.rkt"))

(define BasicEmailQueue%
  (class BasicQueue%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.smtp.queue.BasicEmailQueue")
    (field [f_logUtil JR.null])
    (define/override (jm_offer_1 _emailInterface)
      (if (and (JR.namedInstance? _emailInterface "EmailInterface")) (let () 
    (let ()
      (let/ec jreturn
        (JR.send this jm_offer_1 _emailInterface)
        (JR.send this jm_post_1 _emailInterface)
        (jreturn #t)))) (super jm_offer_1 _emailInterface)))
    (define/override (jm_remove_1 _emailInterface)
      (if (and (JR.namedInstance? _emailInterface "EmailInterface")) (let () 
    (let ()
      (let/ec jreturn
        (JR.send this jm_remove_1 _emailInterface)))) (super jm_remove_1 _emailInterface)))
    (define/public (jm_remove_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_post_1 _emailInterface)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_send_1 _emailInterface)
            (begin
            (JR.send this jm_remove_1 _emailInterface)
            (JR.send this jm_processAllUnsent_0))))))
    (define/public (jm_processAllUnsent_0)
    (let ([_size JR.null][_emailInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_queueVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _emailInterface (JR.send (JR.get-field f_queueVector this) jm_get_1 _index))
            (when (JR.send this jm_send_1 _emailInterface)
                (begin
                (JR.send this jm_remove_1 _emailInterface)
                (JR.send this jm_processAllUnsent_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_send_1 _emailInterface)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Failed Email Send Debug: " (JR.send _emailInterface jm_getDebugInfo_0)) this "send" _e)))
            (jreturn #f)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Sending: " (JR.send _emailInterface jm_log_0)) this "send")))
            (Transport.jm_send_1 (JR.send _emailInterface jm_getMimeMessage_0))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_EMAILLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Email Send Debug: " (JR.send _emailInterface jm_getDebugInfo_0)) this "send")))
            (jreturn #t)))))))
(define (BasicEmailQueue.jclassValue) BasicEmailQueue%)
(JR.registerType "BasicEmailQueue" BasicEmailQueue%)

(JR.registerClass! BasicEmailQueue% BasicQueue% #f)

(define BasicEmailQueue.jcell_instance 'jnone)
(define (BasicEmailQueue.jstatic_instance)
  (JR.clinitChain BasicQueue%)
  (when (eq? BasicEmailQueue.jcell_instance 'jnone) (set! BasicEmailQueue.jcell_instance (BasicEmailQueue.jnew_0)))
  BasicEmailQueue.jcell_instance)
(define (BasicEmailQueue.jsetstatic_instance value)
  (JR.clinitChain BasicQueue%) (set! BasicEmailQueue.jcell_instance value))

(define BasicEmailQueue.jcell_basicEmailQueue 'jnone)
(define (BasicEmailQueue.jstatic_basicEmailQueue)
  (JR.clinitChain BasicQueue%)
  (when (eq? BasicEmailQueue.jcell_basicEmailQueue 'jnone) (set! BasicEmailQueue.jcell_basicEmailQueue JR.null))
  BasicEmailQueue.jcell_basicEmailQueue)
(define (BasicEmailQueue.jsetstatic_basicEmailQueue value)
  (JR.clinitChain BasicQueue%) (set! BasicEmailQueue.jcell_basicEmailQueue value))

(define (BasicEmailQueue.jinit_0 this)
  (BasicQueue.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasicEmailQueue.jnew_0)
  (JR.clinitChain BasicQueue%)
  (define this (new BasicEmailQueue% [jclass "BasicEmailQueue"]))
  (BasicEmailQueue.jinit_0 this)
  this)

(define (BasicEmailQueue.jm_getInstance_0)
  (JR.clinitChain BasicQueue%)
    (let ()
      (let/ec jreturn
        (when (JR.null? (BasicEmailQueue.jstatic_basicEmailQueue))
            (begin
            (set! BasicEmailQueue.jcell_basicEmailQueue (BasicEmailQueue.jnew_0))))
        (jreturn (BasicEmailQueue.jstatic_basicEmailQueue)))))



