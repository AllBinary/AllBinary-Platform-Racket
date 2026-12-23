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
;; package org.allbinary.logic.io

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/InputStream.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./AbFileInputStream.rkt" (AbFileInputStream.jm_createFromAbFile_1)])
(lazy-require ["./AbFileLocalInputStream.rkt" (AbFileLocalInputStream.jnew_1)])
(provide (all-defined-out))

(define CloudStreamUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.CloudStreamUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_getFile_1 _file)
    (let ([_inputStream JR.null][_available JR.null])
      (let/ec jreturn
        (set! _inputStream (AbFileInputStream.jm_createFromAbFile_1 _file))
        (set! _available (JR.send _inputStream jm_available_0))
        (when (> _available 0)
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Cloud File Bytes: " (JR.str _available)) this "processRequest()")))))
        (jreturn _inputStream))))
    (define/public (jm_getFileAnyWhere_1 _file)
    (let ([_inputStream JR.null][_available JR.null])
      (let/ec jreturn
        (set! _inputStream (AbFileLocalInputStream.jnew_1 _file))
        (set! _available (JR.send _inputStream jm_available_0))
        (if (> _available 0)
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Local File Bytes: " (JR.str _available)) this "processRequest()"))))
            (begin
            (set! _inputStream (AbFileInputStream.jm_createFromAbFile_1 _file))
            (set! _available (JR.send _inputStream jm_available_0))
            (when (> _available 0)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Cloud File Bytes: " (JR.str _available)) this "processRequest()")))))))
        (jreturn _inputStream))))
    (define/public (jm_getFileLocal_1 _file)
    (let ([_inputStream JR.null][_available JR.null])
      (let/ec jreturn
        (set! _inputStream (AbFileLocalInputStream.jnew_1 _file))
        (set! _available (JR.send _inputStream jm_available_0))
        (when (> _available 0)
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Local File Bytes: " (JR.str _available)) this "processRequest()")))))
        (jreturn _inputStream))))))
(define (CloudStreamUtil.jclassValue) CloudStreamUtil%)
(JR.registerType "CloudStreamUtil" CloudStreamUtil%)

(define CloudStreamUtil.jcell_instance 'jnone)
(define (CloudStreamUtil.jstatic_instance)
  (when (eq? CloudStreamUtil.jcell_instance 'jnone) (set! CloudStreamUtil.jcell_instance (CloudStreamUtil.jnew_0)))
  CloudStreamUtil.jcell_instance)
(define (CloudStreamUtil.jsetstatic_instance value) (set! CloudStreamUtil.jcell_instance value))

(define (CloudStreamUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (CloudStreamUtil.jnew_0)
  (define this (new CloudStreamUtil% [jclass "CloudStreamUtil"]))
  (CloudStreamUtil.jinit_0 this)
  this)

(define (CloudStreamUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CloudStreamUtil.jstatic_instance)))))



