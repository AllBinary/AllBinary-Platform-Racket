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
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./Directory.rkt" (Directory.jm_getInstance_0)])
(provide (all-defined-out))

(define SubDirectory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.directory.SubDirectory")
    (field [f_directory JR.null])
    (define/public (jm_search_2 jp1 jp2)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)) (JR.namedInstance? jp2 "AbFile"))
         ((lambda (_searchValue _file)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_directory this) jm_search_3 _searchValue _file #t))))) jp1 jp2)]
        [(and (exact-integer? jp1) (JR.namedInstance? jp2 "AbFile"))
         ((lambda (_level _file)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_directory this) jm_search_3 _level _file #t))))) jp1 jp2)]
        [else
         ((lambda (_fileFilter _file)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_directory this) jm_search_3 _fileFilter _file #t))))) jp1 jp2)]))
    (define/public (jm_search_1 _file)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_directory this) jm_search_2 _file #t)))))))
(define (SubDirectory.jclassValue) SubDirectory%)
(JR.registerType "SubDirectory" SubDirectory%)

(define SubDirectory.jcell_instance 'jnone)
(define (SubDirectory.jstatic_instance)
  (when (eq? SubDirectory.jcell_instance 'jnone) (set! SubDirectory.jcell_instance (SubDirectory.jnew_0)))
  SubDirectory.jcell_instance)
(define (SubDirectory.jsetstatic_instance value) (set! SubDirectory.jcell_instance value))

(define (SubDirectory.jinit_0 this)
    (set-field! f_directory this (Directory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (SubDirectory.jnew_0)
  (define this (new SubDirectory% [jclass "SubDirectory"]))
  (SubDirectory.jinit_0 this)
  this)

(define (SubDirectory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SubDirectory.jstatic_instance)))))

(define (SubDirectory.jm_toString_1 _files)
    (let ([_stringBuffer JR.null][_NEW_LINE JR.null][_size JR.null][_file JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _NEW_LINE (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))
        (set! _size (JR.send _files jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _file (JR.send _files jm_get_1 _index))
            (JR.send _stringBuffer jm_append_1 (JR.send _file jm_getPath_0))
            (JR.send _stringBuffer jm_append_1 _NEW_LINE))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))



