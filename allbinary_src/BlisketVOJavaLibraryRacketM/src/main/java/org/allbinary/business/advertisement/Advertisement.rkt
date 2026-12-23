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
;; package org.allbinary.business.advertisement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./AdvertisementInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AdvertisementInterface.rkt"))

(define Advertisement%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.Advertisement")
    (field [f_artist JR.null])
    (field [f_artistLink JR.null])
    (field [f_title JR.null])
    (field [f_dateAdded JR.null])
    (field [f_directory JR.null])
    (field [f_framedLink JR.null])
    (field [f_rank 0])
    (field [f_listPrice JR.null])
    (field [f_ourPrice JR.null])
    (field [f_image JR.null])
    (field [f_product JR.null])
    (field [f_thumbnail JR.null])
    (field [f_displayInBrowserContraintsInterface JR.null])
    (define/public (jm_getArtist_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_artist this)))))
    (define/public (jm_setArtist_1 _artist)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_artist this _artist))))
    (define/public (jm_getArtistLink_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_artistLink this)))))
    (define/public (jm_setArtistLink_1 _artistLink)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_artistLink this _artistLink))))
    (define/public (jm_getTitle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_title this)))))
    (define/public (jm_setTitle_1 _title)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_title this _title))))
    (define/public (jm_getDateAdded_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dateAdded this)))))
    (define/public (jm_setDateAdded_1 _dateAdded)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dateAdded this _dateAdded))))
    (define/public (jm_getDirectory_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_directory this)))))
    (define/public (jm_setDirectory_1 _directory)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_directory this _directory))))
    (define/public (jm_getFramedLink_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_framedLink this)))))
    (define/public (jm_setFramedLink_1 _framedLink)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_framedLink this _framedLink))))
    (define/public (jm_getListPrice_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_listPrice this)))))
    (define/public (jm_setListPrice_1 _listPrice)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_listPrice this _listPrice))))
    (define/public (jm_getOurPrice_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ourPrice this)))))
    (define/public (jm_setOurPrice_1 _ourPrice)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ourPrice this _ourPrice))))
    (define/public (jm_getRank_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rank this)))))
    (define/public (jm_setRank_1 _rank)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rank this _rank))))
    (define/public (jm_getImage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_image this)))))
    (define/public (jm_setImage_1 _image)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_image this _image))))
    (define/public (jm_getProduct_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_product this)))))
    (define/public (jm_setProduct_1 _product)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_product this _product))))
    (define/public (jm_getThumbnail_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_thumbnail this)))))
    (define/public (jm_setThumbnail_1 _thumbnail)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_thumbnail this _thumbnail))))
    (define/public (jm_getDisplayInBrowserContraintsInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_displayInBrowserContraintsInterface this)))))))
(define (Advertisement.jclassValue) Advertisement%)
(JR.registerType "Advertisement" Advertisement%)

(define (Advertisement.jinit_0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_displayInBrowserContraintsInterface this JR.null))))
(define (Advertisement.jnew_0)
  (define this (new Advertisement% [jclass "Advertisement"]))
  (Advertisement.jinit_0 this)
  this)



