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
;; package org.allbinary.logic.visual.media

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["./MediaData.rkt" (MediaData.jnew_1)])
(provide (all-defined-out))

(define MediaDataFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.media.MediaDataFactory")
    (field [f_AVI JR.null])
    (field [f_BMP JR.null])
    (field [f_CEL JR.null])
    (field [f_FITS JR.null])
    (field [f_FLI JR.null])
    (field [f_GBR JR.null])
    (field [f_GIF JR.null])
    (field [f_GIH JR.null])
    (field [f_JPG JR.null])
    (field [f_PIX JR.null])
    (field [f_PNG JR.null])
    (field [f_PNM JR.null])
    (field [f_PSD JR.null])
    (field [f_PSP JR.null])
    (field [f_PS JR.null])
    (field [f_SGI JR.null])
    (field [f_SWF JR.null])
    (field [f_TGA JR.null])
    (field [f_TIFF JR.null])
    (field [f_WMF JR.null])))
(define (MediaDataFactory.jclassValue) MediaDataFactory%)
(JR.registerType "MediaDataFactory" MediaDataFactory%)

(define MediaDataFactory.jcell_instance 'jnone)
(define (MediaDataFactory.jstatic_instance)
  (when (eq? MediaDataFactory.jcell_instance 'jnone) (set! MediaDataFactory.jcell_instance (MediaDataFactory.jnew_0)))
  MediaDataFactory.jcell_instance)
(define (MediaDataFactory.jsetstatic_instance value) (set! MediaDataFactory.jcell_instance value))

(define (MediaDataFactory.jinit_0 this)
    (set-field! f_AVI this (MediaData.jnew_1 "avi"))
    (set-field! f_BMP this (MediaData.jnew_1 "bmp"))
    (set-field! f_CEL this (MediaData.jnew_1 "cel"))
    (set-field! f_FITS this (MediaData.jnew_1 "fits"))
    (set-field! f_FLI this (MediaData.jnew_1 "fli"))
    (set-field! f_GBR this (MediaData.jnew_1 "gbr"))
    (set-field! f_GIF this (MediaData.jnew_1 "gif"))
    (set-field! f_GIH this (MediaData.jnew_1 "gih"))
    (set-field! f_JPG this (MediaData.jnew_1 "jpg"))
    (set-field! f_PIX this (MediaData.jnew_1 "pix"))
    (set-field! f_PNG this (MediaData.jnew_1 "png"))
    (set-field! f_PNM this (MediaData.jnew_1 "pnm"))
    (set-field! f_PSD this (MediaData.jnew_1 "psd"))
    (set-field! f_PSP this (MediaData.jnew_1 "psp"))
    (set-field! f_PS this (MediaData.jnew_1 "ps"))
    (set-field! f_SGI this (MediaData.jnew_1 "SGI"))
    (set-field! f_SWF this (MediaData.jnew_1 "swf"))
    (set-field! f_TGA this (MediaData.jnew_1 "tga"))
    (set-field! f_TIFF this (MediaData.jnew_1 "tiff"))
    (set-field! f_WMF this (MediaData.jnew_1 "wmf"))
  (void))
(define (MediaDataFactory.jnew_0)
  (define this (new MediaDataFactory% [jclass "MediaDataFactory"]))
  (MediaDataFactory.jinit_0 this)
  this)

(define (MediaDataFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (MediaDataFactory.jstatic_instance)))))



