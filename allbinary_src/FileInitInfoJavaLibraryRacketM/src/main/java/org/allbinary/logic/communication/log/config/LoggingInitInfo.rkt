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
;; package org.allbinary.logic.communication.log.config

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getAllNodes_2)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../org/allbinary/globals/PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/AbFileLocalInputStream.rkt" (AbFileLocalInputStream.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./LogConfigsData.rkt" (LogConfigsData.jm_getInstance_0)])
(lazy-require ["./LogConfigData.rkt" (LogConfigData.jm_getInstance_0)])
(lazy-require ["./LogConfig.rkt" (LogConfig.jnew_1)])
(provide (all-defined-out))

(define LoggingInitInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.LoggingInitInfo")
    (define/public (jm_isValid_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (jreturn #t)))))
    (define/public (jm_getNumberOfLogConfigs_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (LoggingInitInfo.jstatic_logConfigInfoList) jm_size_0)))))
    (define/override (jm_toString_0)
    (let ([_document JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn "Error")))])
            (set! _document (LoggingInitInfo.jm_getDoc_0))
            (jreturn (XmlDocumentHelper.jm_toString_1 _document))))))))
(define (LoggingInitInfo.jclassValue) LoggingInitInfo%)
(JR.registerType "LoggingInitInfo" LoggingInitInfo%)

