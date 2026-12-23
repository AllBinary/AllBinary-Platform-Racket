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
  "../../../../../../org/allbinary/logic/io/file/visitor/IncludeFileExtensionsBooleanFileVisitor.rkt"
  "../../../../../../java/lang/System.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../org/allbinary/java/runtime/process/git/GitProcessHelper.rkt" (GitProcessHelper.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromRawPath_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/CommonDataFileStrings.rkt" (CommonDataFileStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./TrackedStrings.rkt" (TrackedStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/io/file/visitor/IncludeFileExtensionsBooleanFileVisitor.rkt"))

(define DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor%
  (class IncludeFileExtensionsBooleanFileVisitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor")
    (field [f_trackedStrings JR.null])
    (field [f_gitProcessHelper JR.null])
    (field [f_includesString JR.null])
    (define/override (jm_visit_1 _file)
    (let ()
      (let/ec jreturn
        (when (JR.send _file jm_isDirectory_0)
            (begin
            (jreturn #t)))
        (if (or (JR.null? (JR.get-field f_includesString this)) (>= (JR.send (JR.send _file jm_getAbsolutePath_0) jm_indexOf_1 (JR.get-field f_includesString this)) 0))
            (begin
            (jreturn (super jm_visit_1 _file)))
            (begin
            (jreturn #f))))))
    (define/override (jm_visit_2 _file _fileNameString)
    (let ([_filePath JR.null])
      (let/ec jreturn
        (set! _filePath (JR.send _file jm_getPath_0))
        (when (super jm_visit_2 _file _fileNameString)
            (begin
            (if (not (or (or (JR.contains _filePath (JR.get-field f_APPLICATION (JR.get-field f_trackedStrings this))) (JR.contains _filePath (JR.get-field f_APP (JR.get-field f_trackedStrings this)))) (JR.contains _filePath (JR.get-field f_HTML_TEMP (JR.get-field f_trackedStrings this)))))
                (begin
                (if (not (or (JR.contains _filePath (JR.get-field f_TARGET_PATH_WINDOWS (JR.get-field f_trackedStrings this))) (JR.contains _filePath (JR.get-field f_TARGET_PATH_UNIX (JR.get-field f_trackedStrings this)))))
                    (begin
                    (if (JR.send (JR.get-field f_gitProcessHelper this) jm_isTracked_1 _file)
                        (begin
                        (jreturn #t))
                        (begin
                        (void))))
                    (begin
                    (void))))
                (begin
                (void)))))
        (jreturn #f))))))
(define (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jclassValue) DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor%)
(JR.registerType "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor" DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor%)

(JR.registerClass! DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor% IncludeFileExtensionsBooleanFileVisitor% #f)

(define (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
  (IncludeFileExtensionsBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
    (set-field! f_trackedStrings this (TrackedStrings.jm_getInstance_0))
    (set-field! f_gitProcessHelper this (GitProcessHelper.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_includesString this JR.null))))
(define (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1 _filterStringBasicArrayList)
  (JR.clinitChain IncludeFileExtensionsBooleanFileVisitor%)
  (define this (new DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor% [jclass "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor"]))
  (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
  this)

(define (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_2 this _filterStringBasicArrayList _includesString)
  (IncludeFileExtensionsBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
    (set-field! f_trackedStrings this (TrackedStrings.jm_getInstance_0))
    (set-field! f_gitProcessHelper this (GitProcessHelper.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_includesString this _includesString))))
(define (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_2 _filterStringBasicArrayList _includesString)
  (JR.clinitChain IncludeFileExtensionsBooleanFileVisitor%)
  (define this (new DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor% [jclass "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor"]))
  (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jinit_2 this _filterStringBasicArrayList _includesString)
  this)

(define (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jm_main_1 _args)
  (JR.clinitChain IncludeFileExtensionsBooleanFileVisitor%)
    (let ([_commonFileStrings JR.null][_list JR.null][_filePath JR.null][_result JR.null])
      (let/ec jreturn
        (set! _commonFileStrings (CommonDataFileStrings.jm_getInstance_0))
        (set! _list (BasicArrayListD.jnew_0))
        (JR.send _list jm_add_1 (JR.get-field f_JAVA _commonFileStrings))
        (set! _filePath "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java")
        (set! _result (JR.send (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1 _list) jm_visit_1 (AbFile.jm_createAbFileFromRawPath_1 _filePath)))
        (JR.println (JR.concat (JR.concat _filePath " is Tracked: ") (JR.boolean _result))))))



