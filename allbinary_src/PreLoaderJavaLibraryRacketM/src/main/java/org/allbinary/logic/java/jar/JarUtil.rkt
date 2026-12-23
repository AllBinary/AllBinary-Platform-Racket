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
;; package org.allbinary.logic.java.jar

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/IOException.rkt"
  "../../../../../java/net/URL.rkt"
  "../../../../../java/net/URLConnection.rkt"
  "../../../../../java/util/jar/JarEntry.rkt"
  "../../../../../java/util/jar/JarInputStream.rkt"
  "../../../../../java/lang/System.rkt")
(provide (all-defined-out))

(define JarUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.java.jar.JarUtil")
    (field [f_jarURL JR.null])
    (define/public (jm_show_0)
    (let ([_cache JR.null][_conn JR.null][_jis JR.null][_entry JR.null][_offset JR.null][_i JR.null][_newcache JR.null][_tmp JR.null])
      (let/ec jreturn
        (set! _cache (JR.newTypedArray #\B 0 1024))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "IOException")) (lambda (jerror) (let ([_ex (JR.caughtThrowable jerror)])
            (JR.println (JR.str _ex))
            (JR.send _ex jm_printStackTrace_0)))])
            (set! _conn (JR.send (JR.get-field f_jarURL this) jm_openConnection_0))
            (set! _jis (JarInputStream.jnew_1 (JR.send _conn jm_getInputStream_0)))
            (let/ec jbreak (let jloop () (when #t
                    (let/ec jcontinue
                (set! _entry (JR.send _jis jm_getNextJarEntry_0))
                (if (not (JR.null? _entry))
                    (begin
                    (when (not (JR.send _entry jm_isDirectory_0))
                        (begin
                        (set! _offset 0)
                        (set! _i 0)
                        (let/ec jbreak (let jloop () (when (not (eq? (let ([jvalue (JR.send _jis jm_read_3 _cache _offset (JR.i32 (- (JR.length _cache) _offset)))]) (set! _i jvalue) jvalue) (JR.i32 (- 1))))
                                (let/ec jcontinue
                            (set! _offset (JR.i32 (+ _offset _i)))
                            (when (>= _offset (JR.length _cache))
                                (begin
                                (set! _newcache (JR.newTypedArray #\B 0 (JR.i32 (+ (JR.length _cache) 1024))))
                                (JR.arraycopy _cache 0 _newcache 0 (JR.length _cache))
                                (set! _cache _newcache)))) (jloop))))
                        (set! _tmp (JR.newTypedArray #\B 0 _offset))
                        (JR.arraycopy _cache 0 _tmp 0 _offset)
                        (JR.println (JR.send _entry jm_getName_0)))))
                    (begin
                    (jbreak (void))))) (jloop))))))))))
(define (JarUtil.jclassValue) JarUtil%)
(JR.registerType "JarUtil" JarUtil%)

(define (JarUtil.jinit_1 this _jarURL)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jarURL this _jarURL))))
(define (JarUtil.jnew_1 _jarURL)
  (define this (new JarUtil% [jclass "JarUtil"]))
  (JarUtil.jinit_1 this _jarURL)
  this)

(define (JarUtil.jm_main_1 _args)
    (let ()
      (let/ec jreturn
        (JR.send (JarUtil.jnew_1 (URL.jnew_1 "file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")) jm_show_0))))



