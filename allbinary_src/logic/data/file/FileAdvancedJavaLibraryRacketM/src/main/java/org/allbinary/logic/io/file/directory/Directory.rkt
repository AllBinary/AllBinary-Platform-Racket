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
;; package org.allbinary.logic.io.file.directory

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/FileFilter.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/PreLogUtil.rkt" (PreLogUtil.jm_putOE_4 PreLogUtil.jm_put_3)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FileFactory.rkt" (FileFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FileWrapperUtil.rkt" (FileWrapperUtil.jm_wrapFiles_1)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define Directory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.directory.Directory")
    (define/public (jm_create_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_directory)
    (let ([_directoryFile JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (PreLogUtil.jm_putOE_4 (JR.concat "Error Creating Directories: " _directory) this "create" _e)
            (jreturn #f)))])
            (set! _directoryFile (JR.send (FileFactory.jm_getInstance_0) jm_getInstance_1 _directory))
            (when (not (JR.send _directoryFile jm_isDirectory_0))
                (begin
                (PreLogUtil.jm_put_3 (JR.concat "Creating Directories: " _directory) this "create")
                (when (not (JR.send _directoryFile jm_mkdirs_0))
                    (begin
                    (jreturn #f)))))
            (jreturn #t))))) jp1)]
        [else
         ((lambda (_directoryAbPath)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_create_1 (JR.send _directoryAbPath jm_toFileSystemString_0)))))) jp1)]))
    (define/public (jm_remove_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_existingDirectory)
    (let ([_existingDirectoryFile JR.null])
      (let/ec jreturn
        (set! _existingDirectoryFile (JR.send (FileFactory.jm_getInstance_0) jm_getInstance_1 _existingDirectory))
        (if (JR.send _existingDirectoryFile jm_isDirectory_0)
            (begin
            (if (> (JR.length (JR.send _existingDirectoryFile jm_list_0)) 0)
                (begin
                (raise (JR.newException "Exception" (JR.concat (JR.concat "Did not remove category: " _existingDirectory) " because files exist"))))
                (when (JR.send _existingDirectoryFile jm_delete_0)
                (begin
                (PreLogUtil.jm_put_3 (JR.concat "Successfully Removed: " _existingDirectory) "Directory" "remove")))))
            (begin
            (raise (JR.newException "Exception" (JR.concat "Category Directory Is Missing:" _existingDirectory)))))))) jp1)]
        [else
         ((lambda (_existingDirectoryAbPath)
    (let ()
      (let/ec jreturn
        (JR.send this jm_remove_1 (JR.send _existingDirectoryAbPath jm_toFileSystemString_0))))) jp1)]))
    (define/public (jm_search_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (JR.namedInstance? jp2 "AbFile"))
         ((lambda (_searchValue _file)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_search_3 _searchValue _file #f))))) jp1 jp2)]
        [(and (exact-integer? jp1) (JR.namedInstance? jp2 "AbFile"))
         ((lambda (_level _file)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_search_3 _level _file #f))))) jp1 jp2)]
        [(and (JR.namedInstance? jp1 "FileFilter") (JR.namedInstance? jp2 "AbFile"))
         ((lambda (_fileFilter _file)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_search_3 _fileFilter _file #f))))) jp1 jp2)]
        [else
         ((lambda (_file _isRecursiveSearch)
    (let ([_fileList JR.null][_recursiveFileList JR.null][_fileArray JR.null][_files JR.null][_index JR.null])
      (let/ec jreturn
        (set! _fileList (BasicArrayListD.jnew_0))
        (set! _recursiveFileList JR.null)
        (when (JR.send _file jm_isDirectory_0)
            (begin
            (set! _fileArray (JR.send _file jm_listFiles_0))
            (when (JR.null? _fileArray)
                (begin
                (jreturn _fileList)))
            (set! _files (FileWrapperUtil.jm_wrapFiles_1 _fileArray))
            (when (JR.null? _files)
                (begin
                (jreturn _fileList)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _files))
                    (let/ec jcontinue
                (JR.send _fileList jm_add_1 (vector-ref _files _index))
                (when _isRecursiveSearch
                    (begin
                    (set! _recursiveFileList (JR.send this jm_search_2 (vector-ref _files _index) _isRecursiveSearch))
                    (JR.send _fileList jm_addAllList_1 _recursiveFileList))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _fileList)))) jp1 jp2)]))
    (define/public (jm_search_3 jp1 jp2 jp3)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (JR.namedInstance? jp2 "AbFile") (boolean? jp3))
         ((lambda (_searchValue _file _isRecursiveSearch)
    (let ([_fileList JR.null][_recursiveFileList JR.null][_fileArray JR.null][_files JR.null][_index JR.null])
      (let/ec jreturn
        (set! _fileList (BasicArrayListD.jnew_0))
        (set! _recursiveFileList JR.null)
        (when (JR.send _file jm_isDirectory_0)
            (begin
            (set! _fileArray (JR.send _file jm_listFiles_0))
            (when (JR.null? _fileArray)
                (begin
                (jreturn _fileList)))
            (set! _files (FileWrapperUtil.jm_wrapFiles_1 _fileArray))
            (when (JR.null? _files)
                (begin
                (jreturn _fileList)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _files))
                    (let/ec jcontinue
                (when (>= (JR.send (JR.send (vector-ref _files _index) jm_getPath_0) jm_indexOf_1 _searchValue) 0)
                    (begin
                    (JR.send _fileList jm_add_1 (vector-ref _files _index))))
                (when _isRecursiveSearch
                    (begin
                    (set! _recursiveFileList (JR.send this jm_search_3 _searchValue (vector-ref _files _index) _isRecursiveSearch))
                    (JR.send _fileList jm_addAllList_1 _recursiveFileList))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _fileList)))) jp1 jp2 jp3)]
        [(and (exact-integer? jp1) (JR.namedInstance? jp2 "AbFile") (boolean? jp3))
         ((lambda (_level _file _isRecursiveSearch)
    (let ([_fileList JR.null][_recursiveFileList JR.null][_fileArray JR.null][_files JR.null][_index JR.null])
      (let/ec jreturn
        (set! _fileList (BasicArrayListD.jnew_0))
        (set! _recursiveFileList JR.null)
        (when (JR.send _file jm_isDirectory_0)
            (begin
            (set! _fileArray (JR.send _file jm_listFiles_0))
            (when (JR.null? _fileArray)
                (begin
                (jreturn _fileList)))
            (set! _files (FileWrapperUtil.jm_wrapFiles_1 _fileArray))
            (when (JR.null? _files)
                (begin
                (jreturn _fileList)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.length _files))
                    (let/ec jcontinue
                (JR.send _fileList jm_add_1 (vector-ref _files _index))
                (when (<= _level 0)
                    (begin
                    (jreturn _fileList)))
                (set! _recursiveFileList (JR.send this jm_search_3 (JR.i32 (- _level 1)) (vector-ref _files _index) _isRecursiveSearch))
                (JR.send _fileList jm_addAllList_1 _recursiveFileList))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _fileList)))) jp1 jp2 jp3)]
        [else
         ((lambda (_fileFilter _file _isRecursiveSearch)
    (let ([_fileList JR.null][_recursiveFileList JR.null][_fileArray JR.null][_files JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _fileList (BasicArrayListD.jnew_0))
        (set! _recursiveFileList JR.null)
        (when (JR.send _file jm_isDirectory_0)
            (begin
            (set! _fileArray (JR.send _file jm_listFilesFileFilter_1 _fileFilter))
            (when (JR.null? _fileArray)
                (begin
                (jreturn _fileList)))
            (set! _files (FileWrapperUtil.jm_wrapFiles_1 _fileArray))
            (when (JR.null? _files)
                (begin
                (jreturn _fileList)))
            (set! _size (JR.length _files))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send _fileList jm_add_1 (vector-ref _files _index))
                (when _isRecursiveSearch
                    (begin
                    (set! _recursiveFileList (JR.send this jm_search_3 _fileFilter (vector-ref _files _index) _isRecursiveSearch))
                    (JR.send _fileList jm_addAllList_1 _recursiveFileList))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn _fileList)))) jp1 jp2 jp3)]))
    (define/public (jm_search_1 _file)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_search_2 _file #f)))))))
(define (Directory.jclassValue) Directory%)
(JR.registerType "Directory" Directory%)

(define Directory.jcell_instance 'jnone)
(define (Directory.jstatic_instance)
  (when (eq? Directory.jcell_instance 'jnone) (set! Directory.jcell_instance (Directory.jnew_0)))
  Directory.jcell_instance)
(define (Directory.jsetstatic_instance value) (set! Directory.jcell_instance value))

(define (Directory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (Directory.jnew_0)
  (define this (new Directory% [jclass "Directory"]))
  (Directory.jinit_0 this)
  this)

(define (Directory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (Directory.jstatic_instance)))))



