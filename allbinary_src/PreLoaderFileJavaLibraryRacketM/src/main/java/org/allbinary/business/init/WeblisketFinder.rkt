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
;; package org.allbinary.business.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/System.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../org/allbinary/logic/io/file/directory/SubDirectory.rkt" (SubDirectory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define WeblisketFinder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.WeblisketFinder")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_subDirectory JR.null])
    (define/public (jm_findAll_1 _path)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "findAll" _e)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "findAll" _e)))
            (jreturn JR.null)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "findAll")
            (jreturn (JR.send (JR.get-field f_subDirectory this) jm_search_2 (WeblisketFinder.jstatic_KEY) (AbFile.jm_createAbFile_1 _path)))))))
    (define/public (jm_getInstallationPath_1 _file)
    (let ([_filePath JR.null][_end JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_PRELOADERERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "getInstallationPath" _e)))
            (jreturn JR.null)))])
            (set! _filePath (JR.send _file jm_getPath_0))
            (set! _end (JR.indexOf _filePath (WeblisketFinder.jstatic_KEY)))
            (when (< _end 0)
                (begin
                (jreturn JR.null)))
            (jreturn (JR.substring _filePath 0 _end))))))))
(define (WeblisketFinder.jclassValue) WeblisketFinder%)
(JR.registerType "WeblisketFinder" WeblisketFinder%)

(define WeblisketFinder.jcell_instance 'jnone)
(define (WeblisketFinder.jstatic_instance)
  (when (eq? WeblisketFinder.jcell_instance 'jnone) (set! WeblisketFinder.jcell_instance (WeblisketFinder.jnew_0)))
  WeblisketFinder.jcell_instance)
(define (WeblisketFinder.jsetstatic_instance value) (set! WeblisketFinder.jcell_instance value))

(define WeblisketFinder.jcell_KEY 'jnone)
(define (WeblisketFinder.jstatic_KEY)
  (when (eq? WeblisketFinder.jcell_KEY 'jnone) (set! WeblisketFinder.jcell_KEY "installerdata.dat"))
  WeblisketFinder.jcell_KEY)
(define (WeblisketFinder.jsetstatic_KEY value) (set! WeblisketFinder.jcell_KEY value))

(define (WeblisketFinder.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_subDirectory this (SubDirectory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (WeblisketFinder.jnew_0)
  (define this (new WeblisketFinder% [jclass "WeblisketFinder"]))
  (WeblisketFinder.jinit_0 this)
  this)

(define (WeblisketFinder.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (WeblisketFinder.jstatic_instance)))))

(define (WeblisketFinder.jm_main_1 _args)
    (let ([_stringUtil JR.null][_vector JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _vector (JR.send (WeblisketFinder.jm_getInstance_0) jm_findAll_1 (JR.get-field f_EMPTY_STRING _stringUtil)))
        (JR.println (JR.str (JR.send _vector jm_size_0))))))



