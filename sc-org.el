;;; sc-org.el --- basic commands                   -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Sacha Chua

;; Author: Sacha Chua <sacha@sachachua.com>
;; Keywords: multimedia

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;;

;;; Code:

(require 'phony)
(eval-when-compile (require 'phony))

(phony-defun next-heading ("previous heading")
	(org-previous-visible-heading 1))

(phony-defun previous-heading ("next heading")
	(org-next-visible-heading 1))

(phony-defun find-heading ("find heading" phrase)    	; simulate keyboard
	"Jump to the Org heading in my agenda."
	(setq unread-command-events
				(listify-key-sequence
				 (concat
					(replace-regexp-in-string "'" " "
																		(sacha-phony-parser--sanitize phrase))
					(kbd "RET"))))
	(let ((vertico-sort-function 'vertico-sort-length-alpha)
				(current-prefix-arg '(4)))
    (call-interactively #'org-refile)))

(provide 'sc-org)
;;; sc-org.el ends here
