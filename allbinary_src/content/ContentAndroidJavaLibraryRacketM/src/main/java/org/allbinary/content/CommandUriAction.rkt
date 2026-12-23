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
(lazy-require ["../../../android/content/Intent.rkt" (Intent.jnew_2 Intent.jstatic_ACTION_VIEW)])
(lazy-require ["../../../android/net/Uri.rkt" (Uri.jm_parse_1)])
(lazy-require ["../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define CommandUriAction%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.content.CommandUriAction")
    (field [f_logUtil JR.null])
    (field [f_hashtable JR.null])
    (define/public (jm_add_2 _command _url)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashtable this) jm_put_2 _command _url))))
    (define/public (jm_process_1 _command)
    (let ([_intent JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_PROCESS _commonStrings) _e)))])
            (set! _intent (JR.send this jm_getIntent_1 _command))
            (JR.send (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0) jm_startActivity_1 _intent)))))
    (define/public (jm_getIntent_1 _command)
    (let ([_url JR.null][_uri JR.null][_intent JR.null])
      (let/ec jreturn
        (set! _url (JR.send (JR.get-field f_hashtable this) jm_get_1 _command))
        (set! _uri (Uri.jm_parse_1 _url))
        (set! _intent (Intent.jnew_2 (Intent.jstatic_ACTION_VIEW) _uri))
        (jreturn _intent))))))
(define (CommandUriAction.jclassValue) CommandUriAction%)
(JR.registerType "CommandUriAction" CommandUriAction%)

(define CommandUriAction.jcell_instance 'jnone)
(define (CommandUriAction.jstatic_instance)
  (when (eq? CommandUriAction.jcell_instance 'jnone) (set! CommandUriAction.jcell_instance (CommandUriAction.jnew_0)))
  CommandUriAction.jcell_instance)
(define (CommandUriAction.jsetstatic_instance value) (set! CommandUriAction.jcell_instance value))

(define (CommandUriAction.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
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



