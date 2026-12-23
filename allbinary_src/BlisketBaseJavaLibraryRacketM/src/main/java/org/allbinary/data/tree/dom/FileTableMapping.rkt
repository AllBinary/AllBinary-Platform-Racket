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
;; package org.allbinary.data.tree.dom

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"
  "../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/FileData.rkt" (FileData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/PathUtil.rkt" (PathUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define FileTableMapping%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.FileTableMapping")
    (field [f_file JR.null])
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_file this) jm_getPath_0)))))
    (define/public (jm_toVector_0)
    (let ([_filePropertyVector JR.null])
      (let/ec jreturn
        (set! _filePropertyVector (BasicArrayListD.jnew_0))
        (JR.send _filePropertyVector jm_add_1 (JR.send (JR.get-field f_file this) jm_getAbsolutePath_0))
        (JR.send _filePropertyVector jm_add_1 (JR.send (JR.get-field f_file this) jm_getCanonicalPath_0))
        (JR.send _filePropertyVector jm_add_1 (JR.send (JR.get-field f_file this) jm_getName_0))
        (JR.send _filePropertyVector jm_add_1 (JR.send (JR.get-field f_file this) jm_getParent_0))
        (JR.send _filePropertyVector jm_add_1 (JR.send (JR.get-field f_file this) jm_getPath_0))
        (jreturn _filePropertyVector))))
    (define/public (jm_toHashMap_0)
    (let ([_filePropertyHashMap JR.null][_pathData JR.null][_pathUtil JR.null][_rootFileName JR.null][_fileData JR.null])
      (let/ec jreturn
        (set! _filePropertyHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _pathData (AbPathData.jm_getInstance_0))
        (set! _pathUtil (PathUtil.jm_getInstance_0))
        (set! _rootFileName (JR.send _pathData jm_getNameFromPath_1 (JR.send _pathUtil jm_getWithoutExtension_1 (JR.send (JR.get-field f_file this) jm_getPath_0))))
        (set! _fileData (FileData.jm_getInstance_0))
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_ROOT_NAME _fileData) _rootFileName)
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_ISFILE _fileData) (JR.toString (Boolean.jm_valueOf_1 (JR.send (JR.get-field f_file this) jm_isFile_0))))
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_ISDIRECTORY _fileData) (JR.toString (Boolean.jm_valueOf_1 (JR.send (JR.get-field f_file this) jm_isDirectory_0))))
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_ISHIDDEN _fileData) (JR.toString (Boolean.jm_valueOf_1 (JR.send (JR.get-field f_file this) jm_isHidden_0))))
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_ISABSOLUTE _fileData) (JR.toString (Boolean.jm_valueOf_1 (JR.send (JR.get-field f_file this) jm_isAbsolute_0))))
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_ABSOLUTE_PATH _fileData) (JR.send (JR.get-field f_file this) jm_getAbsolutePath_0))
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_CANONICAL_PATH _fileData) (JR.send (JR.get-field f_file this) jm_getCanonicalPath_0))
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_NAME _fileData) (JR.send (JR.get-field f_file this) jm_getName_0))
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_PARENT _fileData) (JR.send (JR.get-field f_file this) jm_getParent_0))
        (JR.send _filePropertyHashMap jm_put_2 (JR.get-field f_PATH _fileData) (JR.send (JR.get-field f_file this) jm_getPath_0))
        (jreturn _filePropertyHashMap))))))
(define (FileTableMapping.jclassValue) FileTableMapping%)
(JR.registerType "FileTableMapping" FileTableMapping%)

(define (FileTableMapping.jinit_1 this _file)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_file this _file))))
(define (FileTableMapping.jnew_1 _file)
  (define this (new FileTableMapping% [jclass "FileTableMapping"]))
  (FileTableMapping.jinit_1 this _file)
  this)



