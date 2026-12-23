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
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/logic/io/file/directory/DirectoryBooleanFileVisitor.rkt" (DirectoryBooleanFileVisitor.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/directory/DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.rkt" (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/directory/DirectoryOrIncludeFileExtensionBooleanFileVisitor.rkt" (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_1 DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/directory/SubDirectory.rkt" (SubDirectory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/filter/VisitorFileFilter.rkt" (VisitorFileFilter.jnew_1)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./AbFile.rkt" (AbFile.jm_createAbFile_1)])
(provide (all-defined-out))

(define FileListFetcher%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.FileListFetcher")
    (field [f_subDirectory JR.null])
    (define/public (jm_getFiles_1 _path)
    (let ([_files JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _e jm_printStackTrace_0)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str _e)) "\nMsg: ") (JR.send _e jm_getMessage_0)))))])
            (set! _files (JR.send (JR.get-field f_subDirectory this) jm_search_1 (AbFile.jm_createAbFile_1 _path)))
            (jreturn _files))
        (jreturn JR.null))))
    (define/public (jm_getFiles_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (vector? jp2)))
         ((lambda (_path _includeExtensions)
    (let ([_includeExtensionBasicArrayList JR.null][_size JR.null][_index JR.null][_visitorFileFilter JR.null][_files JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _e jm_printStackTrace_0)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str _e)) "\nMsg: ") (JR.send _e jm_getMessage_0)))))])
            (set! _includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (set! _size (JR.length _includeExtensions))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send _includeExtensionBasicArrayList jm_add_1 (vector-ref _includeExtensions _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_1 _includeExtensionBasicArrayList)))
            (set! _files (JR.send (JR.get-field f_subDirectory this) jm_search_2 _visitorFileFilter (AbFile.jm_createAbFile_1 _path)))
            (jreturn _files))
        (jreturn JR.null)))) jp1 jp2)]
        [else
         ((lambda (_path _includeExtension)
    (let ([_includeExtensionBasicArrayList JR.null][_visitorFileFilter JR.null][_files JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _e jm_printStackTrace_0)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str _e)) "\nMsg: ") (JR.send _e jm_getMessage_0)))))])
            (set! _includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (JR.send _includeExtensionBasicArrayList jm_add_1 _includeExtension)
            (set! _visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_1 _includeExtensionBasicArrayList)))
            (set! _files (JR.send (JR.get-field f_subDirectory this) jm_search_2 _visitorFileFilter (AbFile.jm_createAbFile_1 _path)))
            (jreturn _files))
        (jreturn JR.null)))) jp1 jp2)]))
    (define/public (jm_getFiles_3 _path _pathIncludes _includeExtension)
    (let ([_includeExtensionBasicArrayList JR.null][_visitorFileFilter JR.null][_files JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _e jm_printStackTrace_0)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str _e)) "\nMsg: ") (JR.send _e jm_getMessage_0)))))])
            (set! _includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (JR.send _includeExtensionBasicArrayList jm_add_1 _includeExtension)
            (set! _visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_2 _includeExtensionBasicArrayList _pathIncludes)))
            (set! _files (JR.send (JR.get-field f_subDirectory this) jm_search_2 _visitorFileFilter (AbFile.jm_createAbFile_1 _path)))
            (jreturn _files))
        (jreturn JR.null))))
    (define/public (jm_getTrackedFiles_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (or (JR.null? jp2) (vector? jp2)))
         ((lambda (_path _includeExtensions)
    (let ([_includeExtensionBasicArrayList JR.null][_size JR.null][_index JR.null][_visitorFileFilter JR.null][_files JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _e jm_printStackTrace_0)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str _e)) "\nMsg: ") (JR.send _e jm_getMessage_0)))))])
            (set! _includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (set! _size (JR.length _includeExtensions))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send _includeExtensionBasicArrayList jm_add_1 (vector-ref _includeExtensions _index)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (set! _visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1 _includeExtensionBasicArrayList)))
            (set! _files (JR.send (JR.get-field f_subDirectory this) jm_search_2 _visitorFileFilter (AbFile.jm_createAbFile_1 _path)))
            (jreturn _files))
        (jreturn JR.null)))) jp1 jp2)]
        [else
         ((lambda (_path _includeExtension)
    (let ([_includeExtensionBasicArrayList JR.null][_visitorFileFilter JR.null][_files JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _e jm_printStackTrace_0)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str _e)) "\nMsg: ") (JR.send _e jm_getMessage_0)))))])
            (set! _includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (JR.send _includeExtensionBasicArrayList jm_add_1 _includeExtension)
            (set! _visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1 _includeExtensionBasicArrayList)))
            (set! _files (JR.send (JR.get-field f_subDirectory this) jm_search_2 _visitorFileFilter (AbFile.jm_createAbFile_1 _path)))
            (jreturn _files))
        (jreturn JR.null)))) jp1 jp2)]))
    (define/public (jm_getDirectories_1 _path)
    (let ([_visitorFileFilter JR.null][_files JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send _e jm_printStackTrace_0)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str _e)) "\nMsg: ") (JR.send _e jm_getMessage_0)))))])
            (set! _visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryBooleanFileVisitor.jnew_0)))
            (set! _files (JR.send (JR.get-field f_subDirectory this) jm_search_2 _visitorFileFilter (AbFile.jm_createAbFile_1 _path)))
            (jreturn _files))
        (jreturn JR.null))))))
(define (FileListFetcher.jclassValue) FileListFetcher%)
(JR.registerType "FileListFetcher" FileListFetcher%)

(define FileListFetcher.jcell_instance 'jnone)
(define (FileListFetcher.jstatic_instance)
  (when (eq? FileListFetcher.jcell_instance 'jnone) (set! FileListFetcher.jcell_instance (FileListFetcher.jnew_0)))
  FileListFetcher.jcell_instance)
(define (FileListFetcher.jsetstatic_instance value) (set! FileListFetcher.jcell_instance value))

(define (FileListFetcher.jinit_0 this)
    (set-field! f_subDirectory this (SubDirectory.jm_getInstance_0))
  (void))
(define (FileListFetcher.jnew_0)
  (define this (new FileListFetcher% [jclass "FileListFetcher"]))
  (FileListFetcher.jinit_0 this)
  this)

(define (FileListFetcher.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileListFetcher.jstatic_instance)))))



