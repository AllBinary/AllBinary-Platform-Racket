#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
;; package org.allbinary.java.runtime.process.git

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/File.rkt"
  "../../../../../../java/io/IOException.rkt"
  "../../../../../../java/nio/charset/StandardCharsets.rkt"
  "../../../../../../java/util/ArrayList.rkt"
  "../../../../../../java/util/List.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/AbFileNativeUtil.rkt" (AbFileNativeUtil.jm_get_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/directory/TrackedStrings.rkt" (TrackedStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./ProcessBuilder.rkt" (ProcessBuilder.jnew_7 ProcessBuilder.jstatic_Redirect)])
(provide (all-defined-out))

;Do not use this instead just skip target, build, Application paths.
(define GitProcessHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.java.runtime.process.git.GitProcessHelper")
    (field [f_trackedStrings JR.null])
    (define/public (jm_trackedFiles_2 _rootAsString _pathspec)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_trackedFiles_3 _rootAsString _pathspec ".java")))))
    (define/public (jm_trackedFiles_3 _rootAsString _pathspec _suffix)
    (let ([_process JR.null][_output JR.null][_exitCode JR.null][_files JR.null][_start JR.null][_relativePath JR.null][_index JR.null])
      (let/ec jreturn
        (set! _process (JR.send (JR.send (ProcessBuilder.jnew_7 (JR.get-field f_GIT_COMMAND (JR.get-field f_trackedStrings this)) (JR.get-field f_CHANGE_DIRECTORY_OPTION (JR.get-field f_trackedStrings this)) _rootAsString (JR.get-field f_LIST_FILES_COMMAND (JR.get-field f_trackedStrings this)) (JR.get-field f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE (JR.get-field f_trackedStrings this)) (JR.get-field f_PATHSPEC_SEPARATOR (JR.get-field f_trackedStrings this)) _pathspec) jm_redirectError_1 (JR.get-field f_INHERIT (ProcessBuilder.jstatic_Redirect))) jm_start_0))
        (set! _output (JR.send (JR.send _process jm_getInputStream_0) jm_readAllBytes_0))
        (set! _exitCode (JR.send _process jm_waitFor_0))
        (when (not (= _exitCode 0))
            (begin
            (raise (JR.newException "IllegalStateException" (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "git ls-files failed for ") jm_append_1 _rootAsString) jm_append_1 " with exit code ") jm_appendint_1 _exitCode) jm_toString_0)))))
        (set! _files (ArrayList.jnew_0))
        (set! _start 0)
        (set! _relativePath JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _output))
                (let/ec jcontinue
            (when (= (vector-ref _output _index) 0)
                (begin
                (set! _relativePath (JR.fromChars _output _start (JR.i32 (- _index _start)) (StandardCharsets.jstatic_UTF_8)))
                (when (JR.endsWith _relativePath _suffix)
                    (begin
                    (JR.send _files jm_add_1 _relativePath)))
                (set! _start (JR.i32 (+ _index 1))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _files))))
    (define/public (jm_isTracked_1 _file)
    (let ([_nativeFile JR.null][_parentFile JR.null][_process JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (set! _nativeFile (AbFileNativeUtil.jm_get_1 _file))
            (set! _parentFile (JR.send _nativeFile jm_getParentFile_0))
            (set! _process (JR.send (JR.send (ProcessBuilder.jnew_7 (JR.get-field f_GIT_COMMAND (JR.get-field f_trackedStrings this)) (JR.get-field f_CHANGE_DIRECTORY_OPTION (JR.get-field f_trackedStrings this)) (JR.send _parentFile jm_getPath_0) (JR.get-field f_LIST_FILES_COMMAND (JR.get-field f_trackedStrings this)) (JR.get-field f_ERROR_UNMATCH_OPTION (JR.get-field f_trackedStrings this)) (JR.get-field f_PATHSPEC_SEPARATOR (JR.get-field f_trackedStrings this)) (JR.send _nativeFile jm_getName_0)) jm_redirectErrorStream_1 #t) jm_start_0))
            (JR.send (JR.send _process jm_getInputStream_0) jm_readAllBytes_0)
            (jreturn (eq? (JR.send _process jm_waitFor_0) 0))))))))
(define (GitProcessHelper.jclassValue) GitProcessHelper%)
(JR.registerType "GitProcessHelper" GitProcessHelper%)

(define GitProcessHelper.jcell_instance 'jnone)
(define (GitProcessHelper.jstatic_instance)
  (when (eq? GitProcessHelper.jcell_instance 'jnone) (set! GitProcessHelper.jcell_instance (GitProcessHelper.jnew_0)))
  GitProcessHelper.jcell_instance)
(define (GitProcessHelper.jsetstatic_instance value) (set! GitProcessHelper.jcell_instance value))

(define (GitProcessHelper.jinit_0 this)
    (set-field! f_trackedStrings this (TrackedStrings.jm_getInstance_0))
    (let ([_logUtil JR.null][_commonStrings JR.null][_THIS_IS_SLOW JR.null])
      (let/ec jreturn
        (set! _logUtil (LogUtil.jm_getInstance_0))
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _THIS_IS_SLOW "This is slow consider path exclusion instead")
        (JR.send _logUtil jm_putF_3 _THIS_IS_SLOW this (JR.get-field f_CONSTRUCTOR _commonStrings)))))
(define (GitProcessHelper.jnew_0)
  (define this (new GitProcessHelper% [jclass "GitProcessHelper"]))
  (GitProcessHelper.jinit_0 this)
  this)

(define (GitProcessHelper.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GitProcessHelper.jstatic_instance)))))



