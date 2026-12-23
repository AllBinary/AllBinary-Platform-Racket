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
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define CommandUriAction%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.content.CommandUriAction")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_hashtable JR.null])
    (define/public (jm_add_2 _command _url)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashtable this) jm_put_2 _command _url))))
    (define/public (jm_process_1 _command)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) _e)))])
            (void)))))
    (define/public (jm_getIntent_1 _command)
    (let ([_url JR.null])
      (let/ec jreturn
        (set! _url (JR.send (JR.get-field f_hashtable this) jm_get_1 _command))
        (jreturn (JR.get-field f_intent this)))))))
(define (CommandUriAction.jclassValue) CommandUriAction%)
(JR.registerType "CommandUriAction" CommandUriAction%)

(define CommandUriAction.jcell_instance 'jnone)
(define (CommandUriAction.jstatic_instance)
  (when (eq? CommandUriAction.jcell_instance 'jnone) (set! CommandUriAction.jcell_instance (CommandUriAction.jnew_0)))
  CommandUriAction.jcell_instance)
(define (CommandUriAction.jsetstatic_instance value) (set! CommandUriAction.jcell_instance value))

(define (CommandUriAction.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_hashtable this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
  (void))
(define (CommandUriAction.jnew_0)
  (define this (new CommandUriAction% [jclass "CommandUriAction"]))
  (CommandUriAction.jinit_0 this)
  this)

(define (CommandUriAction.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CommandUriAction.jstatic_instance)))))



