;; Flexoki light/dark following the desktop theme (~/dotfiles/theme).
;; The theme script writes "light" or "dark" to ~/.local/state/theme/mode;
;; we read it on startup and watch the directory to switch live.
(local state-dir (.. (or (os.getenv "XDG_STATE_HOME")
                         (.. (os.getenv "HOME") "/.local/state"))
                     "/theme"))

(fn read-mode []
  (let [f (io.open (.. state-dir "/mode") "r")]
    (if f
        (let [mode (f:read "*l")]
          (f:close)
          (if (= mode "light") "light" "dark"))
        "dark")))

(fn apply-mode []
  (let [mode (read-mode)
        scheme (.. "flexoki-" mode)]
    (when (or (not= vim.o.background mode)
              (not (vim.startswith (or vim.g.colors_name "") "flexoki")))
      (set vim.o.background mode)
      ;; flexoki-light/flexoki-dark, or plain flexoki driven by 'background'
      (when (not (pcall vim.cmd.colorscheme scheme))
        (pcall vim.cmd.colorscheme "flexoki")))))

(fn watch []
  (when (= 1 (vim.fn.isdirectory state-dir))
    (let [w (vim.uv.new_fs_event)]
      (w:start state-dir {}
               (vim.schedule_wrap (fn [_ fname]
                                    (when (and fname (fname:match "^mode"))
                                      (apply-mode))))))))

[{1 :kepano/flexoki-neovim
  :name :flexoki
  :lazy false
  :priority 1000
  :dependencies [:norcalli/nvim-colorizer.lua]
  :config (fn []
            (apply-mode)
            (watch))}]
