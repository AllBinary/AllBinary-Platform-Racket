#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.logic.io.file

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbFileInputStream.rkt" (AbFileInputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./SimpleFileUtil.rkt" (SimpleFileUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define FileUtil2%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.FileUtil2")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_streamUtil JR.null])
    (define/public (jm_loadFileAsList_3 _file _max _byteArray1)
    (let ([_inputStream JR.null])
      (let/ec jreturn
        (set! _inputStream JR.null)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_ADD (JR.get-field f_commonStrings this)) _e)))])
            (set! _inputStream (AbFileInputStream.jm_createFromAbFile_1 _file)))
        (jreturn (JR.send (SimpleFileUtil.jm_getInstance_0) jm_loadFileAsList_3 _inputStream _max _byteArray1)))))))
(define (FileUtil2.jclassValue) FileUtil2%)
(JR.registerType "FileUtil2" FileUtil2%)

(define FileUtil2.jcell_instance 'jnone)
(define (FileUtil2.jstatic_instance)
  (when (eq? FileUtil2.jcell_instance 'jnone) (set! FileUtil2.jcell_instance (FileUtil2.jnew_0)))
  FileUtil2.jcell_instance)
(define (FileUtil2.jsetstatic_instance value) (set! FileUtil2.jcell_instance value))

(define (FileUtil2.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_streamUtil this (StreamUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (FileUtil2.jnew_0)
  (define this (new FileUtil2% [jclass "FileUtil2"]))
  (FileUtil2.jinit_0 this)
  this)

(define (FileUtil2.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileUtil2.jstatic_instance)))))



