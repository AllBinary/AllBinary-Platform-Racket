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
;; package org.allbinary.business.installer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/globals/PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/AbIOSystem.rkt" (AbIOSystem.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define InitializeCloud%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.installer.InitializeCloud")
    (field [f_logUtil JR.null])
    (define/public (jm_initialize_5 _cloud _overwriteNewer _overwriteAll _current _total)
    (let ([_stringBuffer JR.null][_path JR.null][_realPath JR.null][_file JR.null][_fileBasicArrayList JR.null][_size JR.null][_portion JR.null][_start JR.null][_end JR.null][_nextFile JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Unable to copy installer files into cloud" this "initialize()" _e)
            (jreturn #f)))])
            (when (JR.send (AbIOSystem.jm_getInstance_0) jm_isType_1 "com.vobject.appengine.java.io")
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getWebappPath_0))
                (JR.send _stringBuffer jm_append_1 _cloud)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_DATA_PATH (PATH_GLOBALS.jm_getInstance_0)))
                (set! _path (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getWebappPath_0))
                (set! _realPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
                (set! _file (AbFile.jm_createAbFileFromAbPath_1 _path))
                (set! _fileBasicArrayList (JR.send (Directory.jm_getInstance_0) jm_search_2 _file #t))
                (set! _size (JR.send _fileBasicArrayList jm_size_0))
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 "Searched: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _path jm_toFileSystemString_0))
                (JR.send _stringBuffer jm_append_1 " BasicArrayList: ")
                (JR.send _stringBuffer jm_appendint_1 _size)
                (set! _portion (JR.i32 (+ (JR.idiv _size _total) 1)))
                (set! _start (JR.i32 (* _portion _current)))
                (set! _end (JR.i32 (+ _start _portion)))
                (when (> _end _size)
                    (begin
                    (set! _end _size)))
                (JR.send _stringBuffer jm_append_1 " Section: ")
                (JR.send _stringBuffer jm_appendint_1 _start)
                (JR.send _stringBuffer jm_append_1 " - ")
                (JR.send _stringBuffer jm_appendint_1 _end)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "initialize()")
                (set! _nextFile JR.null)
                (begin
                    (set! _index _start)
                    (let/ec jbreak (let jloop () (when (< _index _end)
                        (let/ec jcontinue
                    (set! _nextFile (JR.send _fileBasicArrayList jm_get_1 _index))
                    (if (JR.send _nextFile jm_isDirectory_0)
                        (begin
                        (void))
                        (begin
                        (JR.send (FileUtil.jm_getInstance_0) jm_copyToCloud_6 _nextFile _path _realPath _cloud _overwriteNewer _overwriteAll))))
                        (set! _index (JR.i32 (+ _index 1))) (jloop)))))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Copied Files To Cloud" this "initialize()")))
            (jreturn #t)))))))
(define (InitializeCloud.jclassValue) InitializeCloud%)
(JR.registerType "InitializeCloud" InitializeCloud%)

(define InitializeCloud.jcell_CLOUD 'jnone)
(define (InitializeCloud.jstatic_CLOUD)
  (when (eq? InitializeCloud.jcell_CLOUD 'jnone) (set! InitializeCloud.jcell_CLOUD "cloud/"))
  InitializeCloud.jcell_CLOUD)
(define (InitializeCloud.jsetstatic_CLOUD value) (set! InitializeCloud.jcell_CLOUD value))

(define InitializeCloud.jcell_CLOUD_UPDATE 'jnone)
(define (InitializeCloud.jstatic_CLOUD_UPDATE)
  (when (eq? InitializeCloud.jcell_CLOUD_UPDATE 'jnone) (set! InitializeCloud.jcell_CLOUD_UPDATE "cloudupdate/"))
  InitializeCloud.jcell_CLOUD_UPDATE)
(define (InitializeCloud.jsetstatic_CLOUD_UPDATE value) (set! InitializeCloud.jcell_CLOUD_UPDATE value))

(define (InitializeCloud.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (InitializeCloud.jnew_0)
  (define this (new InitializeCloud% [jclass "InitializeCloud"]))
  (InitializeCloud.jinit_0 this)
  this)



