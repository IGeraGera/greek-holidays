;;; greek-holidays.el --- Greek holidays and religious holidays
;;;
;;; Copyright (c) 2025 Ioannis Gerasimou
;;;
;;; Author: Ioannis Gerasimou
;;;
;;; Version: 0.0.1
;;;
;;; Keywords: calendar, holidays, Greek
;;;
;;; This file is free software; you can redistribute it and/or modify
;;; it under the terms of the GNU General Public License as published by
;;; the Free Software Foundation; either version 3, or (at your option)
;;; any later version.
;;;
;;; This program is distributed in the hope that it will be useful,
;;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;;; GNU General Public License for more details.
;;;
;;; You should have received a copy of the GNU General Public License
;;; along with this program.  If not, see <http://www.gnu.org/licenses/>.
;;;
;;; Commentary:
;;;
;;;
;;; This package provides a comprehensive list of Greek holidays including:
;;; - National holidays and commemorations
;;; - Orthodox religious holidays (both fixed and movable feasts)
;;;
;;; Greece follows the Revised Julian calendar for fixed feasts and the
;;; Julian Paschalion for Easter-related dates.
;;;
;;; Usage:
;;;
;;; Just call (greek-holidays-add) in your config after loading the package:
;;; (use-package greek-holidays
;;;   :config
;;;   (greek-holidays-add))
;;;
;;; To include all holidays (not just the main ones):
;;; (setq greek-holidays-include-all t)
;;; (greek-holidays-add)
;;;
;;; Notes:
;;; - Movable feasts are calculated using Emacs' built-in Orthodox Easter algorithm
;;; - Holiday names are in English with Greek equivalents where appropriate

;;; Code:

(eval-when-compile
  (require 'calendar)
  (require 'holidays))

(defgroup greek-holidays nil
  "Greek holidays for the Emacs calendar."
  :group 'calendar)

(defcustom greek-holidays-include-all nil
  "If non-nil, include all Greek holidays, not just the main ones."
  :type 'boolean
  :group 'greek-holidays)

(defvar greek-holidays-main
  '((holiday-fixed 1 1 "New Year's Day")
    (holiday-fixed 1 6 "Epiphany")
    (holiday-fixed 1 30 "The Three Holy Hierarchs")
    (holiday-greek-orthodox-easter -48 "Clean Monday")
    (holiday-fixed 3 25 "Greek Independence Day, Annunciation of the Theotokos")
    (holiday-greek-orthodox-easter -2 "Good Friday")
    (holiday-greek-orthodox-easter -1 "Holy Saturday")
    (holiday-greek-orthodox-easter 0 "Easter")
    (holiday-greek-orthodox-easter 1 "Easter Monday")
    (holiday-fixed 5 1 "Labour Day")
    (holiday-greek-orthodox-easter 49 "Pentecost")
    (holiday-greek-orthodox-easter 50 "Orthodox Pentecost")
    (holiday-fixed 7 24 "Restoration of Democracy Day")
    (holiday-fixed 8 15 "Dormition of the Mother of God")
    (holiday-fixed 10 28 "Ohi Day")
    (holiday-fixed 11 17 "Polytechnio")
    (holiday-fixed 12 25 "Christmas")
    (holiday-fixed 12 26 "Synaxis of the Theotokos ")))

(defvar greek-holidays-orthodox-fixed
  '((holiday-fixed 1 1 "Circumcision of Christ")
    (holiday-fixed 2 2 "Presentation of Jesus at the Temple")
    (holiday-fixed 8 6 "Transfiguration")
    (holiday-fixed 9 8 "Nativity of the Theotokos")
    (holiday-fixed 9 14 "Exaltation of the Holy Cross")
    (holiday-fixed 11 8 "Synaxis of the Archangels")
    (holiday-fixed 11 21 "Presentation of the Theotokos")))

(defvar greek-holidays-orthodox-movable
  '((holiday-greek-orthodox-easter -70 "Triodion Begins")
    (holiday-greek-orthodox-easter -63 "Sunday of the Prodigal Son")
    (holiday-greek-orthodox-easter -59 "Tsiknopempti")
    (holiday-greek-orthodox-easter -57 "Saturday of Souls")
    (holiday-greek-orthodox-easter -58 "Meat fare Sunday")
    (holiday-greek-orthodox-easter -49 "Cheese fare Sunday")
    (holiday-greek-orthodox-easter -42 "Sunday of Orthodoxy")
    (holiday-greek-orthodox-easter -35 "Sunday of St. Gregory Palamas")
    (holiday-greek-orthodox-easter -28 "Sunday of the Holy Cross")
    (holiday-greek-orthodox-easter -21 "Sunday of St. John Climacus")
    (holiday-greek-orthodox-easter -14 "Sunday of St. Mary of Egypt")
    (holiday-greek-orthodox-easter -8 "Lazarus Saturday")
    (holiday-greek-orthodox-easter -7 "Palm Sunday")
    (holiday-greek-orthodox-easter -6 "Holy Monday")
    (holiday-greek-orthodox-easter -5 "Holy Tuesday")
    (holiday-greek-orthodox-easter -4 "Holy Wednesday")
    (holiday-greek-orthodox-easter -3 "Holy Thursday")
    (holiday-greek-orthodox-easter 2 "Easter Tuesday")
    (holiday-greek-orthodox-easter 5 "Bright Friday")
    (holiday-greek-orthodox-easter 7 "Thomas Sunday")
    (holiday-greek-orthodox-easter 39 "Ascension")
    (holiday-greek-orthodox-easter 56 "All Saints Sunday")))


(defvar greek-holidays--all-holidays
  (append greek-holidays-main
          greek-holidays-orthodox-fixed
          greek-holidays-orthodox-movable))

;;;###autoload
(defun greek-holidays-add ()
  "Add Greek holidays to Emacs calendar.
If `greek-holidays-include-all' is non-nil, add all holidays,
otherwise just add the main ones."
  (let ((holidays-to-add (if greek-holidays-include-all
                             greek-holidays--all-holidays
                           greek-holidays-main)))
    (mapc (lambda (d) (add-to-list 'holiday-other-holidays d t)) holidays-to-add)))

(provide 'greek-holidays)

;;; greek-holidays.el ends here
