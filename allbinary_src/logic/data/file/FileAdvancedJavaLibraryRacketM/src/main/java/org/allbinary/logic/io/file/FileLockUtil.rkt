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
;; package org.allbinary.logic.io.file

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/nio/channels/FileChannel.rkt"
  "../../../../../java/nio/channels/FileLock.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbFileOutputStream.rkt" (AbFileOutputStream.jm_createFromAbFileAppend_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define FileLockUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.FileLockUtil")
    (field [f_logUtil JR.null])
    (define/public (jm_getAll_2 _vector _isReturnOnFailure)
    (let ([_fileLockVector JR.null][_size JR.null][_file JR.null][_fileLock JR.null][_index JR.null])
      (let/ec jreturn
        (set! _fileLockVector (BasicArrayListD.jnew_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _file (JR.send _vector jm_get_1 _index))
            (set! _fileLock (JR.send this jm_getLock_1 _file))
            (if (not (JR.null? _fileLock))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "File Lock Obtained: " (JR.send _file jm_getAbsolutePath_0)) this "getAll")
                (JR.send _fileLockVector jm_add_1 _fileLock))
                (when _isReturnOnFailure
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Total Locks Obtained: " (JR.str (JR.send _fileLockVector jm_size_0))) this "getAll")
                (jreturn _fileLockVector)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Total Locks Obtained: " (JR.str (JR.send _fileLockVector jm_size_0))) this "getAll")
        (jreturn _fileLockVector))))
    (define/public (jm_getAllPossible_1 _vector)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getAll_2 _vector #f)))))
    (define/public (jm_getAllOrNone_1 _vector)
    (let ([_fileLockVector JR.null])
      (let/ec jreturn
        (set! _fileLockVector (JR.send this jm_getAll_2 _vector #t))
        (if (not (= (JR.send _vector jm_size_0) (JR.send _fileLockVector jm_size_0)))
            (begin
            (jreturn (BasicArrayListD.jnew_0)))
            (begin
            (jreturn _fileLockVector))))))
    (define/public (jm_getLock_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "AbFile"))
         ((lambda (_file)
    (let ()
      (let/ec jreturn
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception returns null" this "getLock" _e)
            (jreturn JR.null)))])
            (jreturn (JR.send this jm_getLock_1 (AbFileOutputStream.jm_createFromAbFileAppend_2 _file #t)))))
            (lambda ()
            (void)))))) jp1)]
        [(and (JR.namedInstance? jp1 "AbFileOutputStream"))
         ((lambda (_fileOutputStream)
    (let ([_fileLock JR.null])
      (let/ec jreturn
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception returns null" this "getLock" _e)
            (jreturn JR.null)))])
            (set! _fileLock (JR.send this jm_getLock_1 (JR.send _fileOutputStream jm_getChannel_0)))
            (jreturn _fileLock)))
            (lambda ()
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Finally - Closing FileOutputStream" this "getLock")
            (JR.send (StreamUtil.jm_getInstance_0) jm_close_1 _fileOutputStream)))))) jp1)]
        [else
         ((lambda (_fileChannel)
    (let ([_fileLock JR.null])
      (let/ec jreturn
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Exception returns null" this "getLock" _e)
            (jreturn JR.null)))])
            (set! _fileLock (JR.send _fileChannel jm_tryLock_0))
            (jreturn _fileLock)))
            (lambda ()
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Finally - Closing FileChannel" this "getLock")
            (JR.send _fileChannel jm_close_0)))))) jp1)]))))
(define (FileLockUtil.jclassValue) FileLockUtil%)
(JR.registerType "FileLockUtil" FileLockUtil%)

(define FileLockUtil.jcell_instance 'jnone)
(define (FileLockUtil.jstatic_instance)
  (when (eq? FileLockUtil.jcell_instance 'jnone) (set! FileLockUtil.jcell_instance (FileLockUtil.jnew_0)))
  FileLockUtil.jcell_instance)
(define (FileLockUtil.jsetstatic_instance value) (set! FileLockUtil.jcell_instance value))

(define (FileLockUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (FileLockUtil.jnew_0)
  (define this (new FileLockUtil% [jclass "FileLockUtil"]))
  (FileLockUtil.jinit_0 this)
  this)

(define (FileLockUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileLockUtil.jstatic_instance)))))