(define LoggingInitInfo.jcell_INITFILENAME 'jnone)
(define (LoggingInitInfo.jstatic_INITFILENAME)
  (when (eq? LoggingInitInfo.jcell_INITFILENAME 'jnone) (set! LoggingInitInfo.jcell_INITFILENAME "logConfig.xml"))
  LoggingInitInfo.jcell_INITFILENAME)
(define (LoggingInitInfo.jsetstatic_INITFILENAME value) (set! LoggingInitInfo.jcell_INITFILENAME value))

(define LoggingInitInfo.jcell_PACKAGE 'jnone)
(define (LoggingInitInfo.jstatic_PACKAGE)
  (when (eq? LoggingInitInfo.jcell_PACKAGE 'jnone) (set! LoggingInitInfo.jcell_PACKAGE (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0))))
  LoggingInitInfo.jcell_PACKAGE)
(define (LoggingInitInfo.jsetstatic_PACKAGE value) (set! LoggingInitInfo.jcell_PACKAGE value))

(define LoggingInitInfo.jcell_logConfigInfoList 'jnone)
(define (LoggingInitInfo.jstatic_logConfigInfoList)
  (when (eq? LoggingInitInfo.jcell_logConfigInfoList 'jnone) (set! LoggingInitInfo.jcell_logConfigInfoList JR.null))
  LoggingInitInfo.jcell_logConfigInfoList)
(define (LoggingInitInfo.jsetstatic_logConfigInfoList value) (set! LoggingInitInfo.jcell_logConfigInfoList value))

(define LoggingInitInfo.jcell_hasRead 'jnone)
(define (LoggingInitInfo.jstatic_hasRead)
  (when (eq? LoggingInitInfo.jcell_hasRead 'jnone) (set! LoggingInitInfo.jcell_hasRead #f))
  LoggingInitInfo.jcell_hasRead)
(define (LoggingInitInfo.jsetstatic_hasRead value) (set! LoggingInitInfo.jcell_hasRead value))

(define (LoggingInitInfo.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (LoggingInitInfo.jnew_0)
  (define this (new LoggingInitInfo% [jclass "LoggingInitInfo"]))
  (LoggingInitInfo.jinit_0 this)
  this)

(define (LoggingInitInfo.jm_getDoc_0)
    (let ([_path JR.null][_FILEABPATH JR.null][_file JR.null][_document JR.null])
      (let/ec jreturn
        (set! _path (JR.concat (URLGLOBALS.jm_getWebappPath_0) (LoggingInitInfo.jstatic_PACKAGE)))
        (set! _FILEABPATH (AbPath.jnew_2 _path (LoggingInitInfo.jstatic_INITFILENAME)))
        (set! _file (AbFile.jm_createAbFileFromAbPath_1 _FILEABPATH))
        (set! _document (DomDocumentHelper.jm_create_1 (AbFileLocalInputStream.jnew_1 _file)))
        (jreturn _document))))

(define (LoggingInitInfo.jm_write_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! LoggingInitInfo.jcell_hasRead #f)))))

(define (LoggingInitInfo.jm_read_0)
    (let ([_document JR.null][_logConfigsNodeList JR.null][_logConfigsNode JR.null][_logConfigNodeVector JR.null][_size JR.null][_node JR.null][_logConfigInfo JR.null][_i JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (set! _document (LoggingInitInfo.jm_getDoc_0))
            (set! _logConfigsNodeList (JR.send _document jm_getElementsByTagName_1 (JR.get-field f_NAME (LogConfigsData.jm_getInstance_0))))
            (set! _logConfigsNode (JR.send _logConfigsNodeList jm_item_1 0))
            (set! _logConfigNodeVector (DomSearchHelper.jm_getAllNodes_2 (JR.get-field f_NAME (LogConfigData.jm_getInstance_0)) (JR.send _logConfigsNode jm_getChildNodes_0)))
            (set! LoggingInitInfo.jcell_logConfigInfoList (BasicArrayListD.jnew_0))
            (set! _size (JR.send _logConfigNodeVector jm_size_0))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _node (JR.send _logConfigNodeVector jm_get_1 _i))
                (set! _logConfigInfo (LogConfig.jnew_1 _node))
                (JR.send (LoggingInitInfo.jstatic_logConfigInfoList) jm_add_1 _logConfigInfo))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))))

(define (LoggingInitInfo.jm_setHasRead_1 _value)
    (let ()
      (let/ec jreturn
        (set! LoggingInitInfo.jcell_hasRead _value))))

(define (LoggingInitInfo.jm_updateIfNeeded_0)
    (let ()
      (let/ec jreturn
        (when (not (LoggingInitInfo.jstatic_hasRead))
            (begin
            (LoggingInitInfo.jm_read_0)
            (set! LoggingInitInfo.jcell_hasRead #t)
            (when (JR.null? (LoggingInitInfo.jstatic_logConfigInfoList))
                (begin
                (raise (JR.newException "Exception" "Read Failed")))))))))

(define (LoggingInitInfo.jm_set_1 _logConfigInfoVector)
    (let ()
      (let/ec jreturn
        (set! LoggingInitInfo.jcell_logConfigInfoList _logConfigInfoVector))))

(define (LoggingInitInfo.jm_get_0)
    (let ()
      (let/ec jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (jreturn (LoggingInitInfo.jstatic_logConfigInfoList)))))

(define (LoggingInitInfo.jm_getTypeNameList_0)
    (let ([_allLogTypeVector JR.null][_size JR.null][_logConfigInfo JR.null][_logTypeVector JR.null][_index JR.null])
      (let/ec jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (set! _allLogTypeVector (BasicArrayListD.jnew_0))
        (set! _size (JR.send (LoggingInitInfo.jstatic_logConfigInfoList) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _logConfigInfo (vector-ref (JR.get-field f_objectArray (LoggingInitInfo.jstatic_logConfigInfoList)) _index))
            (set! _logTypeVector (JR.send _logConfigInfo jm_getTypeVector_0))
            (when (JR.send _logConfigInfo jm_isEnabled_0)
                (begin
                (JR.send _allLogTypeVector jm_addAllList_1 _logTypeVector))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _allLogTypeVector))))

(define (LoggingInitInfo.jm_getTypeList_0)
    (let ([_allLogTypeVector JR.null][_size JR.null][_logConfigInfo JR.null][_logTypeVector JR.null][_index JR.null])
      (let/ec jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (set! _allLogTypeVector (BasicArrayListD.jnew_0))
        (set! _size (JR.send (LoggingInitInfo.jstatic_logConfigInfoList) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _logConfigInfo (vector-ref (JR.get-field f_objectArray (LoggingInitInfo.jstatic_logConfigInfoList)) _index))
            (set! _logTypeVector (JR.send _logConfigInfo jm_getTypeVector_0))
            (when (JR.send _logConfigInfo jm_isEnabled_0)
                (begin
                (JR.send _allLogTypeVector jm_addAllList_1 _logTypeVector))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _allLogTypeVector))))



