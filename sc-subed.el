;;; sc-subed.el --- speech commands for subed.el     -*- lexical-binding: t; -*-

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

(phony-defun copy-chapters ("copy chapters")
  "Copy the subed chapters."
	(kill-new (subed-section-comments-as-chapters))
	(sc-feedback "Copied."))

(phony-defun audio-too-early ("audio too early")
  "Audio is too early."
	(subed-mpv-increase-audio-delay))

(phony-defun audio-too-late ("audio too late")
  "Audio is too late."
	(subed-mpv-decrease-audio-delay))

(phony-defun from-the-top ("from the top")
  "Restart playback from the first subtitle."
	(goto-char (point-min))
	(unless (subed-subtitle-msecs-start)
		(subed-forward-subtitle-text))
	(subed-mpv-jump-to-current-subtitle))

(provide 'sc-subed)
;;; sc-subed.el ends here
